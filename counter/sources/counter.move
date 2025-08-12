module counter::counter;

public struct Counter has key{
    id: UID,
    value: u64 
}

public fun create_counter(ctx: &mut TxContext){
    let counter = Counter{
        id: object::new( ctx),
        value: 0
    };
    transfer::share_object(counter);
}

public fun increment_counter(counter: &mut Counter){
    counter.value = counter.value + 1
}

public fun delete_counter(counter: Counter){
    let Counter { id, value: _ } = counter;
    id.delete();
}

// 1 sui ==> 1_000_000_000 MIST