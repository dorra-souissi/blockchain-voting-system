**Énoncé :**

Nom du contrat : VotingProduct

Objectif :

Créer un Smart Contract en Solidity permettant de gérer un système de vote sur des produits avec différents rôles :
- Un administrateur (Admin).
- 3 jurys.
- Des utilisateurs normaux.
Fonctionnement :
1. L'administrateur choisit 3 jurys.
2. Les jurys peuvent ajouter des produits.
3. Tout le monde peut voter pour les produits.
4. Les jurys ont un poids de vote plus élevé (10 votes).
5. Les utilisateurs normaux ont un seul vote.
6. Seuls les jurys peuvent consulter les résultats.
7. Seuls les jurys peuvent supprimer (désactiver) les produits.
_______________________________________________________________________________________________________________________________

**Code Solidity**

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
