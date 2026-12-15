import TiltDB
import TiltImport
import Zone0237
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0474

private noncomputable def pk1896 : Packet EdenMoment.prices 1896 Bundle0237.v0 :=
  witness% EdenMoment.prices 1896 Zone237.valid0 Bundle0237.v0
private theorem check1896 : test 1896 Bundle0237.v0 (EdenMoment.prices 1896) pk1896.result = true := by decide +kernel
theorem ok1896 : Done EdenMoment.prices 1896 := ⟨Bundle0237.v0,pk1896,check1896⟩

private noncomputable def pk1897 : Packet EdenMoment.prices 1897 Bundle0237.v1 :=
  witness% EdenMoment.prices 1897 Zone237.valid1 Bundle0237.v1
private theorem check1897 : test 1897 Bundle0237.v1 (EdenMoment.prices 1897) pk1897.result = true := by decide +kernel
theorem ok1897 : Done EdenMoment.prices 1897 := ⟨Bundle0237.v1,pk1897,check1897⟩

private noncomputable def pk1898 : Packet EdenMoment.prices 1898 Bundle0237.v2 :=
  witness% EdenMoment.prices 1898 Zone237.valid2 Bundle0237.v2
private theorem check1898 : test 1898 Bundle0237.v2 (EdenMoment.prices 1898) pk1898.result = true := by decide +kernel
theorem ok1898 : Done EdenMoment.prices 1898 := ⟨Bundle0237.v2,pk1898,check1898⟩

private noncomputable def pk1899 : Packet EdenMoment.prices 1899 Bundle0237.v3 :=
  witness% EdenMoment.prices 1899 Zone237.valid3 Bundle0237.v3
private theorem check1899 : test 1899 Bundle0237.v3 (EdenMoment.prices 1899) pk1899.result = true := by decide +kernel
theorem ok1899 : Done EdenMoment.prices 1899 := ⟨Bundle0237.v3,pk1899,check1899⟩
theorem ready : Complete prices 1896 1900 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1896) (EdenMoment.single ok1897)) (EdenMoment.merge (EdenMoment.single ok1898) (EdenMoment.single ok1899)))
end TiltSeg0474
#print axioms TiltSeg0474.ready
