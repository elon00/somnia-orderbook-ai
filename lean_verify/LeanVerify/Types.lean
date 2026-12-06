-- Grounded in somnia-orderbook-ai (contracts/SOMCLOBProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def somnia_orderbook_aiUnitCostWei : Nat := 100000
def somnia_orderbook_aiMaxCap : Nat := 10000
def somnia_orderbook_aiDecimals : Nat := 9
inductive SomniaOrderbookAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
