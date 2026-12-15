import TiltDB
import TiltImport
import Zone0220
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0441

private noncomputable def pk1764 : Packet EdenMoment.prices 1764 Bundle0220.v4 :=
  witness% EdenMoment.prices 1764 Zone220.valid4 Bundle0220.v4
private theorem check1764 : test 1764 Bundle0220.v4 (EdenMoment.prices 1764) pk1764.result = true := by decide +kernel
theorem ok1764 : Done EdenMoment.prices 1764 := ⟨Bundle0220.v4,pk1764,check1764⟩

private noncomputable def pk1765 : Packet EdenMoment.prices 1765 Bundle0220.v5 :=
  witness% EdenMoment.prices 1765 Zone220.valid5 Bundle0220.v5
private theorem check1765 : test 1765 Bundle0220.v5 (EdenMoment.prices 1765) pk1765.result = true := by decide +kernel
theorem ok1765 : Done EdenMoment.prices 1765 := ⟨Bundle0220.v5,pk1765,check1765⟩

private noncomputable def pk1766 : Packet EdenMoment.prices 1766 Bundle0220.v6 :=
  witness% EdenMoment.prices 1766 Zone220.valid6 Bundle0220.v6
private theorem check1766 : test 1766 Bundle0220.v6 (EdenMoment.prices 1766) pk1766.result = true := by decide +kernel
theorem ok1766 : Done EdenMoment.prices 1766 := ⟨Bundle0220.v6,pk1766,check1766⟩

private noncomputable def pk1767 : Packet EdenMoment.prices 1767 Bundle0220.v7 :=
  witness% EdenMoment.prices 1767 Zone220.valid7 Bundle0220.v7
private theorem check1767 : test 1767 Bundle0220.v7 (EdenMoment.prices 1767) pk1767.result = true := by decide +kernel
theorem ok1767 : Done EdenMoment.prices 1767 := ⟨Bundle0220.v7,pk1767,check1767⟩
theorem ready : Complete prices 1764 1768 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1764) (EdenMoment.single ok1765)) (EdenMoment.merge (EdenMoment.single ok1766) (EdenMoment.single ok1767)))
end TiltSeg0441
#print axioms TiltSeg0441.ready
