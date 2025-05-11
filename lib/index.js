const functions = require('firebase-functions');
const admin = require('firebase-admin');
const stripe = require('stripe')(functions.config().stripe.secret);
const cors = require('cors')({origin: true});

admin.initializeApp();

// Add detailed logging for troubleshooting
function logInfo(message, data = {}) {
  console.log(`[INFO] ${message}`, JSON.stringify(data));
}

function logError(message, error) {
  console.error(`[ERROR] ${message}`, error);
  console.error(`Stack: ${error.stack || 'No stack trace'}`);
}

// Simple connectivity test function with CORS handling
exports.testConnection = functions.https.onRequest(async (req, res) => {
  return cors(req, res, async () => {
    try {
      logInfo('Test connection function called');

      // Test Stripe connection
      let stripeStatus = 'unknown';
      try {
        const stripeCustomers = await stripe.customers.list({limit: 1});
        stripeStatus = 'connected';
        logInfo('Stripe connection successful');
      } catch (stripeError) {
        stripeStatus = 'error';
        logError('Stripe connection failed', stripeError);
      }

      res.status(200).send({
        status: 'ok',
        message: 'Firebase Functions are connected successfully!',
        timestamp: Date.now(),
        stripe: stripeStatus
      });
    } catch (error) {
      logError('Test connection error', error);
      res.status(500).send({
        status: 'error',
        message: `Connection test failed: ${error.message}`,
        timestamp: Date.now()
      });
    }
  });
});

// Also maintain the callable version for compatibility
exports.testConnection = functions.https.onCall(async (data, context) => {
  logInfo('Test connection callable function called');

  // Test Stripe connection
  let stripeStatus = 'unknown';
  try {
    const stripeCustomers = await stripe.customers.list({limit: 1});
    stripeStatus = 'connected';
    logInfo('Stripe connection successful');
  } catch (stripeError) {
    stripeStatus = 'error';
    logError('Stripe connection failed', stripeError);
  }

  return {
    status: 'ok',
    message: 'Firebase Functions are connected successfully!',
    timestamp: Date.now(),
    stripe: stripeStatus
  };
});

// ==================== CREATE PAYMENT INTENT ====================
// Handle both callable and HTTP request versions for maximum compatibility
exports.createPaymentIntent = functions.https.onCall(async (data, context) => {
  logInfo('createPaymentIntent callable function called with data:', data);

  // 1. Authentication Check - More lenient to allow for guest payments
  const userId = context.auth ? context.auth.uid : null;
  logInfo(`User ID from auth: ${userId}`);

  // 2. Input Validation
  if (!data.amount || typeof data.amount !== 'number' || data.amount <= 0) {
    logError('Invalid amount provided:', data.amount);
    throw new functions.https.HttpsError(
      'invalid-argument',
      'Amount must be a positive number'
    );
  }

  try {
    // 3. Create Payment Intent (in cents)
    const amountInCents = Math.round(data.amount * 100);
    let customerEmail = null;

    if (context.auth && context.auth.token && context.auth.token.email) {
      customerEmail = context.auth.token.email;
    } else if (data.email) {
      customerEmail = data.email;
    } else {
      logError('No email provided for payment');
      throw new functions.https.HttpsError(
        'invalid-argument',
        'Email is required for payment processing'
      );
    }

    logInfo(`Creating payment intent for ${customerEmail} with amount: ${amountInCents} cents`);

    const paymentIntent = await stripe.paymentIntents.create({
      amount: amountInCents,
      currency: 'usd',
      receipt_email: customerEmail,
      metadata: {
        firebase_uid: userId || 'guest',
        customer_email: customerEmail,
        integration_check: 'accept_a_payment'
      },
      description: `Subscription payment for ${customerEmail}`
    });

    logInfo(`Payment intent created: ${paymentIntent.id} for ${amountInCents / 100} USD`);

    // 4. Return client secret
    return {
      clientSecret: paymentIntent.client_secret,
      amount: amountInCents,
      currency: 'usd',
      paymentIntentId: paymentIntent.id
    };

  } catch (error) {
    logError('Stripe Error:', error);
    throw new functions.https.HttpsError(
      'internal',
      'Payment processing failed: ' + (error.message || 'Unknown error'),
      error
    );
  }
});

