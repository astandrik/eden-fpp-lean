import TiltDB
import TiltImport
import Zone0218
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0436

private noncomputable def pk1744 : Packet EdenMoment.prices 1744 Bundle0218.v0 :=
  witness% EdenMoment.prices 1744 Zone218.valid0 Bundle0218.v0
private theorem check1744 : test 1744 Bundle0218.v0 (EdenMoment.prices 1744) pk1744.result = true := by decide +kernel
theorem ok1744 : Done EdenMoment.prices 1744 := ⟨Bundle0218.v0,pk1744,check1744⟩

private noncomputable def pk1745 : Packet EdenMoment.prices 1745 Bundle0218.v1 :=
  witness% EdenMoment.prices 1745 Zone218.valid1 Bundle0218.v1
private theorem check1745 : test 1745 Bundle0218.v1 (EdenMoment.prices 1745) pk1745.result = true := by decide +kernel
theorem ok1745 : Done EdenMoment.prices 1745 := ⟨Bundle0218.v1,pk1745,check1745⟩

private noncomputable def pk1746 : Packet EdenMoment.prices 1746 Bundle0218.v2 :=
  witness% EdenMoment.prices 1746 Zone218.valid2 Bundle0218.v2
private theorem check1746 : test 1746 Bundle0218.v2 (EdenMoment.prices 1746) pk1746.result = true := by decide +kernel
theorem ok1746 : Done EdenMoment.prices 1746 := ⟨Bundle0218.v2,pk1746,check1746⟩

private noncomputable def pk1747 : Packet EdenMoment.prices 1747 Bundle0218.v3 :=
  witness% EdenMoment.prices 1747 Zone218.valid3 Bundle0218.v3
private theorem check1747 : test 1747 Bundle0218.v3 (EdenMoment.prices 1747) pk1747.result = true := by decide +kernel
theorem ok1747 : Done EdenMoment.prices 1747 := ⟨Bundle0218.v3,pk1747,check1747⟩
theorem ready : Complete prices 1744 1748 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1744) (EdenMoment.single ok1745)) (EdenMoment.merge (EdenMoment.single ok1746) (EdenMoment.single ok1747)))
end TiltSeg0436
#print axioms TiltSeg0436.ready
