
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {FundMe} from "../src/fundme_contract.sol";

contract FundMeTest is Test {

    FundMe fundMe;

    address owner = address(0xBEEF);
    address alice = address(0xAAAA);
    address bob = address(0xBBBB);

    function setUp() public {
        vm.prank(owner);
        fundMe = new FundMe();
    }

    // Test owner
    function testOwnerIsCorrect() public view {
        assertEq(fundMe.owner(), owner);
    }

    // Test ETH contribution
    function testContribution() public {
        vm.deal(alice, 10 ether);

        vm.prank(alice);
        fundMe.contribute{value: 1 ether}();

        assertEq(fundMe.contributions(alice), 1 ether);
        assertEq(fundMe.totalContributed(), 1 ether);
        assertEq(address(fundMe).balance, 1 ether);
    }

    // Test multiple contributors
    function testMultipleContributors() public {
        vm.deal(alice, 10 ether);
        vm.deal(bob, 10 ether);

        vm.prank(alice);
        fundMe.contribute{value: 1 ether}();

        vm.prank(bob);
        fundMe.contribute{value: 2 ether}();

        assertEq(fundMe.contributions(alice), 1 ether);
        assertEq(fundMe.contributions(bob), 2 ether);
        assertEq(fundMe.totalContributed(), 3 ether);
    }

    // Test zero contribution rejection
    function testRevertOnZeroContribution() public {
        vm.prank(alice);

        vm.expectRevert("Send some ETH");
        fundMe.contribute();
    }

    // Test direct ETH transfer
    function testDirectTransfer() public {
        vm.deal(alice, 10 ether);

        vm.prank(alice);
        (bool success, ) = address(fundMe).call{
            value: 1 ether
        }("");

        assertTrue(success);
        assertEq(fundMe.contributions(alice), 1 ether);
    }

    // Test owner withdrawal
    function testOwnerCanWithdraw() public {
        vm.deal(alice, 10 ether);

        vm.prank(alice);
        fundMe.contribute{value: 2 ether}();

        uint256 ownerBalanceBefore = owner.balance;

        vm.prank(owner);
        fundMe.withdraw();

        assertEq(address(fundMe).balance, 0);
        assertEq(owner.balance, ownerBalanceBefore + 2 ether);
    }

    // Test non-owner cannot withdraw
    function testNonOwnerCannotWithdraw() public {
        vm.deal(alice, 10 ether);

        vm.prank(alice);
        fundMe.contribute{value: 1 ether}();

        vm.prank(bob);
        vm.expectRevert("Only owner can withdraw");

        fundMe.withdraw();
    }

    // Test empty withdrawal
    function testRevertWhenNoFunds() public {
        vm.prank(owner);
        vm.expectRevert("No funds available");

        fundMe.withdraw();
    }
}
