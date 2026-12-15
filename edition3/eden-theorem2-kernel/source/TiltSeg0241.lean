import TiltDB
import TiltImport
import Zone0120
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0241

private noncomputable def pk964 : Packet EdenMoment.prices 964 Bundle0120.v4 :=
  witness% EdenMoment.prices 964 Zone120.valid4 Bundle0120.v4
private theorem check964 : test 964 Bundle0120.v4 (EdenMoment.prices 964) pk964.result = true := by decide +kernel
theorem ok964 : Done EdenMoment.prices 964 := ⟨Bundle0120.v4,pk964,check964⟩

private noncomputable def pk965 : Packet EdenMoment.prices 965 Bundle0120.v5 :=
  witness% EdenMoment.prices 965 Zone120.valid5 Bundle0120.v5
private theorem check965 : test 965 Bundle0120.v5 (EdenMoment.prices 965) pk965.result = true := by decide +kernel
theorem ok965 : Done EdenMoment.prices 965 := ⟨Bundle0120.v5,pk965,check965⟩

private noncomputable def pk966 : Packet EdenMoment.prices 966 Bundle0120.v6 :=
  witness% EdenMoment.prices 966 Zone120.valid6 Bundle0120.v6
private theorem check966 : test 966 Bundle0120.v6 (EdenMoment.prices 966) pk966.result = true := by decide +kernel
theorem ok966 : Done EdenMoment.prices 966 := ⟨Bundle0120.v6,pk966,check966⟩

private noncomputable def pk967 : Packet EdenMoment.prices 967 Bundle0120.v7 :=
  witness% EdenMoment.prices 967 Zone120.valid7 Bundle0120.v7
private theorem check967 : test 967 Bundle0120.v7 (EdenMoment.prices 967) pk967.result = true := by decide +kernel
theorem ok967 : Done EdenMoment.prices 967 := ⟨Bundle0120.v7,pk967,check967⟩
theorem ready : Complete prices 964 968 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok964) (EdenMoment.single ok965)) (EdenMoment.merge (EdenMoment.single ok966) (EdenMoment.single ok967)))
end TiltSeg0241
#print axioms TiltSeg0241.ready
