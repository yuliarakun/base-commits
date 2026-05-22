
#!/bin/bash

PRIVATE_KEY="cc921d9307141e6e513361b03463693977285de17be65b428545ec11c6fb6043"

RPC_URL="https://mainnet.base.org"

for i in $(seq 3 10)

do

  echo "Deploying contract $i..."

  forge create --rpc-url $RPC_URL \

    --private-key $PRIVATE_KEY \

    src/Counter.sol:Counter

  echo "Done contract $i"

  sleep 3

done

