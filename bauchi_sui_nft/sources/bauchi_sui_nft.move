module bauchi_sui_nft::bauchi_sui_nft;
use std::string::String;
use sui::display;
use sui::package;

public struct BAUCHI_SUI_NFT has drop{}

public struct BauchiSuiNFT has key{
    id: UID,
    name: String,
    description: String,
}

fun init (otw: BAUCHI_SUI_NFT, ctx: &mut TxContext){
    let publisher = package::claim(otw, ctx);
    let mut display = display::new<BauchiSuiNFT>(&publisher, ctx);
    display.add(b"image_url".to_string(), b"https://i.ibb.co/FqdZ6rXX/20250809-135450.jpg".to_string());
    display.update_version();
    transfer::public_transfer(display, ctx.sender());
    transfer::public_transfer(publisher, ctx.sender());
}

public fun mint_to_address(
    name: String,
    addr: address,
    ctx: &mut TxContext,
) {
    let nft = BauchiSuiNFT {
        id: object::new(ctx),
        name,
        description: b"Bauch Sui Workshop 9th August 2025 (BlockchainBard)".to_string()
    };
    transfer::transfer(nft, addr);
}

