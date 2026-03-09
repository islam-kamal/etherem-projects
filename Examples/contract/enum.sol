// SPDX-License-Identifier: GPL-3.0

pragma solidity ^0.8.0;

import "hardhat/console.sol";

contract example {
    // //arrays
    uint256[] public arr = [1, 2, 3];

    //operations off array
    function getElement() public view returns (uint256) {
        return arr[0];
    }

    function getLength() public view returns (uint256) {
        return arr.length;
    }

    function changeItemValue(uint256 index, uint256 x) public {
        arr[index] = x;
    }

    function pushItem(uint256 x) public {
        arr.push(x);
    }

    function popItem() public {
        arr.pop();
    }
    function remove(uint256 index) public {
        delete arr[index];
    }

    function print() public view {
        for (uint i = 0; i < arr.length; i++) {
            console.log(arr[i]);
        }
    }

    //mapping
    mapping(address => uint256) balances;
    address[] public users;

    function set(address _ad, uint256 _value) public {
        if (balances[msg.sender] == 0) {
            users.push(msg.sender);
        }

        balances[msg.sender] = _value;
    }

    function get(address _addr) public view returns (uint256) {
        return balances[_addr];
    }

    function remove(address _addr) public {
        delete balances[_addr];
    }

    mapping(address => mapping(address => uint256)) nested;

    function setNested(address _addr, address user) public {
        nested[_addr][user] = balances[user];
    }

    function printMapping(address _addr) public {
        console.log(balances[_addr]);
    }

    function getAllBalances()
        public
        view
        returns (address[] memory, uint[] memory){
        uint[] memory values = new uint[](users.length);

        for (uint i = 0; i < users.length; i++) {
            values[i] = balances[users[i]];
        }

        return (users, values);
    }

    

   
}
