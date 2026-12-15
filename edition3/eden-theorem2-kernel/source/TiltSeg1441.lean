import TiltDB
import TiltImport
import Zone0720
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1441

private noncomputable def pk5764 : Packet EdenMoment.prices 5764 Bundle0720.v4 :=
  witness% EdenMoment.prices 5764 Zone720.valid4 Bundle0720.v4
private theorem check5764 : test 5764 Bundle0720.v4 (EdenMoment.prices 5764) pk5764.result = true := by decide +kernel
theorem ok5764 : Done EdenMoment.prices 5764 := ⟨Bundle0720.v4,pk5764,check5764⟩

private noncomputable def pk5765 : Packet EdenMoment.prices 5765 Bundle0720.v5 :=
  witness% EdenMoment.prices 5765 Zone720.valid5 Bundle0720.v5
private theorem check5765 : test 5765 Bundle0720.v5 (EdenMoment.prices 5765) pk5765.result = true := by decide +kernel
theorem ok5765 : Done EdenMoment.prices 5765 := ⟨Bundle0720.v5,pk5765,check5765⟩

private noncomputable def pk5766 : Packet EdenMoment.prices 5766 Bundle0720.v6 :=
  witness% EdenMoment.prices 5766 Zone720.valid6 Bundle0720.v6
private theorem check5766 : test 5766 Bundle0720.v6 (EdenMoment.prices 5766) pk5766.result = true := by decide +kernel
theorem ok5766 : Done EdenMoment.prices 5766 := ⟨Bundle0720.v6,pk5766,check5766⟩

private noncomputable def pk5767 : Packet EdenMoment.prices 5767 Bundle0720.v7 :=
  witness% EdenMoment.prices 5767 Zone720.valid7 Bundle0720.v7
private theorem check5767 : test 5767 Bundle0720.v7 (EdenMoment.prices 5767) pk5767.result = true := by decide +kernel
theorem ok5767 : Done EdenMoment.prices 5767 := ⟨Bundle0720.v7,pk5767,check5767⟩
theorem ready : Complete prices 5764 5768 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5764) (EdenMoment.single ok5765)) (EdenMoment.merge (EdenMoment.single ok5766) (EdenMoment.single ok5767)))
end TiltSeg1441
#print axioms TiltSeg1441.ready
