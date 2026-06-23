// SPDX-License-Identifier: MIT
pragma solidity ^0.8.34;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract TokenVesting is Ownable {
    IERC20 public token;
    uint256 public totalAllocated;
    uint256 public startTime;
    uint256 public duration;
    bool public released;

    event TokensReleased(uint256 amount);

    constructor(
        address _token,
        uint256 _startTime,
        uint256 _duration
    ) Ownable(msg.sender) {
        token = IERC20(_token);
        startTime = _startTime;
        duration = _duration;
    }

    function allocate(uint256 _amount) external onlyOwner {
        require(!released, "Tokens already released");
        totalAllocated = _amount;
        token.transferFrom(msg.sender, address(this), _amount);
    }

    function release() external {
        require(block.timestamp >= startTime + duration, "Vesting period not ended");
        require(!released, "Tokens already released");
        released = true;
        token.transfer(msg.sender, totalAllocated);
        emit TokensReleased(totalAllocated);
    }

    function getVestedAmount() external view returns (uint256) {
        if (released || block.timestamp >= startTime + duration) {
            return totalAllocated;
        }
        uint256 elapsed = block.timestamp - startTime;
        return (totalAllocated * elapsed) / duration;
    }
}