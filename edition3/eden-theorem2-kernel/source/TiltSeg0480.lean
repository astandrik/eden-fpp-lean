import TiltDB
import TiltImport
import Zone0240
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0480

private noncomputable def pk1920 : Packet EdenMoment.prices 1920 Bundle0240.v0 :=
  witness% EdenMoment.prices 1920 Zone240.valid0 Bundle0240.v0
private theorem check1920 : test 1920 Bundle0240.v0 (EdenMoment.prices 1920) pk1920.result = true := by decide +kernel
theorem ok1920 : Done EdenMoment.prices 1920 := ⟨Bundle0240.v0,pk1920,check1920⟩

private noncomputable def pk1921 : Packet EdenMoment.prices 1921 Bundle0240.v1 :=
  witness% EdenMoment.prices 1921 Zone240.valid1 Bundle0240.v1
private theorem check1921 : test 1921 Bundle0240.v1 (EdenMoment.prices 1921) pk1921.result = true := by decide +kernel
theorem ok1921 : Done EdenMoment.prices 1921 := ⟨Bundle0240.v1,pk1921,check1921⟩

private noncomputable def pk1922 : Packet EdenMoment.prices 1922 Bundle0240.v2 :=
  witness% EdenMoment.prices 1922 Zone240.valid2 Bundle0240.v2
private theorem check1922 : test 1922 Bundle0240.v2 (EdenMoment.prices 1922) pk1922.result = true := by decide +kernel
theorem ok1922 : Done EdenMoment.prices 1922 := ⟨Bundle0240.v2,pk1922,check1922⟩

private noncomputable def pk1923 : Packet EdenMoment.prices 1923 Bundle0240.v3 :=
  witness% EdenMoment.prices 1923 Zone240.valid3 Bundle0240.v3
private theorem check1923 : test 1923 Bundle0240.v3 (EdenMoment.prices 1923) pk1923.result = true := by decide +kernel
theorem ok1923 : Done EdenMoment.prices 1923 := ⟨Bundle0240.v3,pk1923,check1923⟩
theorem ready : Complete prices 1920 1924 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1920) (EdenMoment.single ok1921)) (EdenMoment.merge (EdenMoment.single ok1922) (EdenMoment.single ok1923)))
end TiltSeg0480
#print axioms TiltSeg0480.ready
