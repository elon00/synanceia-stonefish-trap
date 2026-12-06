import LeanVerify.State
namespace LeanVerify
def synanceia_stonefish_trapMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * synanceia_stonefish_trapUnitCostWei then none
  else if st.totalSupply + amount > synanceia_stonefish_trapMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def synanceia_stonefish_trapAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
