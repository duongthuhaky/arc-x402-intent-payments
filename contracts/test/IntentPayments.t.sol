// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import "../src/IntentPayments.sol";

contract IntentPaymentsTest {
    IntentPayments app;
    constructor() { app = new IntentPayments(); }
    function testRegisterIntent() public {
        bytes32 id = keccak256("intent-1");
        app.registerIntent(id, 1000000, "pay merchant with USDC");
        require(app.budgets(id) == 1000000, "budget mismatch");
    }
}
