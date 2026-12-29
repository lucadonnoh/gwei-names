# forge script script/Deploy.s.sol:Deploy \
#   --rpc-url fuji \
#   --sender $OWNER \
#   -vvvv
# forge script script/Deploy.s.sol:Deploy \
#   --rpc-url fuji \
#   --private-key "$PRIVATE_KEY" \
#   --broadcast \
#   --verify \
#   --verifier-url "https://api.routescan.io/v2/network/testnet/evm/43113/etherscan" \
#   --etherscan-api-key "verifyContract"

# forge script script/DeployGnsUniversalResolver.s.sol:DeployGnsUniversalResolver \
#   --rpc-url fuji \
#   --sender $OWNER \
#   -vvvv
forge script script/DeployGnsUniversalResolver.s.sol:DeployGnsUniversalResolver \
  --rpc-url fuji \
  --private-key "$PRIVATE_KEY" \
  --broadcast \
  --verify \
  --verifier-url "https://api.routescan.io/v2/network/testnet/evm/43113/etherscan" \
  --etherscan-api-key "verifyContract"

# forge script script/DeployHumanRegistrar.s.sol:DeployHumanRegistrar \
#   --rpc-url fuji \
#   --sender $OWNER \
#   -vvvv
# forge script script/DeployHumanRegistrar.s.sol:DeployHumanRegistrar \
#   --rpc-url fuji \
#   --private-key "$PRIVATE_KEY" \
#   --broadcast \
#   --verify \
#   --verifier-url "https://api.routescan.io/v2/network/testnet/evm/43113/etherscan" \
#   --etherscan-api-key "verifyContract"

# forge script script/DeployGnsIntegrationVoting.s.sol:DeployGnsIntegrationVoting \
#   --rpc-url fuji \
#   --sender $OWNER \
#   -vvvv
# forge script script/DeployGnsIntegrationVoting.s.sol:DeployGnsIntegrationVoting \
#   --rpc-url fuji \
#   --private-key "$PRIVATE_KEY" \
#   --broadcast \
#   --verify \
#   --verifier-url "https://api.routescan.io/v2/network/testnet/evm/43113/etherscan" \
#   --etherscan-api-key "verifyContract"

# forge script script/DeployGnsPosts.s.sol:DeployGnsPosts \
#   --rpc-url fuji \
#   --sender $OWNER \
#   -vvvv
# forge script script/DeployGnsPosts.s.sol:DeployGnsPosts \
#   --rpc-url fuji \
#   --private-key "$PRIVATE_KEY" \
#   --broadcast \
#   --verify \
#   --verifier-url "https://api.routescan.io/v2/network/testnet/evm/43113/etherscan" \
#   --etherscan-api-key "verifyContract"
