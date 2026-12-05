-- Grounded in michael-faraday-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def michael_faraday_aiUnitCostWei : Nat := 1
def michael_faraday_aiMaxCap : Nat := 10000
def michael_faraday_aiDecimals : Nat := 9
inductive MichaelFaradayAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
