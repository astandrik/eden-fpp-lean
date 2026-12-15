import TiltDB
import TiltImport
import Zone0374
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0749

private noncomputable def pk2996 : Packet EdenMoment.prices 2996 Bundle0374.v4 :=
  witness% EdenMoment.prices 2996 Zone374.valid4 Bundle0374.v4
private theorem check2996 : test 2996 Bundle0374.v4 (EdenMoment.prices 2996) pk2996.result = true := by decide +kernel
theorem ok2996 : Done EdenMoment.prices 2996 := ⟨Bundle0374.v4,pk2996,check2996⟩

private noncomputable def pk2997 : Packet EdenMoment.prices 2997 Bundle0374.v5 :=
  witness% EdenMoment.prices 2997 Zone374.valid5 Bundle0374.v5
private theorem check2997 : test 2997 Bundle0374.v5 (EdenMoment.prices 2997) pk2997.result = true := by decide +kernel
theorem ok2997 : Done EdenMoment.prices 2997 := ⟨Bundle0374.v5,pk2997,check2997⟩

private noncomputable def pk2998 : Packet EdenMoment.prices 2998 Bundle0374.v6 :=
  witness% EdenMoment.prices 2998 Zone374.valid6 Bundle0374.v6
private theorem check2998 : test 2998 Bundle0374.v6 (EdenMoment.prices 2998) pk2998.result = true := by decide +kernel
theorem ok2998 : Done EdenMoment.prices 2998 := ⟨Bundle0374.v6,pk2998,check2998⟩

private noncomputable def pk2999 : Packet EdenMoment.prices 2999 Bundle0374.v7 :=
  witness% EdenMoment.prices 2999 Zone374.valid7 Bundle0374.v7
private theorem check2999 : test 2999 Bundle0374.v7 (EdenMoment.prices 2999) pk2999.result = true := by decide +kernel
theorem ok2999 : Done EdenMoment.prices 2999 := ⟨Bundle0374.v7,pk2999,check2999⟩
theorem ready : Complete prices 2996 3000 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2996) (EdenMoment.single ok2997)) (EdenMoment.merge (EdenMoment.single ok2998) (EdenMoment.single ok2999)))
end TiltSeg0749
#print axioms TiltSeg0749.ready
