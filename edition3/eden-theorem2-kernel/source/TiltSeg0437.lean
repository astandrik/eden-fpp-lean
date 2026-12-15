import TiltDB
import TiltImport
import Zone0218
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0437

private noncomputable def pk1748 : Packet EdenMoment.prices 1748 Bundle0218.v4 :=
  witness% EdenMoment.prices 1748 Zone218.valid4 Bundle0218.v4
private theorem check1748 : test 1748 Bundle0218.v4 (EdenMoment.prices 1748) pk1748.result = true := by decide +kernel
theorem ok1748 : Done EdenMoment.prices 1748 := ⟨Bundle0218.v4,pk1748,check1748⟩

private noncomputable def pk1749 : Packet EdenMoment.prices 1749 Bundle0218.v5 :=
  witness% EdenMoment.prices 1749 Zone218.valid5 Bundle0218.v5
private theorem check1749 : test 1749 Bundle0218.v5 (EdenMoment.prices 1749) pk1749.result = true := by decide +kernel
theorem ok1749 : Done EdenMoment.prices 1749 := ⟨Bundle0218.v5,pk1749,check1749⟩

private noncomputable def pk1750 : Packet EdenMoment.prices 1750 Bundle0218.v6 :=
  witness% EdenMoment.prices 1750 Zone218.valid6 Bundle0218.v6
private theorem check1750 : test 1750 Bundle0218.v6 (EdenMoment.prices 1750) pk1750.result = true := by decide +kernel
theorem ok1750 : Done EdenMoment.prices 1750 := ⟨Bundle0218.v6,pk1750,check1750⟩

private noncomputable def pk1751 : Packet EdenMoment.prices 1751 Bundle0218.v7 :=
  witness% EdenMoment.prices 1751 Zone218.valid7 Bundle0218.v7
private theorem check1751 : test 1751 Bundle0218.v7 (EdenMoment.prices 1751) pk1751.result = true := by decide +kernel
theorem ok1751 : Done EdenMoment.prices 1751 := ⟨Bundle0218.v7,pk1751,check1751⟩
theorem ready : Complete prices 1748 1752 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1748) (EdenMoment.single ok1749)) (EdenMoment.merge (EdenMoment.single ok1750) (EdenMoment.single ok1751)))
end TiltSeg0437
#print axioms TiltSeg0437.ready
