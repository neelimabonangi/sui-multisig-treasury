# 🏦 Multi-Sig Treasury on Sui Blockchain

A secure on-chain treasury system built using **Sui Move**, supporting multi-signature approvals, proposals, and governance policies. This project demonstrates shared-object design, decentralized approval logic, and modular smart contract architecture.

---

## 🚀 Features

### 🔐 Multi-Sig Treasury
- Creates a shared Treasury object
- Stores signer addresses
- Enforces an approval threshold

### 📝 Proposal System
- Create proposals with description
- Approve proposals (multi-sig)
- Cancel proposals
- Execute proposals when enough approvals are collected

### ⚙️ On-Chain Policy Framework
- **SpendingLimitPolicy**: restricts per-transaction spend
- **WhitelistPolicy**: restricts allowed recipients
- **CategoryPolicy**: category-based rule checks
- All policies validated via `manager.move`

### 🚨 Emergency Controls
- Emergency module included for override logic
- Can be extended with admin break-glass actions

### 📦 Modules Included
- treasury.move  
- proposal.move  
- policies.move  
- manager.move  
- categories.move  
- events.move  
- emergency.move  

---

1️⃣ Publish Package
sui client publish --gas-budget 100000000

2️⃣ Create Treasury
sui client call --package <PID> --module treasury \
--function create_treasury --args '[addr1,addr2]' <threshold>

3️⃣ Create Proposal
sui client call --package <PID> --module proposal \
--function create_proposal --args <TREASURY_ID> "description"

4️⃣ Approve Proposal
sui client call --package <PID> --module proposal \
--function approve --args <PROPOSAL_ID> <SIGNER>

5️⃣ Execute Proposal
sui client call --package <PID> --module proposal \
--function execute --args <PROPOSAL_ID> <TREASURY_ID>

---

Thank you for exploring the Multi-Sig Treasury project.  
Feel free to extend the modules or integrate additional on-chain features as needed.
