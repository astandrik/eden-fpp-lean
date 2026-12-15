import TiltDB
import TiltImport
import Zone0228
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0457

private noncomputable def pk1828 : Packet EdenMoment.prices 1828 Bundle0228.v4 :=
  witness% EdenMoment.prices 1828 Zone228.valid4 Bundle0228.v4
private theorem check1828 : test 1828 Bundle0228.v4 (EdenMoment.prices 1828) pk1828.result = true := by decide +kernel
theorem ok1828 : Done EdenMoment.prices 1828 := ⟨Bundle0228.v4,pk1828,check1828⟩

private noncomputable def pk1829 : Packet EdenMoment.prices 1829 Bundle0228.v5 :=
  witness% EdenMoment.prices 1829 Zone228.valid5 Bundle0228.v5
private theorem check1829 : test 1829 Bundle0228.v5 (EdenMoment.prices 1829) pk1829.result = true := by decide +kernel
theorem ok1829 : Done EdenMoment.prices 1829 := ⟨Bundle0228.v5,pk1829,check1829⟩

private noncomputable def pk1830 : Packet EdenMoment.prices 1830 Bundle0228.v6 :=
  witness% EdenMoment.prices 1830 Zone228.valid6 Bundle0228.v6
private theorem check1830 : test 1830 Bundle0228.v6 (EdenMoment.prices 1830) pk1830.result = true := by decide +kernel
theorem ok1830 : Done EdenMoment.prices 1830 := ⟨Bundle0228.v6,pk1830,check1830⟩

private noncomputable def pk1831 : Packet EdenMoment.prices 1831 Bundle0228.v7 :=
  witness% EdenMoment.prices 1831 Zone228.valid7 Bundle0228.v7
private theorem check1831 : test 1831 Bundle0228.v7 (EdenMoment.prices 1831) pk1831.result = true := by decide +kernel
theorem ok1831 : Done EdenMoment.prices 1831 := ⟨Bundle0228.v7,pk1831,check1831⟩
theorem ready : Complete prices 1828 1832 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1828) (EdenMoment.single ok1829)) (EdenMoment.merge (EdenMoment.single ok1830) (EdenMoment.single ok1831)))
end TiltSeg0457
#print axioms TiltSeg0457.ready
