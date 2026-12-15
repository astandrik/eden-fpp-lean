import TiltDB
import TiltImport
import Zone0345
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0691

private noncomputable def pk2764 : Packet EdenMoment.prices 2764 Bundle0345.v4 :=
  witness% EdenMoment.prices 2764 Zone345.valid4 Bundle0345.v4
private theorem check2764 : test 2764 Bundle0345.v4 (EdenMoment.prices 2764) pk2764.result = true := by decide +kernel
theorem ok2764 : Done EdenMoment.prices 2764 := ⟨Bundle0345.v4,pk2764,check2764⟩

private noncomputable def pk2765 : Packet EdenMoment.prices 2765 Bundle0345.v5 :=
  witness% EdenMoment.prices 2765 Zone345.valid5 Bundle0345.v5
private theorem check2765 : test 2765 Bundle0345.v5 (EdenMoment.prices 2765) pk2765.result = true := by decide +kernel
theorem ok2765 : Done EdenMoment.prices 2765 := ⟨Bundle0345.v5,pk2765,check2765⟩

private noncomputable def pk2766 : Packet EdenMoment.prices 2766 Bundle0345.v6 :=
  witness% EdenMoment.prices 2766 Zone345.valid6 Bundle0345.v6
private theorem check2766 : test 2766 Bundle0345.v6 (EdenMoment.prices 2766) pk2766.result = true := by decide +kernel
theorem ok2766 : Done EdenMoment.prices 2766 := ⟨Bundle0345.v6,pk2766,check2766⟩

private noncomputable def pk2767 : Packet EdenMoment.prices 2767 Bundle0345.v7 :=
  witness% EdenMoment.prices 2767 Zone345.valid7 Bundle0345.v7
private theorem check2767 : test 2767 Bundle0345.v7 (EdenMoment.prices 2767) pk2767.result = true := by decide +kernel
theorem ok2767 : Done EdenMoment.prices 2767 := ⟨Bundle0345.v7,pk2767,check2767⟩
theorem ready : Complete prices 2764 2768 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2764) (EdenMoment.single ok2765)) (EdenMoment.merge (EdenMoment.single ok2766) (EdenMoment.single ok2767)))
end TiltSeg0691
#print axioms TiltSeg0691.ready
