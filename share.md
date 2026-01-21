<script type="module">
  // Import the functions you need from the SDKs you need
  import { initializeApp } from "https://www.gstatic.com/firebasejs/12.8.0/firebase-app.js";
  import { getAnalytics } from "https://www.gstatic.com/firebasejs/12.8.0/firebase-analytics.js";
  // TODO: Add SDKs for Firebase products that you want to use
  // https://firebase.google.com/docs/web/setup#available-libraries

  // Your web app's Firebase configuration
  // For Firebase JS SDK v7.20.0 and later, measurementId is optional
  const firebaseConfig = {
    apiKey: "AIzaSyA8vEKiQfF2PJaNYkAwYcVLTCBRB7xHEeQ",
    authDomain: "autoboats-24866.firebaseapp.com",
    projectId: "autoboats-24866",
    storageBucket: "autoboats-24866.firebasestorage.app",
    messagingSenderId: "389965456018",
    appId: "1:389965456018:web:60f72ce4935d93d7f9bc4b",
    measurementId: "G-FKC9KBH4CK"
  };

  // Initialize Firebase
  const app = initializeApp(firebaseConfig);
  const analytics = getAnalytics(app);
</script>