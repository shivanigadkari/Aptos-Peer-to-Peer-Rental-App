<img width="1920" height="1080" alt="Aptos" src="https://github.com/user-attachments/assets/e6ce4fb9-3211-4957-9631-c7cb4ef0d120" /># 🏠 Peer-to-Peer Rental Smart Contract

## 📜 Description
This is a simple **Aptos Move smart contract** that enables a **peer-to-peer rental system** between two parties.  
The contract allows an **owner** to list an item for rent and a **renter** to pay for the rental directly on-chain using Aptos Coins (APT).  
The rental listing becomes inactive once the payment is completed.

---

## 🎯 Vision
Our vision is to create a **trustless, decentralized rental marketplace** where users can rent assets — both physical and digital — securely and transparently without relying on intermediaries.  
By leveraging blockchain and smart contracts, the system ensures fairness, automation, and accountability in every transaction.

---

## 🚀 Future Scope
- **Security Deposits**: Implement refundable deposits for damage protection.  
- **Time-bound Rentals**: Add start and end times with automatic release of funds.  
- **Reputation System**: Allow owners and renters to rate each other after each transaction.  
- **Multi-Asset Support**: Enable rental of NFTs, documents, or tokenized real-world items.  
- **Dispute Resolution**: Introduce an arbitration mechanism for conflicts.

---

## 📄 Contract Details
- **Module Name**: `MyModule::PeerToPeerRental`
- 0xc39bc056f656331a5454de9b1b33039b5e3ef30c9b23ec9edd02faf6ccde8217


  <img width="1920" height="1080" alt="Aptos" src="https://github.com/user-attachments/assets/a0935b0e-bcc4-473d-a73f-10d9ac371f5f" />


- **Deployed Contract Address**: `0xYOUR_CONTRACT_ADDRESS`
- **Functions**:
  1. `create_rental(owner: &signer, amount: u64)` – Creates a rental listing with a specified rent amount.  
  2. `rent_item(renter: &signer, owner_addr: address)` – Transfers the rent from renter to owner and marks the rental as completed.
  

---

