# E-Waste-Tracking-System
Blockchain-Based Electronic Waste Tracking and Recycling Verification System using Solidity and Ethereum.
1. Project Overview

The E-Waste Tracking System is a blockchain-based application designed to improve transparency, traceability, and accountability in electronic waste management.

The system uses Ethereum smart contracts developed in Solidity to track electronic waste batches from registration to collection, recycling, certification, and auditing.

2. Objectives

Track electronic waste throughout its lifecycle.

Maintain transparent custody records.

Prevent unauthorized operations.

Record recycling and recovered materials.

Issue digital recycling certificates.

Maintain tamper-evident records.

3. Technologies Used

Solidity

Ethereum Blockchain

Remix IDE

MetaMask

HTML

JavaScript

GitHub

4. System Actors

Regulator – Assigns roles to participants.

Consumer – Registers electronic waste batches.

Collector – Receives custody of waste.

Recycler – Records processing and issues certificates.

5. System Workflow

Regulator assigns participant roles.

Consumer registers an e-waste batch.

Consumer transfers custody to Collector.

Collector transfers custody to Recycler.

Recycler records processing details.

Recycler issues a recycling certificate.

Authorized and public read functions allow batch auditing.

6. Smart Contract Functions

assignRole() – Assigns participant roles.

registerBatch() – Registers electronic waste.

transferCustody() – Transfers batch ownership.

recordProcessing() – Records recycling information.

issueCertificate() – Issues a recycling certificate.

batches() – Retrieves batch information.

roles() – Retrieves participant roles.

7. Testing

The smart contract includes positive and negative test scenarios covering:

Successful batch registration.

Custody transfers.

Recycling record creation.

Certificate issuance.

Unauthorized registration attempts.

Invalid custody transfers.

Invalid batch processing.

Duplicate certificate prevention.

Duplicate processing prevention.

Off-chain data integrity verification.

8. Repository Structure

EwasteTracking.sol – Smart contract source code.

index.html – Web application interface.

README.md – Project documentation.

LICENSE – MIT License.

9. Deployment

The smart contract can be compiled and deployed using Remix IDE with Remix VM or a supported Ethereum test network.

10. License

This project is licensed under the MIT License.
