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

**Package ID**: `0xa347679f7b7be206e8a1be74abd3d40391b9008f9e378f94894db25e0faaa399`

**Transaction Hash**: `HxWtuFArpAb1EBqKyoxaECido2JJ2x3TdJp99jH5UF94`

**Network**: Sui Testnet

**Explorer Link**: `https://suiscan.xyz/testnet/object/0xa347679f7b7be206e8a1be74abd3d40391b9008f9e378f94894db25e0faaa399`

## 💻 Usage Examples

### Using Sui CLI

1. **Create a Counter:**

```bash
sui client call \
  --package 0xa347679f7b7be206e8a1be74abd3d40391b9008f9e378f94894db25e0faaa399 \
  --module counter \
  --function create_counter \
  --gas-budget 10000000
```

2. **Increment a Counter:**

```bash
sui client call \
  --package 0xa347679f7b7be206e8a1be74abd3d40391b9008f9e378f94894db25e0faaa399 \
  --module counter \
  --function increment \
  --args [COUNTER_OBJECT_ID] \
  --gas-budget 10000000
```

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
