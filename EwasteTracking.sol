// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title EwasteTracking
 * @dev Blockchain-Based Electronic Waste Tracking & Recycling Verification System
 * Flow: register -> collect -> transport -> process -> certify -> audit
 */
contract EwasteTracking {

    enum Role { NONE, CONSUMER, COLLECTOR, TRANSPORTER, RECYCLER, REGULATOR }

    mapping(address => Role) public roles;

    struct Batch {
        uint256 id;
        string category;
        uint256 weightKg;
        address currentHolder;
        bool processed;
        bool certified;
        string metadataHash;
        string materialsHash;
        uint256 recoveredKg;
    }

    mapping(uint256 => Batch) public batches;
    uint256 public nextId = 1;
    uint256 public certCount = 0;

    event BatchRegistered(uint256 id, address by, string metadataHash);
    event CustodyTransferred(uint256 id, address from, address to, uint256 ts);
    event ProcessingRecorded(uint256 id, string materialsHash, uint256 recoveredKg);
    event CertificateIssued(uint256 id, address recycler, uint256 certId);
    event RoleAssigned(address account, Role role);
   constructor() {
    roles[msg.sender] = Role.REGULATOR;
}
    modifier onlyRole(Role r) {
        require(roles[msg.sender] == r, "unauthorized");
        _;
    }

    // Step 0: Regulator gives roles to participants
    function assignRole(address a, Role r) external onlyRole(Role.REGULATOR) {
        roles[a] = r;
        emit RoleAssigned(a, r);
    }

    // Step 1: Consumer registers a new e-waste batch
    function registerBatch(string calldata category, uint256 weightKg, string calldata metadataHash)
        external onlyRole(Role.CONSUMER) returns (uint256)
    {
        batches[nextId] = Batch(nextId, category, weightKg, msg.sender, false, false, metadataHash, "", 0);
        emit BatchRegistered(nextId, msg.sender, metadataHash);
        return nextId++;
    }

    // Step 2: Current holder transfers custody (consumer -> collector -> recycler)
    function transferCustody(uint256 id, address to) external {
        Batch storage b = batches[id];
        require(b.currentHolder == msg.sender, "not current holder");
        b.currentHolder = to;
        emit CustodyTransferred(id, msg.sender, to, block.timestamp);
    }

    // Step 3: Recycler records processing (materials recovered)
    function recordProcessing(uint256 id, string calldata materialsHash, uint256 recoveredKg)
        external onlyRole(Role.RECYCLER)
    {
        Batch storage b = batches[id];
        require(b.currentHolder == msg.sender && !b.processed, "invalid");
        b.processed = true;
        b.materialsHash = materialsHash;
        b.recoveredKg = recoveredKg;
        emit ProcessingRecorded(id, materialsHash, recoveredKg);
    }

    // Step 4: Recycler issues ONE certificate per batch
    function issueCertificate(uint256 id) external onlyRole(Role.RECYCLER) {
        Batch storage b = batches[id];
        require(b.processed && !b.certified, "not eligible");
        b.certified = true;
        certCount++;
        emit CertificateIssued(id, msg.sender, certCount);
    }
}
