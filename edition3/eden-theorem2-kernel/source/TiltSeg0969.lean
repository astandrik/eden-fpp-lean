import TiltDB
import TiltImport
import Zone0484
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0969

private noncomputable def pk3876 : Packet EdenMoment.prices 3876 Bundle0484.v4 :=
  witness% EdenMoment.prices 3876 Zone484.valid4 Bundle0484.v4
private theorem check3876 : test 3876 Bundle0484.v4 (EdenMoment.prices 3876) pk3876.result = true := by decide +kernel
theorem ok3876 : Done EdenMoment.prices 3876 := ⟨Bundle0484.v4,pk3876,check3876⟩

private noncomputable def pk3877 : Packet EdenMoment.prices 3877 Bundle0484.v5 :=
  witness% EdenMoment.prices 3877 Zone484.valid5 Bundle0484.v5
private theorem check3877 : test 3877 Bundle0484.v5 (EdenMoment.prices 3877) pk3877.result = true := by decide +kernel
theorem ok3877 : Done EdenMoment.prices 3877 := ⟨Bundle0484.v5,pk3877,check3877⟩

private noncomputable def pk3878 : Packet EdenMoment.prices 3878 Bundle0484.v6 :=
  witness% EdenMoment.prices 3878 Zone484.valid6 Bundle0484.v6
private theorem check3878 : test 3878 Bundle0484.v6 (EdenMoment.prices 3878) pk3878.result = true := by decide +kernel
theorem ok3878 : Done EdenMoment.prices 3878 := ⟨Bundle0484.v6,pk3878,check3878⟩

private noncomputable def pk3879 : Packet EdenMoment.prices 3879 Bundle0484.v7 :=
  witness% EdenMoment.prices 3879 Zone484.valid7 Bundle0484.v7
private theorem check3879 : test 3879 Bundle0484.v7 (EdenMoment.prices 3879) pk3879.result = true := by decide +kernel
theorem ok3879 : Done EdenMoment.prices 3879 := ⟨Bundle0484.v7,pk3879,check3879⟩
theorem ready : Complete prices 3876 3880 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3876) (EdenMoment.single ok3877)) (EdenMoment.merge (EdenMoment.single ok3878) (EdenMoment.single ok3879)))
end TiltSeg0969
#print axioms TiltSeg0969.ready
