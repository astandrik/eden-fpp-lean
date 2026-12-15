import TiltDB
import TiltImport
import Zone0236
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0472

private noncomputable def pk1888 : Packet EdenMoment.prices 1888 Bundle0236.v0 :=
  witness% EdenMoment.prices 1888 Zone236.valid0 Bundle0236.v0
private theorem check1888 : test 1888 Bundle0236.v0 (EdenMoment.prices 1888) pk1888.result = true := by decide +kernel
theorem ok1888 : Done EdenMoment.prices 1888 := ⟨Bundle0236.v0,pk1888,check1888⟩

private noncomputable def pk1889 : Packet EdenMoment.prices 1889 Bundle0236.v1 :=
  witness% EdenMoment.prices 1889 Zone236.valid1 Bundle0236.v1
private theorem check1889 : test 1889 Bundle0236.v1 (EdenMoment.prices 1889) pk1889.result = true := by decide +kernel
theorem ok1889 : Done EdenMoment.prices 1889 := ⟨Bundle0236.v1,pk1889,check1889⟩

private noncomputable def pk1890 : Packet EdenMoment.prices 1890 Bundle0236.v2 :=
  witness% EdenMoment.prices 1890 Zone236.valid2 Bundle0236.v2
private theorem check1890 : test 1890 Bundle0236.v2 (EdenMoment.prices 1890) pk1890.result = true := by decide +kernel
theorem ok1890 : Done EdenMoment.prices 1890 := ⟨Bundle0236.v2,pk1890,check1890⟩

private noncomputable def pk1891 : Packet EdenMoment.prices 1891 Bundle0236.v3 :=
  witness% EdenMoment.prices 1891 Zone236.valid3 Bundle0236.v3
private theorem check1891 : test 1891 Bundle0236.v3 (EdenMoment.prices 1891) pk1891.result = true := by decide +kernel
theorem ok1891 : Done EdenMoment.prices 1891 := ⟨Bundle0236.v3,pk1891,check1891⟩
theorem ready : Complete prices 1888 1892 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1888) (EdenMoment.single ok1889)) (EdenMoment.merge (EdenMoment.single ok1890) (EdenMoment.single ok1891)))
end TiltSeg0472
#print axioms TiltSeg0472.ready
