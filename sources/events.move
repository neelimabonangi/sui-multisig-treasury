#[allow(unused_field)]
module multi_sig_treasury::events {

    struct ProposalCreated has copy, drop, store {
        proposal: address,
        creator: address,
    }

    struct ProposalApproved has copy, drop, store {
        proposal: address,
        signer: address,
    }

    struct ProposalExecuted has copy, drop, store {
        proposal: address,
    }
}

