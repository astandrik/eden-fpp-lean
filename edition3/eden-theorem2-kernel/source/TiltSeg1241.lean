import TiltDB
import TiltImport
import Zone0620
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1241

private noncomputable def pk4964 : Packet EdenMoment.prices 4964 Bundle0620.v4 :=
  witness% EdenMoment.prices 4964 Zone620.valid4 Bundle0620.v4
private theorem check4964 : test 4964 Bundle0620.v4 (EdenMoment.prices 4964) pk4964.result = true := by decide +kernel
theorem ok4964 : Done EdenMoment.prices 4964 := ⟨Bundle0620.v4,pk4964,check4964⟩

private noncomputable def pk4965 : Packet EdenMoment.prices 4965 Bundle0620.v5 :=
  witness% EdenMoment.prices 4965 Zone620.valid5 Bundle0620.v5
private theorem check4965 : test 4965 Bundle0620.v5 (EdenMoment.prices 4965) pk4965.result = true := by decide +kernel
theorem ok4965 : Done EdenMoment.prices 4965 := ⟨Bundle0620.v5,pk4965,check4965⟩

private noncomputable def pk4966 : Packet EdenMoment.prices 4966 Bundle0620.v6 :=
  witness% EdenMoment.prices 4966 Zone620.valid6 Bundle0620.v6
private theorem check4966 : test 4966 Bundle0620.v6 (EdenMoment.prices 4966) pk4966.result = true := by decide +kernel
theorem ok4966 : Done EdenMoment.prices 4966 := ⟨Bundle0620.v6,pk4966,check4966⟩

private noncomputable def pk4967 : Packet EdenMoment.prices 4967 Bundle0620.v7 :=
  witness% EdenMoment.prices 4967 Zone620.valid7 Bundle0620.v7
private theorem check4967 : test 4967 Bundle0620.v7 (EdenMoment.prices 4967) pk4967.result = true := by decide +kernel
theorem ok4967 : Done EdenMoment.prices 4967 := ⟨Bundle0620.v7,pk4967,check4967⟩
theorem ready : Complete prices 4964 4968 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4964) (EdenMoment.single ok4965)) (EdenMoment.merge (EdenMoment.single ok4966) (EdenMoment.single ok4967)))
end TiltSeg1241
#print axioms TiltSeg1241.ready
