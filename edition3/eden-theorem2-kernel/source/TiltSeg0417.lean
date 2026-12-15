import TiltDB
import TiltImport
import Zone0208
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0417

private noncomputable def pk1668 : Packet EdenMoment.prices 1668 Bundle0208.v4 :=
  witness% EdenMoment.prices 1668 Zone208.valid4 Bundle0208.v4
private theorem check1668 : test 1668 Bundle0208.v4 (EdenMoment.prices 1668) pk1668.result = true := by decide +kernel
theorem ok1668 : Done EdenMoment.prices 1668 := ⟨Bundle0208.v4,pk1668,check1668⟩

private noncomputable def pk1669 : Packet EdenMoment.prices 1669 Bundle0208.v5 :=
  witness% EdenMoment.prices 1669 Zone208.valid5 Bundle0208.v5
private theorem check1669 : test 1669 Bundle0208.v5 (EdenMoment.prices 1669) pk1669.result = true := by decide +kernel
theorem ok1669 : Done EdenMoment.prices 1669 := ⟨Bundle0208.v5,pk1669,check1669⟩

private noncomputable def pk1670 : Packet EdenMoment.prices 1670 Bundle0208.v6 :=
  witness% EdenMoment.prices 1670 Zone208.valid6 Bundle0208.v6
private theorem check1670 : test 1670 Bundle0208.v6 (EdenMoment.prices 1670) pk1670.result = true := by decide +kernel
theorem ok1670 : Done EdenMoment.prices 1670 := ⟨Bundle0208.v6,pk1670,check1670⟩

private noncomputable def pk1671 : Packet EdenMoment.prices 1671 Bundle0208.v7 :=
  witness% EdenMoment.prices 1671 Zone208.valid7 Bundle0208.v7
private theorem check1671 : test 1671 Bundle0208.v7 (EdenMoment.prices 1671) pk1671.result = true := by decide +kernel
theorem ok1671 : Done EdenMoment.prices 1671 := ⟨Bundle0208.v7,pk1671,check1671⟩
theorem ready : Complete prices 1668 1672 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1668) (EdenMoment.single ok1669)) (EdenMoment.merge (EdenMoment.single ok1670) (EdenMoment.single ok1671)))
end TiltSeg0417
#print axioms TiltSeg0417.ready