// HTTP version of createPaymentIntent for maximum compatibility
exports.createPaymentIntentHttp = functions.https.onRequest(async (req, res) => {
  return cors(req, res, async () => {
    try {
      // Only accept POST
      if (req.method !== 'POST') {
        res.status(405).send({error: 'Method Not Allowed'});
        return;
      }

      const data = req.body;
      logInfo('createPaymentIntentHttp function called with data:', data);

      // Input Validation
      if (!data.amount || typeof data.amount !== 'number' || data.amount <= 0) {
        logError('Invalid amount provided:', data.amount);
        res.status(400).send({error: 'Amount must be a positive number'});
        return;
      }

      if (!data.email) {
        logError('No email provided for payment');
        res.status(400).send({error: 'Email is required for payment processing'});
        return;
      }

      // Create Payment Intent (in cents)
      const amountInCents = Math.round(data.amount * 100);

      logInfo(`Creating payment intent for ${data.email} with amount: ${amountInCents} cents`);

      const paymentIntent = await stripe.paymentIntents.create({
        amount: amountInCents,
        currency: 'usd',
        receipt_email: data.email,
        metadata: {
          firebase_uid: data.userId || 'guest',
          customer_email: data.email,
          integration_check: 'accept_a_payment'
        },
        description: `Subscription payment for ${data.email}`
      });

      logInfo(`Payment intent created: ${paymentIntent.id} for ${amountInCents / 100} USD`);

      // Return client secret
      res.status(200).send({
        clientSecret: paymentIntent.client_secret,
        amount: amountInCents,
        currency: 'usd',
        paymentIntentId: paymentIntent.id
      });
    } catch (error) {
      logError('Stripe Error:', error);
      res.status(500).send({
        error: 'Payment processing failed: ' + (error.message || 'Unknown error')
      });
    }
  });
});

// ==================== RECORD SUBSCRIPTION ====================
exports.recordSubscription = functions.https.onCall(async (data, context) => {
  logInfo('recordSubscription function called with data:', data);

  // 1. Authentication Check - More lenient to allow for guest payments
  const userId = context.auth ? context.auth.uid : null;
  logInfo(`User ID from auth: ${userId}`);

  // 2. Input Validation
  if (!data.amount || !data.paymentMethod) {
    logError('Missing required subscription fields:', data);
    throw new functions.https.HttpsError(
      'invalid-argument',
      'Missing required fields: amount and paymentMethod are required'
    );
  }

  // Required email validation
  let userEmail = null;
  if (context.auth && context.auth.token && context.auth.token.email) {
    userEmail = context.auth.token.email;
  } else if (data.email) {
    userEmail = data.email;
  } else {
    logError('No email provided for subscription');
    throw new functions.https.HttpsError(
      'invalid-argument',
      'Email is required for subscription record'
    );
  }

  try {
    // 3. Prepare subscription data
    const now = admin.firestore.Timestamp.now();
    const endDate = new Date(now.toDate());
    endDate.setMonth(endDate.getMonth() + 1); // 1 month subscription

    const subscriptionData = {
      userId: userId || `guest_${userEmail.replace(/[.@]/g, '_')}`,
      email: userEmail,
      plan: data.plan || 'monthly',
      paymentMethod: data.paymentMethod,
      amount: data.amount,
      status: 'active',
      startDate: now,
      endDate: admin.firestore.Timestamp.fromDate(endDate),
      createdAt: now,
      stripePaymentId: data.stripePaymentId || null
    };

    logInfo('Creating subscription with data:', subscriptionData);

    // 4. Save to Firestore
    const docRef = await admin.firestore()
      .collection('subscriptions')
      .add(subscriptionData);

    logInfo(`Subscription recorded: ${docRef.id} for user ${subscriptionData.userId}`);

    // 5. Update user document (if authenticated)
    if (userId) {
      const userRef = admin.firestore().collection('users').doc(userId);

      // Check if user exists first
      const userDoc = await userRef.get();

      if (userDoc.exists) {
        await userRef.update({
          hasActiveSubscription: true,
          subscriptionEndDate: admin.firestore.Timestamp.fromDate(endDate),
          lastPaymentDate: now,
          subscriptionId: docRef.id
        });
        logInfo(`Updated existing user ${userId} with subscription data`);
      } else {
        // Create user if they don't exist
        await userRef.set({
          email: userEmail,
          hasActiveSubscription: true,
          createdAt: now,
          subscriptionEndDate: admin.firestore.Timestamp.fromDate(endDate),
          lastPaymentDate: now,
          subscriptionId: docRef.id
        });
        logInfo(`Created new user ${userId} with subscription data`);
      }
    }

    return {
      success: true,
      subscriptionId: docRef.id
    };

  } catch (error) {
    logError('Firestore Error:', error);
    throw new functions.https.HttpsError(
      'internal',
      'Failed to record subscription: ' + (error.message || 'Unknown error'),
      error
    );
  }
});

