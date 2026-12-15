import TiltDB
import TiltImport
import Zone0230
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0461

private noncomputable def pk1844 : Packet EdenMoment.prices 1844 Bundle0230.v4 :=
  witness% EdenMoment.prices 1844 Zone230.valid4 Bundle0230.v4
private theorem check1844 : test 1844 Bundle0230.v4 (EdenMoment.prices 1844) pk1844.result = true := by decide +kernel
theorem ok1844 : Done EdenMoment.prices 1844 := ⟨Bundle0230.v4,pk1844,check1844⟩

private noncomputable def pk1845 : Packet EdenMoment.prices 1845 Bundle0230.v5 :=
  witness% EdenMoment.prices 1845 Zone230.valid5 Bundle0230.v5
private theorem check1845 : test 1845 Bundle0230.v5 (EdenMoment.prices 1845) pk1845.result = true := by decide +kernel
theorem ok1845 : Done EdenMoment.prices 1845 := ⟨Bundle0230.v5,pk1845,check1845⟩

private noncomputable def pk1846 : Packet EdenMoment.prices 1846 Bundle0230.v6 :=
  witness% EdenMoment.prices 1846 Zone230.valid6 Bundle0230.v6
private theorem check1846 : test 1846 Bundle0230.v6 (EdenMoment.prices 1846) pk1846.result = true := by decide +kernel
theorem ok1846 : Done EdenMoment.prices 1846 := ⟨Bundle0230.v6,pk1846,check1846⟩

private noncomputable def pk1847 : Packet EdenMoment.prices 1847 Bundle0230.v7 :=
  witness% EdenMoment.prices 1847 Zone230.valid7 Bundle0230.v7
private theorem check1847 : test 1847 Bundle0230.v7 (EdenMoment.prices 1847) pk1847.result = true := by decide +kernel
theorem ok1847 : Done EdenMoment.prices 1847 := ⟨Bundle0230.v7,pk1847,check1847⟩
theorem ready : Complete prices 1844 1848 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1844) (EdenMoment.single ok1845)) (EdenMoment.merge (EdenMoment.single ok1846) (EdenMoment.single ok1847)))
end TiltSeg0461
#print axioms TiltSeg0461.ready
