# VotingProduct - Blockchain Voting System

## About the Project
VotingProduct is a blockchain-based voting system developed using Solidity. It allows users to vote for different products through a Smart Contract.

The system defines three types of participants: an administrator, three jury members, and normal users.

## Main Features
- **Admin Management:** The administrator can select up to three jury members.
- **Product Management:** Jury members can add products to the voting system.
- **Voting System:** All users can vote for available products.
- **Weighted Voting:** Jury votes have a weight of 10, while normal user votes have a weight of 1.
- **Results Access:** Only jury members can consult product voting results.
- **Product Deactivation:** Jury members can deactivate products.

## Smart Contract Functions
- `selectJury()` – Select jury members.
- `addProduct()` – Add a new product.
- `vote()` – Vote for a product.
- `getVotes()` – Consult product voting results.
- `deleteProduct()` – Deactivate a product.
- `getProductsCount()` – Get the total number of products.
- `getProduct()` – Get a product name.

## Technologies
- Solidity
- Smart Contracts
- Blockchain Technology

## Project Type
Academic Blockchain Development Project.

## Author
**Dorra Souissi**

Software Engineering and Information Systems Student.
