# Simple On-Chain Counter DApp

A decentralized counter application on the Sui blockchain where users can create and manage their own personal counters.

## 📋 Project Overview

This DApp demonstrates fundamental Sui Move concepts including:

- Object ownership and transfer
- Entry functions for blockchain interactions
- Event emission for on-chain activity tracking
- Timestamp handling
- Basic error handling

## 🏗️ Implementation Details

### Counter Structure

Each `Counter` object contains:

- **`id`**: Unique identifier (UID)
- **`owner`**: Address of the counter owner
- **`value`**: Current count (starts at 0)
- **`creation_timestamp`**: Timestamp when the counter was created

### Available Functions

#### 1. `create_counter()`

Creates a new personal counter owned by the caller.

- Initializes counter value to 0
- Records creation timestamp
- Emits `CounterCreated` event
- Transfers ownership to the creator

#### 2. `increment(counter: &mut Counter)`

Increments the counter value by 1.

- Requires mutable reference to the counter
- Emits `CounterIncremented` event with old and new values
- Records timestamp of increment

#### 3. `get_value(counter: &Counter): u64`

Returns the current counter value (read-only).

#### 4. `get_owner(counter: &Counter): address`

Returns the owner's address (read-only).

#### 5. `get_creation_timestamp(counter: &Counter): u64`

Returns the creation timestamp (read-only).

### Events

The module emits two types of events:

**`CounterCreated`**

```move
{
    counter_id: ID,
    owner: address,
    timestamp: u64,
}
```

**`CounterIncremented`**

```move
{
    counter_id: ID,
    old_value: u64,
    new_value: u64,
    timestamp: u64,
}
```

## 🚀 Building and Deployment

### Prerequisites

1. Install Sui CLI:

```bash
cargo install --locked --git https://github.com/MystenLabs/sui.git --branch testnet sui
```

2. Configure Sui CLI for testnet:

```bash
sui client new-env --alias testnet --rpc https://fullnode.testnet.sui.io:443
sui client switch --env testnet
```

3. Get testnet SUI tokens:

```bash
sui client faucet
```

### Build the Contract

```bash
sui move build
```

### Test the Contract

Run the included unit tests:

```bash
sui move test
```

### Deploy to Sui Testnet

1. Publish the package:

```bash
sui client publish --gas-budget 100000000
```

2. Save the Package ID from the output (looks like `0x...`)

## 📦 Deployment Information

**Package ID**: `[TO BE FILLED AFTER DEPLOYMENT]`

**Transaction Hash**: `[TO BE FILLED AFTER DEPLOYMENT]`

**Network**: Sui Testnet

**Explorer Link**: `https://suiscan.xyz/testnet/object/[PACKAGE_ID]`

## 💻 Usage Examples

### Using Sui CLI

1. **Create a Counter:**

```bash
sui client call \
  --package [PACKAGE_ID] \
  --module counter \
  --function create_counter \
  --gas-budget 10000000
```

2. **Increment a Counter:**

```bash
sui client call \
  --package [PACKAGE_ID] \
  --module counter \
  --function increment \
  --args [COUNTER_OBJECT_ID] \
  --gas-budget 10000000
```

### Using TypeScript SDK

```typescript
import { TransactionBlock } from "@mysten/sui.js/transactions";
import { SuiClient } from "@mysten/sui.js/client";

const client = new SuiClient({ url: "https://fullnode.testnet.sui.io:443" });

// Create a counter
const tx = new TransactionBlock();
tx.moveCall({
  target: `${PACKAGE_ID}::counter::create_counter`,
});

// Increment a counter
const txIncrement = new TransactionBlock();
txIncrement.moveCall({
  target: `${PACKAGE_ID}::counter::increment`,
  arguments: [txIncrement.object(COUNTER_OBJECT_ID)],
});
```

## 🔍 Verification

After deployment, you can verify your contract on:

- **Sui Explorer**: https://suiscan.xyz/testnet/home
- Search for your Package ID or Transaction Hash

## 📚 Resources

- [Sui Move Documentation](https://docs.sui.io/concepts/sui-move-concepts)
- [Sui Explorer (Testnet)](https://suiscan.xyz/testnet/home)
- [Sui Move by Example](https://examples.sui.io/)
- [Sui TypeScript SDK](https://sdk.mystenlabs.com/typescript)

## 🏛️ Architecture Notes

This implementation uses **owned objects** rather than shared objects:

- Each counter is owned by the user who creates it
- Only the owner can perform transactions on their counter
- Better performance and lower gas costs compared to shared objects
- Natural access control through object ownership

## 🧪 Testing

The module includes comprehensive unit tests:

- `test_create_counter`: Verifies counter creation and initialization
- `test_increment`: Tests increment functionality and value updates

Run tests with:

```bash
sui move test
```

## 📄 License

Apache-2.0

## 🤝 Contributing

This is a learning project. Feel free to fork and experiment!

---

**Note**: Remember to replace `[PACKAGE_ID]`, `[COUNTER_OBJECT_ID]`, and deployment information after publishing to testnet.
