# SkillStack


> Verifiable micro-credentials for the future of work

SkillStack is a blockchain-based credentialing system that enables stackable, verifiable skill acquisition across formal and informal learning contexts. Built on Stacks blockchain using Clarity smart contracts.

## Overview

SkillStack creates an immutable, transparent record of competency-based achievements that bridges the gap between education and employment. Each credential is a non-fungible token (NFT) representing verified skill mastery.

## Core Features

### 🎓 Stackable Micro-Credentials
- Modular skill units that build upon each other
- Clear prerequisite chains ensure learning progression
- Industry-aligned competency frameworks
- Multiple credential levels (foundational, intermediate, advanced)

### 🔐 Verifiable Issuance
- Authorized institutional issuers only
- Competency-based assessment requirements
- Immutable blockchain records
- IPFS metadata for detailed credential information

### 🛤️ Learning Pathways
- Pre-defined skill stacks for career paths
- Industry-specific credential bundles
- Automatic pathway completion tracking
- Cross-institutional recognition

### 🏢 Industry Standards
- Taxonomy aligned with labor market needs
- Employer-recognized competencies
- Interoperable credential framework
- Quality assurance through authorized issuers

## Smart Contract Architecture

### Contract: `skillstack-core.clar`

**Core Data Structures:**
- `credential-types`: Defines skill credentials with prerequisites
- `issued-credentials`: NFT records of earned credentials
- `skill-pathways`: Career-oriented credential bundles
- `authorized-issuers`: Verified educational institutions

**Key Functions:**

#### For Administrators
```clarity
(add-issuer principal institution-name)
```
Authorize educational institutions to issue credentials

#### For Issuers
```clarity
(create-credential-type name industry level prerequisite)
```
Define new micro-credential types

```clarity
(issue-credential holder type-id assessment-score metadata-uri)
```
Award credential to learner after assessment

```clarity
(create-pathway pathway-id name industry required-credentials)
```
Create career-aligned credential bundles

#### For Learners
```clarity
(has-credential holder type-id)
```
Check if user has earned a specific credential

```clarity
(check-pathway-completion holder pathway-id)
```
Verify completion of a full learning pathway

## Use Cases

### 1. Technical Training Programs
```
Pathway: Full-Stack Web Development
├─ Credential 1: HTML/CSS Fundamentals (Level 1)
├─ Credential 2: JavaScript Essentials (Level 1, requires #1)
├─ Credential 3: React Development (Level 2, requires #2)
└─ Credential 4: Backend APIs (Level 2, requires #2)
```

### 2. Vocational Skills
```
Pathway: Agricultural Extension Officer
├─ Credential 1: Soil Science Basics
├─ Credential 2: Crop Management
├─ Credential 3: Farmer Training Methods
└─ Credential 4: Digital Farm Records
```

### 3. Professional Development
```
Pathway: Project Management Professional
├─ Credential 1: Agile Fundamentals
├─ Credential 2: Risk Management (requires #1)
├─ Credential 3: Stakeholder Communication
└─ Credential 4: Budget Planning
```

## Getting Started

### Prerequisites
- Stacks wallet (Leather, Xverse, etc.)
- Clarity CLI for local testing
- Node.js 16+ (for integration)

### Installation

```bash
# Clone repository
git clone https://github.com/yourusername/skillstack.git
cd skillstack

# Install Clarinet (Clarity development tool)
curl -L https://github.com/hirosystems/clarinet/releases/download/v1.8.0/clarinet-linux-x64.tar.gz | tar xz
sudo mv clarinet /usr/local/bin

# Initialize project
clarinet integrate

# Run tests
clarinet test
```

### Deployment

```bash
# Deploy to testnet
clarinet deploy --testnet

# Deploy to mainnet
clarinet deploy --mainnet
```

## Integration Example

```javascript
// Connect to SkillStack contract
import { openContractCall } from '@stacks/connect';

// Issue a credential
const issueCredential = async (holder, typeId, score, metadataUri) => {
  await openContractCall({
    contractAddress: 'ST1234...',
    contractName: 'skillstack-core',
    functionName: 'issue-credential',
    functionArgs: [
      principalCV(holder),
      uintCV(typeId),
      uintCV(score),
      stringAsciiCV(metadataUri)
    ]
  });
};

// Check pathway completion
const checkCompletion = async (holder, pathwayId) => {
  const result = await callReadOnlyFunction({
    contractAddress: 'ST1234...',
    contractName: 'skillstack-core',
    functionName: 'check-pathway-completion',
    functionArgs: [principalCV(holder), uintCV(pathwayId)]
  });
  return result;
};
```

## Roadmap

### Phase 1: Core Infrastructure ✅
- [x] Credential NFT system
- [x] Issuer authorization
- [x] Prerequisite chains
- [x] Pathway definitions

### Phase 2: Enhanced Features (Coming Soon)
- [ ] Verification mechanisms with assessments
- [ ] Skill expiration and renewal
- [ ] Labor market integration
- [ ] AI-assisted evaluation

### Phase 3: Ecosystem Expansion
- [ ] Multi-source recognition
- [ ] Work experience conversion
- [ ] Cross-institutional credit
- [ ] Industry partnerships

## Data Model

### Credential Type
```clarity
{
  name: "JavaScript Essentials",
  industry: "Tech",
  level: 1,
  prerequisite: (some u1),  // Optional prerequisite ID
  issuer: ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM,
  active: true
}
```

### Issued Credential (NFT)
```clarity
{
  holder: ST2CY5V39NHDPWSXMW9QDT3HC3GD6Q6XX4CFRK9AG,
  type-id: u5,
  issued-at: u12345,
  issuer: ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM,
  assessment-score: u85,
  metadata-uri: "ipfs://QmX7Y8Z..."
}
```

### Learning Pathway
```clarity
{
  name: "Web Developer",
  industry: "Technology",
  required-credentials: [u1, u2, u3, u4],
  active: true
}
```

## Security Considerations

- **Issuer Authorization**: Only verified institutions can issue credentials
- **Prerequisite Enforcement**: Smart contract validates learning progression
- **Immutable Records**: Credentials cannot be altered once issued
- **NFT Ownership**: Verifiable proof of credential ownership

## Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

### Development Setup
```bash
# Fork and clone
git checkout -b feature/your-feature

# Make changes and test
clarinet test

# Submit PR
git push origin feature/your-feature
```

## License

MIT License - see [LICENSE](LICENSE) for details

## Contact

- Website: https://skillstack.io
- Twitter: @skillstack_dev
- Email: hello@skillstack.io

## Acknowledgments

Built on Stacks blockchain for Bitcoin-secured smart contracts. Special thanks to the Clarity developer community.

---

**SkillStack** - Building the credential infrastructure for lifelong learning
