-- Grounded in nikola-tesla-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def nikola_tesla_aiUnitCostWei : Nat := 1
def nikola_tesla_aiMaxCap : Nat := 10000
def nikola_tesla_aiDecimals : Nat := 9
inductive NikolaTeslaAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
