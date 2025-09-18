module MyModule::BadgeWallet {
    use aptos_framework::signer;
    use std::string::String;
    use std::vector;

    /// Struct representing a digital badge/credential NFT
    struct Badge has store, copy, drop {
        id: u64,                    // Unique identifier for the badge
        title: String,              // Title of the credential/badge
        issuer: address,            // Address of the issuer/authority
        issue_date: u64,            // Timestamp when badge was issued
        metadata: String,           // Additional metadata or description
    }

    /// Struct representing the user's badge wallet
    struct BadgeWallet has store, key {
        badges: vector<Badge>,      // Vector to store all badges
        total_badges: u64,          // Counter for total badges owned
    }

    /// Function to create a new badge wallet for a user
    public fun create_wallet(owner: &signer) {
        let wallet = BadgeWallet {
            badges: vector::empty<Badge>(),
            total_badges: 0,
        };
        move_to(owner, wallet);
    }

    /// Function to add a new badge/credential to the wallet
    public fun add_badge(
        owner: &signer,
        wallet_owner: address,
        badge_id: u64,
        title: String,
        issuer: address,
        issue_date: u64,
        metadata: String
    ) acquires BadgeWallet {
        // Only the wallet owner can add badges to their wallet
        assert!(signer::address_of(owner) == wallet_owner, 1);
        
        let wallet = borrow_global_mut<BadgeWallet>(wallet_owner);
        
        let new_badge = Badge {
            id: badge_id,
            title,
            issuer,
            issue_date,
            metadata,
        };
        
        vector::push_back(&mut wallet.badges, new_badge);
        wallet.total_badges = wallet.total_badges + 1;
    }
}