#[allow(lint(public_entry))]
module multi_sig_treasury::manager {
    use sui::object;
    use sui::transfer;
    use sui::tx_context::TxContext;
    use std::vector;

    use multi_sig_treasury::policies::{
        new_spending_limit_policy,
        new_whitelist_policy,
        new_category_policy,
        SpendingLimitPolicy,
        WhitelistPolicy,
        CategoryPolicy
    };

    struct PolicyManager has key {
        id: object::UID,
        spending: SpendingLimitPolicy,
        whitelist: WhitelistPolicy,
        category: CategoryPolicy
    }

    /// Create default policy manager (all defaults)
    public entry fun create_manager(ctx: &mut TxContext) {

        // USE CONSTRUCTORS → allowed
        let spending = new_spending_limit_policy(10000000);
        let wl = new_whitelist_policy(vector::empty<address>());
        let cat = new_category_policy(vector::empty<u8>());

        let manager = PolicyManager {
            id: object::new(ctx),
            spending,
            whitelist: wl,
            category: cat
        };

        transfer::share_object(manager);
    }

    public fun get_spending(m: &PolicyManager): &SpendingLimitPolicy { &m.spending }
    public fun get_whitelist(m: &PolicyManager): &WhitelistPolicy { &m.whitelist }
    public fun get_category(m: &PolicyManager): &CategoryPolicy { &m.category }
}


