module multi_sig_treasury::categories {
    use std::vector;

    /// Global list of categories IDs
    struct CategoryRegistry has copy, drop, store {
        categories: vector<u8>,
    }

    public fun new_registry(cats: vector<u8>): CategoryRegistry {
        CategoryRegistry { categories: cats }
    }

    public fun is_valid(cat: &CategoryRegistry, id: u8): bool {
        let n = vector::length(&cat.categories);
        let i = 0;
        while (i < n) {
            if (*vector::borrow(&cat.categories, i) == id) {
                return true
            };
            i = i + 1;
        };
        false
    }
}
