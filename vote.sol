
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract VotingProduct {

    address public admin;

    struct Product {
        string name;
        uint voteCount;
        bool exists;
    }

    Product[] public products;

    mapping(address => bool) public isJury;

    address[] public juries;

    constructor() {
        admin = msg.sender;
    }

    modifier onlyAdmin() {
        require(msg.sender == admin, "Acces refuse : vous n'etes pas admin");
        _;
    }

    modifier onlyJury() {
        require(isJury[msg.sender], "Acces refuse : vous n'etes pas jury");
        _;
    }

    function selectJury(address _addr) public onlyAdmin {
        require(juries.length < 3, "Limite de 3 jurys atteinte");
        require(!isJury[_addr], "Cette adresse est deja jury");

        isJury[_addr] = true;
        juries.push(_addr);
    }

    function addProduct(string memory _name) public onlyJury {
        products.push(Product(_name, 0, true));
    }

    function vote(uint _index) public {
        require(_index < products.length, "Produit invalide");
        require(products[_index].exists, "Produit supprime");

        if (isJury[msg.sender]) {
            products[_index].voteCount += 10;
        } else {
            products[_index].voteCount += 1;
        }
    }

    function getVotes(uint _index) public view onlyJury returns (uint) {
        require(_index < products.length, "Produit invalide");

        return products[_index].voteCount;
    }

    function deleteProduct(uint _index) public onlyJury {
        require(_index < products.length, "Produit invalide");

        products[_index].exists = false;
    }

    function getProductsCount() public view returns (uint) {
        return products.length;
    }

    function getProduct(uint _index) public view returns (string memory) {
        require(_index < products.length, "Produit invalide");

        return products[_index].name;
    }
}
