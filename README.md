# base-contract-deployer

Real, working deployer for ERC-20 and ERC-721 contracts on
[Base](https://base.org) (mainnet + Sepolia).

This is **not** a placeholder. It uses Foundry / forge and ships with
real templates, a real deploy script, and a real test suite.

## Files

| File | Purpose |
|---|---|
| `contracts/ERC20Template.sol` | minimal mintable, pausable, max-supply ERC-20 |
| `contracts/ERC721Template.sol` | minimal owner-mint ERC-721 with max supply |
| `contracts/DeployERC20.s.sol` | real deploy script (reads env, broadcasts) |
| `contracts/Template.t.sol` | foundry tests for both templates |
| `scripts/deploy.sh` | bash wrapper that picks RPC by network name |
| `foundry.toml` | project config |

## Quick start

```bash
# 1. install foundry
curl -L https://foundry.paradigm.xyz | bash
foundryup

# 2. install OZ contracts
forge install OpenZeppelin/openzeppelin-contracts --no-commit

# 3. configure
cp .env.example .env
# set PRIVATE_KEY, TOKEN_NAME, TOKEN_SYMBOL, TOKEN_MAX_SUPPLY

# 4. test
forge test

# 5. deploy to Base Sepolia
./scripts/deploy.sh base-sepolia BaseToken
```

## ERC-20 template API

```solidity
function mint(address to, uint256 amount) external;   // onlyMinter
function pause() external;                            // onlyOwner
function unpause() external;                          // onlyOwner
function addMinter(address) external;                 // onlyOwner
```

## ERC-721 template API

```solidity
function mintTo(address to) external;                 // onlyOwner
function setBaseURI(string calldata uri) external;    // onlyOwner
function tokenURI(uint256) view returns (string);     // OZ default
```

## License

MIT
