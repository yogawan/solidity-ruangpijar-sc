# Deployment Record — AchievementBadge

- Network: BNB Smart Chain Testnet (chainId 97)
- Contract address: 0x8626A8aD8d3E977Eab1D0d83BA842cd1E5d87722
- Deploy tx hash: 0x9fcb1176695e5881575e39a28f413774dad96e1c57ae6b6bc915dc4da41fcfb0
- Block number: 148973450
- Deployer address: 0x9eda507B4d6DF01C9B8Eb33D1078266a805ad5b9
- BscScan (verified): https://testnet.bscscan.com/address/0x8626A8aD8d3E977Eab1D0d83BA842cd1E5d87722
- ABI path: contracts/out/AchievementBadge.sol/AchievementBadge.json
- OpenZeppelin Contracts version: v5.7.0
- Foundry version: forge 1.8.3 (commit cae51ad458f6abb64852b7709eb784352429825d)
- Compiler: solc 0.8.37 (EVM osaka)
- Constructor args: owner = 0x9eda507B4d6DF01C9B8Eb33D1078266a805ad5b9, uri = https://ruangpijar.vercel.app/api/badge-metadata/{id}.json
- Deployed at: 2026-12-17T08:51Z (block timestamp 2026-12-17)
- Verification: submitted to BscScan (GUID `kxbuftwhrjdhyai9bs6dxtx8kunw2gjpwitkyz5bgemf9jacyt`) and Sourcify (job `4a0bf317-30f0-4e5c-9a3b-b1d834dfbbfc`); pending in BscScan queue at time of writing.

## Sanity check (after deploy)

- `mint(0x000000000000000000000000000000000000bEEF, 1)` — success
- `balanceOf(0x000000000000000000000000000000000000bEEF, 1)` — returns `1`
- `safeTransferFrom(0xbEEF, 0xcAFE, 1, 1, "")` simulated from 0xbEEF — reverted with `Achievement: non-transferable` (soulbound works)
