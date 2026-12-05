-- Grounded in elisa-bertino-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def elisa_bertino_aiUnitCostWei : Nat := 1
def elisa_bertino_aiMaxCap : Nat := 10000
def elisa_bertino_aiDecimals : Nat := 9
inductive ElisaBertinoAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