// HTTP version of recordSubscription
exports.recordSubscriptionHttp = functions.https.onRequest(async (req, res) => {
  return cors(req, res, async () => {
    try {
      // Only accept POST
      if (req.method !== 'POST') {
        res.status(405).send({error: 'Method Not Allowed'});
        return;
      }

      const data = req.body;
      logInfo('recordSubscriptionHttp function called with data:', data);

      // Input Validation
      if (!data.amount || !data.paymentMethod) {
        logError('Missing required subscription fields:', data);
        res.status(400).send({error: 'Missing required fields: amount and paymentMethod are required'});
        return;
      }

      if (!data.email) {
        logError('No email provided for subscription');
        res.status(400).send({error: 'Email is required for subscription record'});
        return;
      }

      // Prepare subscription data
      const now = admin.firestore.Timestamp.now();
      const endDate = new Date(now.toDate());
      endDate.setMonth(endDate.getMonth() + 1); // 1 month subscription

      const subscriptionData = {
        userId: data.userId || `guest_${data.email.replace(/[.@]/g, '_')}`,
        email: data.email,
        plan: data.plan || 'monthly',
        paymentMethod: data.paymentMethod,
        amount: data.amount,
        status: 'active',
        startDate: now,
        endDate: admin.firestore.Timestamp.fromDate(endDate),
        createdAt: now,
        stripePaymentId: data.stripePaymentId || null
      };

      logInfo('Creating subscription with data:', subscriptionData);

      // Save to Firestore
      const docRef = await admin.firestore()
        .collection('subscriptions')
        .add(subscriptionData);

      logInfo(`Subscription recorded: ${docRef.id} for user ${subscriptionData.userId}`);

      // Update user document (if userId provided)
      if (data.userId) {
        const userRef = admin.firestore().collection('users').doc(data.userId);

        // Check if user exists first
        const userDoc = await userRef.get();

        if (userDoc.exists) {
          await userRef.update({
            hasActiveSubscription: true,
            subscriptionEndDate: admin.firestore.Timestamp.fromDate(endDate),
            lastPaymentDate: now,
            subscriptionId: docRef.id
          });
          logInfo(`Updated existing user ${data.userId} with subscription data`);
        } else {
          // Create user if they don't exist
          await userRef.set({
            email: data.email,
            hasActiveSubscription: true,
            createdAt: now,
            subscriptionEndDate: admin.firestore.Timestamp.fromDate(endDate),
            lastPaymentDate: now,
            subscriptionId: docRef.id
          });
          logInfo(`Created new user ${data.userId} with subscription data`);
        }
      }

      res.status(200).send({
        success: true,
        subscriptionId: docRef.id
      });
    } catch (error) {
      logError('Firestore Error:', error);
      res.status(500).send({
        error: 'Failed to record subscription: ' + (error.message || 'Unknown error')
      });
    }
  });
});

