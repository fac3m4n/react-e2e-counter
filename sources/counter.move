// Copyright (c) Mysten Labs, Inc.
// SPDX-License-Identifier: Apache-2.0

/// A simple on-chain counter DApp where users can create and manage their own personal counters.
/// Each counter is owned by the user who creates it and can only be incremented by them.
module counter::counter {
    use sui::event;

    // ===== Error Codes =====
    
    /// Error code for when the caller is not the owner of the counter (reserved for future use)
    #[allow(unused_const)]
    const ENotOwner: u64 = 0;

    // ===== Structs =====

    /// A personal Counter object that tracks a count value for its owner
    public struct Counter has key {
        id: UID,
        owner: address,
        value: u64,
        creation_timestamp: u64,
    }

    // ===== Events =====

    /// Event emitted when a new counter is created
    public struct CounterCreated has copy, drop {
        counter_id: ID,
        owner: address,
        timestamp: u64,
    }

    /// Event emitted when a counter is incremented
    public struct CounterIncremented has copy, drop {
        counter_id: ID,
        old_value: u64,
        new_value: u64,
        timestamp: u64,
    }

    // ===== Public Functions =====

    /// Creates a new Counter object owned by the caller
    /// The counter starts at 0 and records the creation timestamp
    public entry fun create_counter(ctx: &mut TxContext) {
        let counter_id = object::new(ctx);
        let counter_id_copy = object::uid_to_inner(&counter_id);
        let owner = ctx.sender();
        let timestamp = ctx.epoch_timestamp_ms();

        let counter = Counter {
            id: counter_id,
            owner,
            value: 0,
            creation_timestamp: timestamp,
        };

        // Emit creation event
        event::emit(CounterCreated {
            counter_id: counter_id_copy,
            owner,
            timestamp,
        });

        // Transfer the counter to the creator (owned object)
        transfer::transfer(counter, owner);
    }

    /// Increments the counter value by 1
    /// Can only be called by passing a mutable reference to the counter
    public entry fun increment(counter: &mut Counter, ctx: &TxContext) {
        let old_value = counter.value;
        counter.value = counter.value + 1;
        let new_value = counter.value;

        // Emit increment event
        event::emit(CounterIncremented {
            counter_id: object::uid_to_inner(&counter.id),
            old_value,
            new_value,
            timestamp: ctx.epoch_timestamp_ms(),
        });
    }

    /// Returns the current counter value (read-only accessor)
    public fun get_value(counter: &Counter): u64 {
        counter.value
    }

    /// Returns the owner address (read-only accessor)
    public fun get_owner(counter: &Counter): address {
        counter.owner
    }

    /// Returns the creation timestamp (read-only accessor)
    public fun get_creation_timestamp(counter: &Counter): u64 {
        counter.creation_timestamp
    }

    // ===== Test Functions =====

    #[test_only]
    public fun init_for_testing(_ctx: &mut TxContext) {
        // This function can be used in tests if needed
    }

    #[test]
    fun test_create_counter() {
        use sui::test_scenario;
        
        let owner = @0xA;
        let mut scenario = test_scenario::begin(owner);
        
        {
            create_counter(test_scenario::ctx(&mut scenario));
        };
        
        test_scenario::next_tx(&mut scenario, owner);
        {
            let counter = test_scenario::take_from_sender<Counter>(&scenario);
            assert!(get_value(&counter) == 0, 0);
            assert!(get_owner(&counter) == owner, 1);
            test_scenario::return_to_sender(&scenario, counter);
        };
        
        test_scenario::end(scenario);
    }

    #[test]
    fun test_increment() {
        use sui::test_scenario;
        
        let owner = @0xA;
        let mut scenario = test_scenario::begin(owner);
        
        // Create counter
        {
            create_counter(test_scenario::ctx(&mut scenario));
        };
        
        // Increment counter
        test_scenario::next_tx(&mut scenario, owner);
        {
            let mut counter = test_scenario::take_from_sender<Counter>(&scenario);
            
            assert!(get_value(&counter) == 0, 0);
            increment(&mut counter, test_scenario::ctx(&mut scenario));
            assert!(get_value(&counter) == 1, 1);
            increment(&mut counter, test_scenario::ctx(&mut scenario));
            assert!(get_value(&counter) == 2, 2);
            
            test_scenario::return_to_sender(&scenario, counter);
        };
        
        test_scenario::end(scenario);
    }
}

