import TiltDB
import TiltImport
import Zone0737
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1475

private noncomputable def pk5900 : Packet EdenMoment.prices 5900 Bundle0737.v4 :=
  witness% EdenMoment.prices 5900 Zone737.valid4 Bundle0737.v4
private theorem check5900 : test 5900 Bundle0737.v4 (EdenMoment.prices 5900) pk5900.result = true := by decide +kernel
theorem ok5900 : Done EdenMoment.prices 5900 := ⟨Bundle0737.v4,pk5900,check5900⟩

private noncomputable def pk5901 : Packet EdenMoment.prices 5901 Bundle0737.v5 :=
  witness% EdenMoment.prices 5901 Zone737.valid5 Bundle0737.v5
private theorem check5901 : test 5901 Bundle0737.v5 (EdenMoment.prices 5901) pk5901.result = true := by decide +kernel
theorem ok5901 : Done EdenMoment.prices 5901 := ⟨Bundle0737.v5,pk5901,check5901⟩

private noncomputable def pk5902 : Packet EdenMoment.prices 5902 Bundle0737.v6 :=
  witness% EdenMoment.prices 5902 Zone737.valid6 Bundle0737.v6
private theorem check5902 : test 5902 Bundle0737.v6 (EdenMoment.prices 5902) pk5902.result = true := by decide +kernel
theorem ok5902 : Done EdenMoment.prices 5902 := ⟨Bundle0737.v6,pk5902,check5902⟩

private noncomputable def pk5903 : Packet EdenMoment.prices 5903 Bundle0737.v7 :=
  witness% EdenMoment.prices 5903 Zone737.valid7 Bundle0737.v7
private theorem check5903 : test 5903 Bundle0737.v7 (EdenMoment.prices 5903) pk5903.result = true := by decide +kernel
theorem ok5903 : Done EdenMoment.prices 5903 := ⟨Bundle0737.v7,pk5903,check5903⟩
theorem ready : Complete prices 5900 5904 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5900) (EdenMoment.single ok5901)) (EdenMoment.merge (EdenMoment.single ok5902) (EdenMoment.single ok5903)))
end TiltSeg1475
#print axioms TiltSeg1475.ready
