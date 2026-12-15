import TiltDB
import TiltImport
import Zone0241
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0482

private noncomputable def pk1928 : Packet EdenMoment.prices 1928 Bundle0241.v0 :=
  witness% EdenMoment.prices 1928 Zone241.valid0 Bundle0241.v0
private theorem check1928 : test 1928 Bundle0241.v0 (EdenMoment.prices 1928) pk1928.result = true := by decide +kernel
theorem ok1928 : Done EdenMoment.prices 1928 := ⟨Bundle0241.v0,pk1928,check1928⟩

private noncomputable def pk1929 : Packet EdenMoment.prices 1929 Bundle0241.v1 :=
  witness% EdenMoment.prices 1929 Zone241.valid1 Bundle0241.v1
private theorem check1929 : test 1929 Bundle0241.v1 (EdenMoment.prices 1929) pk1929.result = true := by decide +kernel
theorem ok1929 : Done EdenMoment.prices 1929 := ⟨Bundle0241.v1,pk1929,check1929⟩

private noncomputable def pk1930 : Packet EdenMoment.prices 1930 Bundle0241.v2 :=
  witness% EdenMoment.prices 1930 Zone241.valid2 Bundle0241.v2
private theorem check1930 : test 1930 Bundle0241.v2 (EdenMoment.prices 1930) pk1930.result = true := by decide +kernel
theorem ok1930 : Done EdenMoment.prices 1930 := ⟨Bundle0241.v2,pk1930,check1930⟩

private noncomputable def pk1931 : Packet EdenMoment.prices 1931 Bundle0241.v3 :=
  witness% EdenMoment.prices 1931 Zone241.valid3 Bundle0241.v3
private theorem check1931 : test 1931 Bundle0241.v3 (EdenMoment.prices 1931) pk1931.result = true := by decide +kernel
theorem ok1931 : Done EdenMoment.prices 1931 := ⟨Bundle0241.v3,pk1931,check1931⟩
theorem ready : Complete prices 1928 1932 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1928) (EdenMoment.single ok1929)) (EdenMoment.merge (EdenMoment.single ok1930) (EdenMoment.single ok1931)))
end TiltSeg0482
#print axioms TiltSeg0482.ready
