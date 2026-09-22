// Example of the file the deploy script generates as frontend/config.js.
// You normally never edit this by hand — `forge script script/Deploy.s.sol`
// writes frontend/config.js for you. Omit it entirely to run in preview mode.
window.LEVIATHAN_CONFIG = {
  chainId: 31337,
  rpcUrl: "http://127.0.0.1:8545", // RPC the page reads; "" falls back to localhost
  worldComputer: "0x0000000000000000000000000000000000000000",
  citizenCount: 100,
};
