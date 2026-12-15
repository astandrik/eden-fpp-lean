import TiltDB
import TiltImport
import Zone0485
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0971

private noncomputable def pk3884 : Packet EdenMoment.prices 3884 Bundle0485.v4 :=
  witness% EdenMoment.prices 3884 Zone485.valid4 Bundle0485.v4
private theorem check3884 : test 3884 Bundle0485.v4 (EdenMoment.prices 3884) pk3884.result = true := by decide +kernel
theorem ok3884 : Done EdenMoment.prices 3884 := ⟨Bundle0485.v4,pk3884,check3884⟩

private noncomputable def pk3885 : Packet EdenMoment.prices 3885 Bundle0485.v5 :=
  witness% EdenMoment.prices 3885 Zone485.valid5 Bundle0485.v5
private theorem check3885 : test 3885 Bundle0485.v5 (EdenMoment.prices 3885) pk3885.result = true := by decide +kernel
theorem ok3885 : Done EdenMoment.prices 3885 := ⟨Bundle0485.v5,pk3885,check3885⟩

private noncomputable def pk3886 : Packet EdenMoment.prices 3886 Bundle0485.v6 :=
  witness% EdenMoment.prices 3886 Zone485.valid6 Bundle0485.v6
private theorem check3886 : test 3886 Bundle0485.v6 (EdenMoment.prices 3886) pk3886.result = true := by decide +kernel
theorem ok3886 : Done EdenMoment.prices 3886 := ⟨Bundle0485.v6,pk3886,check3886⟩

private noncomputable def pk3887 : Packet EdenMoment.prices 3887 Bundle0485.v7 :=
  witness% EdenMoment.prices 3887 Zone485.valid7 Bundle0485.v7
private theorem check3887 : test 3887 Bundle0485.v7 (EdenMoment.prices 3887) pk3887.result = true := by decide +kernel
theorem ok3887 : Done EdenMoment.prices 3887 := ⟨Bundle0485.v7,pk3887,check3887⟩
theorem ready : Complete prices 3884 3888 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3884) (EdenMoment.single ok3885)) (EdenMoment.merge (EdenMoment.single ok3886) (EdenMoment.single ok3887)))
end TiltSeg0971
#print axioms TiltSeg0971.ready
