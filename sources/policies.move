module multi_sig_treasury::policies {
    use std::vector;

    /// Simple per-transaction spending limit policy
    struct SpendingLimitPolicy has copy, drop, store {
        per_tx_limit: u64,
    }

    public fun new_spending_limit_policy(limit: u64): SpendingLimitPolicy {
        SpendingLimitPolicy { per_tx_limit: limit }
    }

    public fun validate_spend(p: &SpendingLimitPolicy, amount: u64): bool {
        amount <= p.per_tx_limit
    }

    /// Simple whitelist policy – only these addresses are allowed recipients
    struct WhitelistPolicy has copy, drop, store {
        allowed: vector<address>,
    }

    public fun new_whitelist_policy(addresses: vector<address>): WhitelistPolicy {
        WhitelistPolicy { allowed: addresses }
    }

    public fun is_allowed(p: &WhitelistPolicy, addr: address): bool {
        let n = vector::length(&p.allowed);
        let i = 0;
        while (i < n) {
            if (vector::borrow(&p.allowed, i) == &addr) {
                return true
            };
            i = i + 1;
        };
        false
    }

    /// Very basic category policy (just checks if category id is in allowed list)
    struct CategoryPolicy has copy, drop, store {
        allowed_categories: vector<u8>,
    }

    public fun new_category_policy(cats: vector<u8>): CategoryPolicy {
        CategoryPolicy { allowed_categories: cats }
    }

    public fun is_category_allowed(p: &CategoryPolicy, cat: u8): bool {
        let n = vector::length(&p.allowed_categories);
        let i = 0;
        while (i < n) {
            if (*vector::borrow(&p.allowed_categories, i) == cat) {
                return true
            };
            i = i + 1;
        };
        false
    }
}




