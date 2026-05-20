const functions = require('firebase-functions');
const admin = require('firebase-admin');

admin.initializeApp();

// Get admin FCM tokens
async function getAdminFCMTokens() {
  const usersSnapshot = await admin.firestore()
    .collection('users')
    .where('role', '==', 'admin')
    .get();
  
  const tokens = [];
  usersSnapshot.forEach(doc => {
    const fcmToken = doc.data().fcmToken;
    if (fcmToken) {
      tokens.push(fcmToken);
    }
  });
  
  return tokens;
}

// Get user FCM token
async function getUserFCMToken(uid) {
  const userDoc = await admin.firestore()
    .collection('users')
    .doc(uid)
    .get();
  
  return userDoc.data()?.fcmToken || null;
}

// Send FCM notification
async function sendFCM(tokens, title, body, data = {}) {
  if (tokens.length === 0) return;
  
  const message = {
    notification: {
      title: title,
      body: body,
    },
    data: data,
    tokens: tokens,
  };
  
  try {
    const response = await admin.messaging().sendMulticast(message);
    console.log('Successfully sent message:', response);
  } catch (error) {
    console.log('Error sending message:', error);
  }
}

// Notify admin when new ticket is created
exports.onTicketCreated = functions.firestore
  .document('tickets/{ticketId}')
  .onCreate(async (snap, context) => {
    const ticket = snap.data();
    const ticketId = context.params.ticketId;
    
    // Get admin tokens
    const adminTokens = await getAdminFCMTokens();
    
    if (adminTokens.length === 0) {
      console.log('No admin tokens found');
      return;
    }
    
    // Prepare notification
    const title = '🔔 New Ticket Created';
    const body = `${ticket.location}: ${ticket.issueDescription.substring(0, 50)}...`;
    const data = {
      ticketId: ticketId,
      type: 'new_ticket',
      priority: ticket.priority,
    };
    
    // Send notification
    await sendFCM(adminTokens, title, body, data);
  });

// Notify reporter when ticket status changes
exports.onTicketUpdated = functions.firestore
  .document('tickets/{ticketId}')
  .onUpdate(async (change, context) => {
    const before = change.before.data();
    const after = change.after.data();
    const ticketId = context.params.ticketId;
    
    // Check if status changed
    if (before.status === after.status) {
      return;
    }
    
    // Get reporter token
    const reporterToken = await getUserFCMToken(after.reportedByUid);
    
    if (!reporterToken) {
      console.log('No reporter token found');
      return;
    }
    
    // Prepare notification based on status
    let title = '';
    let body = '';
    
    switch (after.status) {
      case 'inProgress':
        title = '🔄 Ticket In Progress';
        body = `Your issue in ${after.location} is now being worked on`;
        break;
      case 'resolved':
        title = '✅ Ticket Resolved';
        body = `Your issue in ${after.location} has been resolved`;
        break;
      case 'closed':
        title = '🔒 Ticket Closed';
        body = `Your ticket in ${after.location} has been closed`;
        break;
      default:
        return;
    }
    
    const data = {
      ticketId: ticketId,
      type: 'status_update',
      status: after.status,
    };
    
    // Send notification
    await sendFCM([reporterToken], title, body, data);
  });

// Auto-close stale tickets (optional)
exports.autoCloseStaleTickets = functions.pubsub
  .schedule('every 24 hours')
  .onRun(async (context) => {
    const thirtyDaysAgo = new Date();
    thirtyDaysAgo.setDate(thirtyDaysAgo.getDate() - 30);
    
    const staleTicketsSnapshot = await admin.firestore()
      .collection('tickets')
      .where('status', '==', 'resolved')
      .where('resolvedAt', '<', thirtyDaysAgo)
      .get();
    
    const batch = admin.firestore().batch();
    let count = 0;
    
    staleTicketsSnapshot.forEach(doc => {
      batch.update(doc.ref, {
        status: 'closed',
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      });
      count++;
    });
    
    if (count > 0) {
      await batch.commit();
      console.log(`Auto-closed ${count} stale tickets`);
    }
    
    return null;
  });
