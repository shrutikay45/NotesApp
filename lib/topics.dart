// Ahhh! Got it 😅 — you’re **beyond basics** (Dart, Flutter basics, layouts, state, small apps like Notes and ToDo done), and now you want a **full 10-hour focused, productive learning day** that pushes you **to the next level**.
//
// We’ll make it **hands-on, intermediate-to-advanced level**, building **skills you actually need for real apps and job readiness**.
//
// ---
//
// # **📅 Today’s Plan – 10 Hours (Flutter Intermediate / Firebase Focus)**
//
// ### **Goal:** Move from basic apps → apps with **Firebase + dynamic data + Provider state management**.
//
// ---
//
// ## **1️⃣ Firebase Authentication & Firestore Basics (2.5 hours)**
//
// **Tasks:**
//
// 1. Set up **Firebase project** and connect to your Flutter app.
// 2. Implement **Email/Password Authentication**:
//
// * Signup screen
// * Login screen
// // * Keep user logged in (session management)
// 3. Test **Firestore CRUD**:
//
// * Create a `Notes` collection
// * Add a note from the app → saves to Firestore
// * Read and display all notes
// * Update a note
// * Delete a note
//
// **Hands-on mini task:**
// Turn your Notes app into a **Firebase-backed Notes app**.
//
// ✅ **Output:** Working Notes app with Firebase backend + Authentication
//
// ---
















//
// ## **2️⃣ Provider State Management Practice (1.5 hours)**
//
// **Tasks:**
//
// 1. Install **Provider**
// 2. Refactor your Notes app to use **Provider** instead of `setState`
//
// * Notes list managed by Provider
// * Add / Remove notes triggers UI automatically
// 3. Optional: Create a **global theme switcher** using Provider (Dark/Light mode)
//
// ✅ **Output:** App fully reactive with Provider, clean architecture
//
// ---



















//
// ## **3️⃣ Networking & APIs (1.5 hours)**
//
// **Tasks:**
//
// 1. Learn `http` package basics
// 2. Make GET requests to a **public API** (e.g., JSONPlaceholder posts)
// 3. Parse JSON → display in a **ListView**
// 4. Handle loading and error states
//
// **Mini project idea:**
//
// * **Simple Post Viewer App**
// * Shows a list of posts from API
// * Tapping a post shows full details
//
// ✅ **Output:** App fetching **dynamic API data** and displaying it
//
// ---











//
// ## **4️⃣ Medium App: Expense Tracker (2.5 hours)**
//
// **Tasks:**
//
// 1. Scaffold a **basic Expense Tracker app**
//
// * Screens: Home, Add Expense, Expense List
// * State management with Provider
// 2. Store **expenses in Firestore**
// 3. Display **total amount & list dynamically**
// 4. Optional: Add **category filter** (Food, Travel, Bills)
//
// ✅ **Output:** Working Expense Tracker app integrated with Firebase + Provider
//
// ---















//
// ## **5️⃣ UI/UX Polish & Animations (1 hour)**
//
// **Tasks:**
//
// 1. Add **basic animations**:
//
// * Fade-in list items (`AnimatedOpacity`)
// * Button press animation
// 2. Polish UI:
//
// * Card design for notes/expenses
// * Use **padding, margins, shadows, colors**
// * Use consistent fonts and styles
//
// ✅ **Output:** Clean, interactive, user-friendly app
//
// ---

















//
// ## **6️⃣ GitHub Push & Documentation (1 hour)**
//
// **Tasks:**
//
// 1. Push today’s projects to GitHub
// 2. Add:
//
// * Screenshots/GIFs
// * Project description + steps to run
// * Firebase setup notes (without exposing keys)
// 3. Organize repo folders cleanly
//
// ✅ **Output:** Updated **portfolio-ready GitHub repo**
//
// ---
//
// ### **📌 Total Output Today**
//
// * Notes app → Firebase + Provider
// * Simple API app (Post Viewer)
// * Partial Expense Tracker with Firestore + Provider
// * Better UI + basic animations
// * Updated GitHub repo with screenshots & README
//
// ---
//
// If you want, I can **plan tomorrow’s 10-hour learning day** so you **complete Expense Tracker + advanced Firebase + charts + all-in-one real app**, and by the end of a week, you’ll have **3 polished apps ready for your portfolio**.
//
// Do you want me to make tomorrow’s 10-hour plan too?










//
// services/firestore_service.dart


// import 'package:cloud_firestore/cloud_firestore.dart';
//
// class FirestoreService {
//   final notes = FirebaseFirestore.instance.collection('notes');
//
//   Future addNote(String text) async {
//     await notes.add({'text': text});
//   }
//
//   Stream<QuerySnapshot> getNotes() {
//     return notes.snapshots();
//   }
// }



// 🔥 Step 8 — Home Screen (Notes)
// screens/home_screen.dart
// import 'package:flutter/material.dart';
// import '../services/firestore_service.dart';
//
// class HomeScreen extends StatelessWidget {
// const HomeScreen({super.key});
//
// @override
// Widget build(BuildContext context) {
// final service = FirestoreService();
// final controller = TextEditingController();
//
// return Scaffold(
// appBar: AppBar(title: const Text("Notes")),
// body: Column(
// children: [
//
// TextField(controller: controller),
//
// ElevatedButton(
// onPressed: () async {
// await service.addNote(controller.text);
// controller.clear();
// },
// child: const Text("Save"),
// ),
//
// Expanded(
// child: StreamBuilder(
// stream: service.getNotes(),
// builder: (context, snapshot) {
//
// if (!snapshot.hasData) return const CircularProgressIndicator();
//
// final docs = snapshot.data!.docs;
//
// return ListView.builder(
// itemCount: docs.length,
// itemBuilder: (_, i) =>
// ListTile(title: Text(docs[i]['text'])),
// );
// },
// ),
// ),
// ],
// ),
// );
// }
// }