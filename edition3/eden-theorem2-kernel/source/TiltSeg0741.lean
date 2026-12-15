import TiltDB
import TiltImport
import Zone0370
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0741

private noncomputable def pk2964 : Packet EdenMoment.prices 2964 Bundle0370.v4 :=
  witness% EdenMoment.prices 2964 Zone370.valid4 Bundle0370.v4
private theorem check2964 : test 2964 Bundle0370.v4 (EdenMoment.prices 2964) pk2964.result = true := by decide +kernel
theorem ok2964 : Done EdenMoment.prices 2964 := ⟨Bundle0370.v4,pk2964,check2964⟩

private noncomputable def pk2965 : Packet EdenMoment.prices 2965 Bundle0370.v5 :=
  witness% EdenMoment.prices 2965 Zone370.valid5 Bundle0370.v5
private theorem check2965 : test 2965 Bundle0370.v5 (EdenMoment.prices 2965) pk2965.result = true := by decide +kernel
theorem ok2965 : Done EdenMoment.prices 2965 := ⟨Bundle0370.v5,pk2965,check2965⟩

private noncomputable def pk2966 : Packet EdenMoment.prices 2966 Bundle0370.v6 :=
  witness% EdenMoment.prices 2966 Zone370.valid6 Bundle0370.v6
private theorem check2966 : test 2966 Bundle0370.v6 (EdenMoment.prices 2966) pk2966.result = true := by decide +kernel
theorem ok2966 : Done EdenMoment.prices 2966 := ⟨Bundle0370.v6,pk2966,check2966⟩

private noncomputable def pk2967 : Packet EdenMoment.prices 2967 Bundle0370.v7 :=
  witness% EdenMoment.prices 2967 Zone370.valid7 Bundle0370.v7
private theorem check2967 : test 2967 Bundle0370.v7 (EdenMoment.prices 2967) pk2967.result = true := by decide +kernel
theorem ok2967 : Done EdenMoment.prices 2967 := ⟨Bundle0370.v7,pk2967,check2967⟩
theorem ready : Complete prices 2964 2968 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2964) (EdenMoment.single ok2965)) (EdenMoment.merge (EdenMoment.single ok2966) (EdenMoment.single ok2967)))
end TiltSeg0741
#print axioms TiltSeg0741.ready
