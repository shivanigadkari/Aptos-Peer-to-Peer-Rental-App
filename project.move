module MyModule::PeerToPeerRental {

    use aptos_framework::signer;
    use aptos_framework::coin;
    use aptos_framework::aptos_coin::AptosCoin;

    /// Struct to store rental details
    struct Rental has store, key {
        renter: address,   // Person renting the item
        amount: u64,       // Rent amount in coins
        active: bool,      // Whether rental is active
    }

    /// Function for owner to create a rental listing
    public fun create_rental(owner: &signer, amount: u64) {
        let rental = Rental {
            renter: signer::address_of(owner),
            amount,
            active: true,
        };
        move_to(owner, rental);
    }

    /// Function for a user to rent from the owner
    public fun rent_item(renter: &signer, owner_addr: address) acquires Rental {
        let rental = borrow_global_mut<Rental>(owner_addr);
        assert!(rental.active, 1); // Ensure rental is active

        // Transfer rent amount from renter to owner
        let payment = coin::withdraw<AptosCoin>(renter, rental.amount);
        coin::deposit<AptosCoin>(owner_addr, payment);

        rental.active = false; // Mark rental as completed
    }
}
