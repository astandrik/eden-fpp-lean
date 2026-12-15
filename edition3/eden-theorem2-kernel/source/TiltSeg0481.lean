import TiltDB
import TiltImport
import Zone0240
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0481

private noncomputable def pk1924 : Packet EdenMoment.prices 1924 Bundle0240.v4 :=
  witness% EdenMoment.prices 1924 Zone240.valid4 Bundle0240.v4
private theorem check1924 : test 1924 Bundle0240.v4 (EdenMoment.prices 1924) pk1924.result = true := by decide +kernel
theorem ok1924 : Done EdenMoment.prices 1924 := ⟨Bundle0240.v4,pk1924,check1924⟩

private noncomputable def pk1925 : Packet EdenMoment.prices 1925 Bundle0240.v5 :=
  witness% EdenMoment.prices 1925 Zone240.valid5 Bundle0240.v5
private theorem check1925 : test 1925 Bundle0240.v5 (EdenMoment.prices 1925) pk1925.result = true := by decide +kernel
theorem ok1925 : Done EdenMoment.prices 1925 := ⟨Bundle0240.v5,pk1925,check1925⟩

private noncomputable def pk1926 : Packet EdenMoment.prices 1926 Bundle0240.v6 :=
  witness% EdenMoment.prices 1926 Zone240.valid6 Bundle0240.v6
private theorem check1926 : test 1926 Bundle0240.v6 (EdenMoment.prices 1926) pk1926.result = true := by decide +kernel
theorem ok1926 : Done EdenMoment.prices 1926 := ⟨Bundle0240.v6,pk1926,check1926⟩

private noncomputable def pk1927 : Packet EdenMoment.prices 1927 Bundle0240.v7 :=
  witness% EdenMoment.prices 1927 Zone240.valid7 Bundle0240.v7
private theorem check1927 : test 1927 Bundle0240.v7 (EdenMoment.prices 1927) pk1927.result = true := by decide +kernel
theorem ok1927 : Done EdenMoment.prices 1927 := ⟨Bundle0240.v7,pk1927,check1927⟩
theorem ready : Complete prices 1924 1928 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1924) (EdenMoment.single ok1925)) (EdenMoment.merge (EdenMoment.single ok1926) (EdenMoment.single ok1927)))
end TiltSeg0481
#print axioms TiltSeg0481.ready
