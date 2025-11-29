module multi_sig_treasury::treasury {
    use std::vector;
    use sui::object;
    use sui::tx_context::TxContext;
    use sui::transfer;

    /// Main Treasury object
    struct Treasury has key {
        id: object::UID,
        signers: vector<address>,
        threshold: u8,
    }

    public fun get_signers(t: &Treasury): &vector<address> {
        &t.signers
    }

    public fun get_threshold(t: &Treasury): u8 {
        t.threshold
    }

    /// Create Treasury (shared object)
    public entry fun create_treasury(
        signers: vector<address>,
        threshold: u8,
        ctx: &mut TxContext,
    ) {
        let n = vector::length(&signers);

        // Check valid signer list
        assert!(n > 0, 1);
        assert!((threshold as u64) <= n && threshold > 0, 2);

        let treasury = Treasury {
            id: object::new(ctx),
            signers,
            threshold,
        };

        // Share the created object
        transfer::share_object(treasury);
    }
}