// ==================== STRIPE WEBHOOK ====================
exports.stripeWebhook = functions.https.onRequest(async (req, res) => {
  try {
    const sig = req.headers['stripe-signature'];

    if (!sig) {
      logError('No Stripe signature found');
      return res.status(400).send('No Stripe signature found');
    }

    let event;

    try {
      event = stripe.webhooks.constructEvent(
        req.rawBody,
        sig,
        functions.config().stripe.webhook_secret
      );
    } catch (err) {
      logError('Webhook Error:', err);
      return res.status(400).send(`Webhook Error: ${err.message}`);
    }

    logInfo(`Processing webhook event: ${event.type}`);

    // Handle specific events
    try {
      switch (event.type) {
        case 'payment_intent.succeeded':
          const paymentIntent = event.data.object;
          await handleSuccessfulPayment(paymentIntent);
          break;

        case 'payment_intent.payment_failed':
          const failedPayment = event.data.object;
          await handleFailedPayment(failedPayment);
          break;

        case 'charge.refunded':
          const refund = event.data.object;
          await handleRefund(refund);
          break;

        default:
          logInfo(`Unhandled event type: ${event.type}`);
      }

      res.json({received: true});
    } catch (error) {
      logError(`Error handling webhook ${event.type}:`, error);
      res.status(500).send(`Error processing webhook: ${error.message}`);
    }
  } catch (error) {
    logError('Stripe webhook general error:', error);
    res.status(500).send(`General webhook error: ${error.message}`);
  }
});

// ==================== HELPER FUNCTIONS ====================
async function handleSuccessfulPayment(paymentIntent) {
  try {
    const userId = paymentIntent.metadata.firebase_uid;
    logInfo(`Processing successful payment for user: ${userId}, payment: ${paymentIntent.id}`);

    const subscriptionQuery = await admin.firestore()
      .collection('subscriptions')
      .where('stripePaymentId', '==', paymentIntent.id)
      .limit(1)
      .get();

    if (!subscriptionQuery.empty) {
      const subscriptionDoc = subscriptionQuery.docs[0];
      await subscriptionDoc.ref.update({
        status: 'active',
        processingCompleted: true,
        lastUpdated: admin.firestore.Timestamp.now(),
      });

      logInfo(`Updated subscription ${subscriptionDoc.id} to active status`);
    } else {
      logInfo(`No subscription found for payment ${paymentIntent.id}`);
    }
  } catch (error) {
    logError('Error handling successful payment:', error);
  }
}

async function handleFailedPayment(paymentIntent) {
  try {
    logInfo(`Processing failed payment: ${paymentIntent.id}`);

    const subscriptionQuery = await admin.firestore()
      .collection('subscriptions')
      .where('stripePaymentId', '==', paymentIntent.id)
      .limit(1)
      .get();

    if (!subscriptionQuery.empty) {
      const subscriptionDoc = subscriptionQuery.docs[0];
      await subscriptionDoc.ref.update({
        status: 'failed',
        lastUpdated: admin.firestore.Timestamp.now(),
        failureReason: paymentIntent.last_payment_error?.message || 'Unknown error'
      });

      logInfo(`Updated subscription ${subscriptionDoc.id} to failed status`);
    }
  } catch (error) {
    logError('Error handling failed payment:', error);
  }
}

async function handleRefund(charge) {
  try {
    logInfo(`Processing refund for charge: ${charge.id}, payment: ${charge.payment_intent}`);

    const subscriptionQuery = await admin.firestore()
      .collection('subscriptions')
      .where('stripePaymentId', '==', charge.payment_intent)
      .limit(1)
      .get();

    if (!subscriptionQuery.empty) {
      const subscriptionDoc = subscriptionQuery.docs[0];
      await subscriptionDoc.ref.update({
        status: 'refunded',
        lastUpdated: admin.firestore.Timestamp.now(),
      });

      // Update user document if there is a user ID
      const userId = subscriptionDoc.data().userId;
      if (userId && !userId.startsWith('guest_')) {
        const userRef = admin.firestore().collection('users').doc(userId);
        const userDoc = await userRef.get();

        if (userDoc.exists) {
          await userRef.update({
            hasActiveSubscription: false,
          });
        }
      }

      logInfo(`Updated subscription ${subscriptionDoc.id} to refunded status`);
    }
  } catch (error) {
    logError('Error handling refund:', error);
  }
}