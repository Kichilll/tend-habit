importScripts('https://www.gstatic.com/firebasejs/10.8.0/firebase-app-compat.js');
importScripts('https://www.gstatic.com/firebasejs/10.8.0/firebase-messaging-compat.js');

const firebaseConfigs = {
  dev: {
    apiKey: "AIzaSyAvZT5s4PzVWd-_BSB7BuqVSHtRbbRwUSs",
    authDomain: "tend-habit-dev-max.firebaseapp.com",
    projectId: "tend-habit-dev-max",
    storageBucket: "tend-habit-dev-max.firebasestorage.app",
    messagingSenderId: "798544213605",
    appId: "1:798544213605:web:69cc92812b0abe60e9788c"
  },
  live: {
    apiKey: "AIzaSyDFiuBOd98TcAX3jyMm8u9Hzx3AfuByjvU",
    authDomain: "tend-habit-prod-max.firebaseapp.com",
    projectId: "tend-habit-prod-max",
    storageBucket: "tend-habit-prod-max.firebasestorage.app",
    messagingSenderId: "79525272432",
    appId: "1:79525272432:web:59ec0edb57d6aaa9940db5"
  }
};

// Add your custom production domain here in Phase 11 launch.
const isLiveHost =
  self.location.hostname === 'tend-habit-prod-max.web.app' ||
  self.location.hostname === 'tend-habit-prod-max.firebaseapp.com';

firebase.initializeApp(isLiveHost ? firebaseConfigs.live : firebaseConfigs.dev);

const messaging = firebase.messaging();

messaging.onBackgroundMessage((payload) => {
  console.log('[firebase-messaging-sw.js] Received background message ', payload);
  const notificationTitle = payload.notification?.title || 'tend. Reminder';
  const notificationOptions = {
    body: payload.notification?.body || 'Time to complete your habit!',
    icon: '/icons/Icon-192.png'
  };

  self.registration.showNotification(notificationTitle, notificationOptions);
});
