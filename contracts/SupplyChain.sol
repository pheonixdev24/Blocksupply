// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SupplyChain {
    struct Product {
        uint256 id;
        string name;
        string description;
        address owner;
        uint256 timestamp;
    }
    
    uint256 public productCount;
    mapping(uint256 => Product) public products;
    
    event ProductCreated(uint256 id, string name);
    
    function createProduct(string memory _name, string memory _description) public {
        productCount++;
        products[productCount] = Product(
            productCount,
            _name,
            _description,
            msg.sender,
            block.timestamp
        );
        emit ProductCreated(productCount, _name);
    }
    
    function getProduct(uint256 _id) public view returns (
        uint256 id,
        string memory name,
        string memory description,
        address owner,
        uint256 timestamp
    ) {
        Product memory p = products[_id];
        return (p.id, p.name, p.description, p.owner, p.timestamp);
    }
}