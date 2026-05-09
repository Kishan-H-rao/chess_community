# ♟️ Chess League Engine (Flutter + Supabase)

A professional-grade tournament management platform designed for IPL-style chess leagues. This system handles everything from community organization and team drafting to real-time weighted leaderboard calculations.


## 🚀 Project Overview

This project leverages **Flutter** for a high-performance mobile experience and **Supabase** (PostgreSQL) for a robust, "logic-heavy" backend. Unlike standard tournament managers, this engine uses database-level triggers to handle complex chess scoring rules automatically.

## ✨ Key Features

- **Hierarchical Organization:** Structure data by Community ➡️ Tournament ➡️ Match ➡️ Individual Games.
- **Weighted Board Scoring:** Support for board-specific weights (e.g., Board 1 wins are worth more than Board 4) handled via SQL Triggers.
- **Dual-Platform Integration:** Support for both Lichess and Chess.com profile verification.
- **Real-time Standings:** Live leaderboard updates using Supabase Realtime—no page refreshes required.
- **Staff/Member Roles:** Secure organization with specific permissions for Creators, Organizers, and Players.
- **Integrity Protection:** Strict database constraints to prevent "sandbagging," double-registrations, and score tampering.

## 🏗️ Tech Stack

- **Frontend:** Flutter (Dart)
- **Backend:** Supabase (PostgreSQL, Auth, Realtime, RLS)
- **State Management:** Optimized for Stream-based architecture.

## 📊 Database Architecture (The "Source of Truth")

The system is built on a relational drill-down architecture:

- **`profiles`**: User identity with platform handles.
- **`communities`**: The parent organization/club.
- **`tournaments`**: Specific seasons/events with custom `rules_config` (JSONB).
- **`teams`**: Team rosters and cached standing statistics.
- **`matches`**: Team-vs-Team pairings.
- **`individual_games`**: Granular board results (Board 1, 2, 3, etc.).

## ⚡ Automated Backend Logic

This project shifts heavy computation from the Flutter app to the Database:

1. **Auto-Enrollment Trigger:** Automatically assigns a community creator as an "Organizer" and an "Approved Member."
2. **Match Finalizer:** Monitors individual board statuses; marks a match "Completed" only when all boards are closed.
3. **Weighted Leaderboard Trigger:** Automatically calculates team points by multiplying board scores (1.0, 0.5, 0) by the board's specific weight defined in the tournament rules.

## 🛡️ Security & RLS

Security is handled at the row level (RLS):

- **Public Access:** Standings and match results are publicly viewable.
- **Private Access:** Only approved members can view the full community roster.
- **Write Access:** Only authenticated creators/staff can modify tournament rules or verify scores.

## 🛠️ Getting Started

1. **Supabase Setup:** Execute the provided SQL schema script in the Supabase SQL Editor to initialize tables, enums, and triggers.
2. **Flutter Setup:** Add the `supabase_flutter` package and initialize with your project URL and Anon Key.
3. **Environment Variables:** Configure `.env` with your Supabase credentials.

---

**This project is ready for the Flutter development phase.** All business logic and data integrity rules are safely locked in the backend.

**Does this summary accurately capture all the technical layers we've built, or should we add a section on the "Fair Play" rating constraints?**
