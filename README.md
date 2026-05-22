# ApexWallet: Scalable Digital Wallet Backend Engine

A robust PostgreSQL backend database engine designed for a FinTech digital wallet platform (similar to PhonePe/Paytm). This project showcases production-grade database architecture, focusing on strict data integrity, financial transaction safety, and advanced business analytics using window functions and CTEs.

## 🛠️ Tech Stack & Tools Used
- **Database Engine:** PostgreSQL
- **GUI Management Tool:** pgAdmin 4
- **Database Architecture Modeling:** Dbdiagram.io
- **Synthesized Production Data:** Mockaroo (1,000+ realistic transactional rows)

## 📐 Database Architecture (Schema)
The database models a high-throughput financial microservice using 4 relational tables structured with proper foreign keys, indexing, and data constraints:

1. **`users`**: Contains core customer identity data.
2. **`wallets`**: Manages current user balances with an explicit `CHECK` constraint ensuring balance never drops below 0.
3. **`transactions`**: Audit log capturing internal funds transfers, withdrawals, and deposits.
4. **`cashback_logs`**: Marketing/loyalty tracking database for analytics rewards.

## 💡 Real-World Problems Solved (Advanced Queries)

### 1. Fraud Detection & Spending Velocity Tracker
- **SQL Mechanics:** Utilizes the `LAG()` window function to track sequential transaction intervals per user.
- **Business Impact:** Identifies potential automated script attacks or account takeovers by flagging rapid, multi-second successive transfers.

### 2. Month-over-Month (MoM) Platform Growth Analytics
- **SQL Mechanics:** Combined Common Table Expressions (CTEs) with mathematical offset calculation via `LAG()`.
- **Business Impact:** Delivers key strategic operational performance metrics (Net Volume Growth %) utilized by executive stakeholders and investors to monitor product scaling.

### 3. High-Value Customer Leaderboard
- **SQL Mechanics:** Implemented `DENSE_RANK() OVER (ORDER BY total_spent DESC)`.
- **Business Impact:** Targets the top 1% spending tier of users to allow marketing departments to execute precise VIP retention campaigns and specialized cashback distributions.

## 🚀 Key Database Engineering Practices Implemented
- **ACID Transaction Compliance:** Implemented `BEGIN` and `COMMIT` blocks for balance updates to prevent race conditions or data loss during system failures.
- **Strategic Indexing:** Deployed explicit `B-Tree Indexes` on high-traffic Foreign Key columns (`sender_wallet_id`, `receiver_wallet_id`) to maintain sub-millisecond search performance across scaling datasets.
- **Data Validation Safeguards:** Embedded structural system restrictions (`CHECK` constraints) to ensure critical fields like transaction amounts and wallet balances remain valid at the database level.