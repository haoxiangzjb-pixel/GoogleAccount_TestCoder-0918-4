// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BalanceStorage {
    // Mapping para almacenar balances por dirección
    mapping(address => uint256) public balances;

    // Función para actualizar el balance de una dirección
    function setBalance(address _account, uint256 _amount) public {
        balances[_account] = _amount;
    }

    // Función para obtener el balance de una dirección
    function getBalance(address _account) public view returns (uint256) {
        return balances[_account];
    }
}
