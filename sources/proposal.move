#[allow(lint(public_entry))]
module multi_sig_treasury::proposal {
    use std::vector;
    use sui::object;
    use sui::tx_context;
    use sui::tx_context::TxContext;
    use sui::transfer;
    use multi_sig_treasury::treasury::{Self as TreasuryMod, Treasury};

    /// Simple Proposal struct for multi-sig treasury
    struct Proposal has key {
        id: object::UID,
        // Link to the treasury this proposal belongs to
        treasury_id: object::ID,

        creator: address,
        description: vector<u8>,

        approvals: vector<address>,
        threshold: u8,

        executed: bool,
        cancelled: bool,
    }

    /// Create a new proposal for a given treasury
    public entry fun create_proposal(
        treasury: &Treasury,
        description: vector<u8>,
        ctx: &mut TxContext,
    ) {
        //  Correct way: pass the whole Treasury (has key), not treasury.id
        let treasury_id = object::id(treasury);

        let proposal = Proposal {
            id: object::new(ctx),
            treasury_id,
            creator: tx_context::sender(ctx), // ✅ correct module call
            description,
            approvals: vector::empty<address>(),
            threshold: TreasuryMod::get_threshold(treasury),
            executed: false,
            cancelled: false,
        };

        // Make it a shared object so multiple signers can interact
        transfer::share_object(proposal);
    }

    /// Approve a proposal
    public entry fun approve(
        proposal: &mut Proposal,
        signer: address,
    ) {
        assert!(!proposal.executed, 100);
        assert!(!proposal.cancelled, 101);

        // Very simple: no duplicate-check now
        vector::push_back(&mut proposal.approvals, signer);
    }

    /// Cancel a proposal (only creator)
    public entry fun cancel(
        proposal: &mut Proposal,
        signer: address,
    ) {
        assert!(signer == proposal.creator, 200);
        assert!(!proposal.executed, 201);

        proposal.cancelled = true;
    }

    /// Execute a proposal once threshold approvals are met
    public entry fun execute(
        proposal: &mut Proposal,
        _treasury: &mut Treasury,
        _ctx: &mut TxContext,
    ) {
        assert!(!proposal.executed, 300);
        assert!(!proposal.cancelled, 301);

        let approvals = vector::length(&proposal.approvals);
        assert!(approvals >= (proposal.threshold as u64), 302);

        // Here we would normally move coins from Treasury.
        // For your assignment demo, we just mark it executed.
        proposal.executed = true;
    }

    /// View function: who approved this proposal?
    public fun get_approvals(p: &Proposal): &vector<address> {
        &p.approvals
    }
}







