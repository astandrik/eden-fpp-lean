import Q7LagEndpoints
import Q7LagTable

noncomputable section
namespace EdenQuad.Propagate
open Paid Cash Gain Cert
set_option autoImplicit false
set_option maxHeartbeats 38000000
set_option maxRecDepth 70000

theorem law : Wallet.LagLaw G charge corr rho weight
    (fun t ↦ residual (table t)) near :=
  law_of table rfl rfl stages

theorem paid : Wallet.Lag G charge corr := Wallet.lag_bound growth law

end EdenQuad.Propagate
#check EdenQuad.Propagate.paid
#print axioms EdenQuad.Propagate.law
#print axioms EdenQuad.Propagate.paid
