// SPDX-License-Identifier: MIT

pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {BasicNft} from "../src/BasicNft.sol";
import {DeployBasicNft} from "../script/DeployBasicNft.s.sol";

contract BasicNftTest is Test {
    BasicNft public basicNft;
    DeployBasicNft public deployer;
    address public USER = makeAddr("user");
    string public constant PUG_URI =
        "ipfs://bafybeig37ioir76s7mg5oobetncojcm3c3hxasyd4rvid4jqhy4gkaheg4/?filename=0-PUG.json";

    function setUp() public {
        deployer = new DeployBasicNft();
        basicNft = deployer.run();
    }

    function testNameIsCorrect() public view {
        string memory expectedName = "Dogie";
        string memory actualName = basicNft.name();
        assert(
            keccak256(abi.encodePacked(expectedName)) ==
                keccak256(abi.encodePacked(actualName))
        );
    }

    function testSymbolIsCorrect() public view {
        string memory expectedSymbol = "DOG";
        string memory actualSymbol = basicNft.symbol();
        assert(
            keccak256(abi.encodePacked(expectedSymbol)) ==
                keccak256(abi.encodePacked(actualSymbol))
        );
    }

    function testCanMintAndHaveBalance() public {
        vm.prank(USER);
        basicNft.mintNft(PUG_URI);

        assert(basicNft.balanceOf(USER) == 1);
        assert(
            keccak256(abi.encodePacked(PUG_URI)) ==
                keccak256(abi.encodePacked(basicNft.tokenURI(0)))
        );
    }

    function testTokenURIIsCorrect() public {
        vm.prank(USER);
        basicNft.mintNft(PUG_URI);

        string memory actualUri = basicNft.tokenURI(0);
        assert(
            keccak256(abi.encodePacked(PUG_URI)) ==
                keccak256(abi.encodePacked(actualUri))
        );
    }

    function testMintingIncrementsTokenCounter() public {
        vm.startPrank(USER);
        basicNft.mintNft(PUG_URI);
        basicNft.mintNft(PUG_URI);
        basicNft.mintNft(PUG_URI);
        vm.stopPrank();

        assert(basicNft.balanceOf(USER) == 3);
        assert(basicNft.ownerOf(0) == USER);
        assert(basicNft.ownerOf(1) == USER);
        assert(basicNft.ownerOf(2) == USER);
    }

    function testOwnerOfMintedToken() public {
        vm.prank(USER);
        basicNft.mintNft(PUG_URI);

        address owner = basicNft.ownerOf(0);
        assertEq(owner, USER);
    }

    function testMultipleUsersCanMint() public {
        address user1 = makeAddr("user1");
        address user2 = makeAddr("user2");

        vm.prank(user1);
        basicNft.mintNft(PUG_URI);

        vm.prank(user2);
        basicNft.mintNft(PUG_URI);

        assertEq(basicNft.balanceOf(user1), 1);
        assertEq(basicNft.balanceOf(user2), 1);
        assertEq(basicNft.ownerOf(0), user1);
        assertEq(basicNft.ownerOf(1), user2);
    }

    function testTokenURIsCanBeDifferent() public {
        string memory uri1 = "ipfs://uri1";
        string memory uri2 = "ipfs://uri2";

        vm.startPrank(USER);
        basicNft.mintNft(uri1);
        basicNft.mintNft(uri2);
        vm.stopPrank();

        assertEq(basicNft.tokenURI(0), uri1);
        assertEq(basicNft.tokenURI(1), uri2);
    }
}
