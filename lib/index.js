// index.js for Firebase Cloud Functions

const functions = require('firebase-functions');
const admin = require('firebase-admin');
const stripe = require('stripe')(functions.config().stripe.secret);

admin.initializeApp();

// Create a payment intent with Stripe
exports.createPaymentIntent = functions.https.onCall(async (data, context) => {
  try {
    // Amount should be in cents (e.g. $9.99 = 999 cents)
    const amount = Math.round(data.amount * 100);

    // Create a payment intent
    const paymentIntent = await stripe.paymentIntents.create({
      amount: amount,
      currency: 'usd',
      // Verify your integration in this guide by including this parameter
      metadata: {integration_check: 'accept_a_payment'}
    });

    return {
      clientSecret: paymentIntent.client_secret,
      amount: amount
    };
  } catch (error) {
    console.log(error);
    throw new functions.https.HttpsError('internal', error.message);
  }
});

// Record a successful subscription in Firestore
exports.recordSubscription = functions.https.onCall(async (data, context) => {
  try {
    const userId = data.userId;
    const email = data.email;
    const subscriptionData = {
      userId: userId,
      email: email,
      startDate: admin.firestore.FieldValue.serverTimestamp(),
      endDate: admin.firestore.Timestamp.fromDate(
        new Date(Date.now() + 30 * 24 * 60 * 60 * 1000) // 30 days from now
      ),
      plan: data.plan || 'monthly',
      paymentMethod: data.paymentMethod,
      amount: data.amount,
      status: 'active',
    };

    await admin.firestore().collection('subscriptions').add(subscriptionData);

    return { success: true };
  } catch (error) {
    console.log(error);
    throw new functions.https.HttpsError('internal', error.message);
  }
});