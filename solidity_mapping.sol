// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BalanceStorage {
    // Mapping para almacenar los balances por dirección
    mapping(address => uint256) public balances;

    // Función para establecer el balance de una dirección
    function setBalance(address _account, uint256 _amount) external {
        balances[_account] = _amount;
    }

    // Función para obtener el balance de una dirección
    function getBalance(address _account) external view returns (uint256) {
        return balances[_account];
    }

    // Función para incrementar el balance
    function incrementBalance(address _account, uint256 _amount) external {
        balances[_account] += _amount;
    }

    // Función para decrementar el balance
    function decrementBalance(address _account, uint256 _amount) external {
        require(balances[_account] >= _amount, "Balance insuficiente");
        balances[_account] -= _amount;
    }
}
