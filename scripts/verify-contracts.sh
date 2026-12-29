NAMENFT=0xB671973E737c1793eE5AbCaA97769d7a81445704
REGISTRAR_NAME=0x1f8ae6e623ef11a63615538815807663652082f3
UNIVERSAL_RESOLVER=0x746515c4FA6Df4e0E57f616985a365a5999B36d8
# check NameNFT symbol
cast call $NAMENFT "symbol()(string)" --rpc-url $FUJI_RPC_URL
# check Registrar name
cast call $REGISTRAR_NAME "name()(address)" --rpc-url $FUJI_RPC_URL
# register test.gwei
# 1. Generate commitment (replace $OWNER with your wallet address and $SECRET with any bytes32)
SECRET=$(cast keccak "my-secret")
COMMIT=$(cast call $NAMENFT \
  "makeCommitment(string,address,bytes32)(bytes32)" "test" $OWNER $SECRET \
  --rpc-url $FUJI_RPC_URL)

# 2. Commit
# cast send $NAMENFT \
#   "commit(bytes32)" $COMMIT \
#   --rpc-url $FUJI_RPC_URL --private-key $PRIVATE_KEY

# 3. Wait >= 60 seconds (MIN_COMMITMENT_AGE), then reveal
# sleep 65 && cast send $NAMENFT \
#   "reveal(string,bytes32)" "test" $SECRET \
#   --value 0.01ether \
#   --rpc-url $FUJI_RPC_URL --private-key $PRIVATE_KEY

NODE=$(cast namehash test.gwei)
# DNS-encoded: 0x04 "test" 0x04 "gwei" 0x00
DNS_NAME=0x0474657374046777656900
TOKEN_ID=$(cast to-dec "$NODE")
# cast send $NAMENFT \
#   "setAddr(uint256,address)" "$TOKEN_ID" "$OWNER" \
#   --rpc-url "$FUJI_RPC_URL" --private-key "$PRIVATE_KEY"
CALLDATA=$(cast calldata "addr(bytes32)" "$NODE")
cast call $UNIVERSAL_RESOLVER \
  "resolve(bytes,bytes)(bytes,address)" "$DNS_NAME" "$CALLDATA" \
  --rpc-url "$FUJI_RPC_URL"
cast call $NAMENFT \
  "addr(bytes32)(address)" "$NODE" \
  --rpc-url "$FUJI_RPC_URL"
cast call $UNIVERSAL_RESOLVER \
  "gns()(address)" \
  --rpc-url "$FUJI_RPC_URL"
cast call $NAMENFT \
  "ownerOf(uint256)(address)" "$TOKEN_ID" \
  --rpc-url "$FUJI_RPC_URL"
