import TiltDB
import TiltImport
import Zone0745
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1491

private noncomputable def pk5964 : Packet EdenMoment.prices 5964 Bundle0745.v4 :=
  witness% EdenMoment.prices 5964 Zone745.valid4 Bundle0745.v4
private theorem check5964 : test 5964 Bundle0745.v4 (EdenMoment.prices 5964) pk5964.result = true := by decide +kernel
theorem ok5964 : Done EdenMoment.prices 5964 := ⟨Bundle0745.v4,pk5964,check5964⟩

private noncomputable def pk5965 : Packet EdenMoment.prices 5965 Bundle0745.v5 :=
  witness% EdenMoment.prices 5965 Zone745.valid5 Bundle0745.v5
private theorem check5965 : test 5965 Bundle0745.v5 (EdenMoment.prices 5965) pk5965.result = true := by decide +kernel
theorem ok5965 : Done EdenMoment.prices 5965 := ⟨Bundle0745.v5,pk5965,check5965⟩

private noncomputable def pk5966 : Packet EdenMoment.prices 5966 Bundle0745.v6 :=
  witness% EdenMoment.prices 5966 Zone745.valid6 Bundle0745.v6
private theorem check5966 : test 5966 Bundle0745.v6 (EdenMoment.prices 5966) pk5966.result = true := by decide +kernel
theorem ok5966 : Done EdenMoment.prices 5966 := ⟨Bundle0745.v6,pk5966,check5966⟩

private noncomputable def pk5967 : Packet EdenMoment.prices 5967 Bundle0745.v7 :=
  witness% EdenMoment.prices 5967 Zone745.valid7 Bundle0745.v7
private theorem check5967 : test 5967 Bundle0745.v7 (EdenMoment.prices 5967) pk5967.result = true := by decide +kernel
theorem ok5967 : Done EdenMoment.prices 5967 := ⟨Bundle0745.v7,pk5967,check5967⟩
theorem ready : Complete prices 5964 5968 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5964) (EdenMoment.single ok5965)) (EdenMoment.merge (EdenMoment.single ok5966) (EdenMoment.single ok5967)))
end TiltSeg1491
#print axioms TiltSeg1491.ready
