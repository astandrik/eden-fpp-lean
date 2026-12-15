import TiltDB
import TiltImport
import Zone0241
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0483

private noncomputable def pk1932 : Packet EdenMoment.prices 1932 Bundle0241.v4 :=
  witness% EdenMoment.prices 1932 Zone241.valid4 Bundle0241.v4
private theorem check1932 : test 1932 Bundle0241.v4 (EdenMoment.prices 1932) pk1932.result = true := by decide +kernel
theorem ok1932 : Done EdenMoment.prices 1932 := ⟨Bundle0241.v4,pk1932,check1932⟩

private noncomputable def pk1933 : Packet EdenMoment.prices 1933 Bundle0241.v5 :=
  witness% EdenMoment.prices 1933 Zone241.valid5 Bundle0241.v5
private theorem check1933 : test 1933 Bundle0241.v5 (EdenMoment.prices 1933) pk1933.result = true := by decide +kernel
theorem ok1933 : Done EdenMoment.prices 1933 := ⟨Bundle0241.v5,pk1933,check1933⟩

private noncomputable def pk1934 : Packet EdenMoment.prices 1934 Bundle0241.v6 :=
  witness% EdenMoment.prices 1934 Zone241.valid6 Bundle0241.v6
private theorem check1934 : test 1934 Bundle0241.v6 (EdenMoment.prices 1934) pk1934.result = true := by decide +kernel
theorem ok1934 : Done EdenMoment.prices 1934 := ⟨Bundle0241.v6,pk1934,check1934⟩

private noncomputable def pk1935 : Packet EdenMoment.prices 1935 Bundle0241.v7 :=
  witness% EdenMoment.prices 1935 Zone241.valid7 Bundle0241.v7
private theorem check1935 : test 1935 Bundle0241.v7 (EdenMoment.prices 1935) pk1935.result = true := by decide +kernel
theorem ok1935 : Done EdenMoment.prices 1935 := ⟨Bundle0241.v7,pk1935,check1935⟩
theorem ready : Complete prices 1932 1936 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1932) (EdenMoment.single ok1933)) (EdenMoment.merge (EdenMoment.single ok1934) (EdenMoment.single ok1935)))
end TiltSeg0483
#print axioms TiltSeg0483.ready
