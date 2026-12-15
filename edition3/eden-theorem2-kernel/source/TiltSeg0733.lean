import TiltDB
import TiltImport
import Zone0366
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0733

private noncomputable def pk2932 : Packet EdenMoment.prices 2932 Bundle0366.v4 :=
  witness% EdenMoment.prices 2932 Zone366.valid4 Bundle0366.v4
private theorem check2932 : test 2932 Bundle0366.v4 (EdenMoment.prices 2932) pk2932.result = true := by decide +kernel
theorem ok2932 : Done EdenMoment.prices 2932 := ⟨Bundle0366.v4,pk2932,check2932⟩

private noncomputable def pk2933 : Packet EdenMoment.prices 2933 Bundle0366.v5 :=
  witness% EdenMoment.prices 2933 Zone366.valid5 Bundle0366.v5
private theorem check2933 : test 2933 Bundle0366.v5 (EdenMoment.prices 2933) pk2933.result = true := by decide +kernel
theorem ok2933 : Done EdenMoment.prices 2933 := ⟨Bundle0366.v5,pk2933,check2933⟩

private noncomputable def pk2934 : Packet EdenMoment.prices 2934 Bundle0366.v6 :=
  witness% EdenMoment.prices 2934 Zone366.valid6 Bundle0366.v6
private theorem check2934 : test 2934 Bundle0366.v6 (EdenMoment.prices 2934) pk2934.result = true := by decide +kernel
theorem ok2934 : Done EdenMoment.prices 2934 := ⟨Bundle0366.v6,pk2934,check2934⟩

private noncomputable def pk2935 : Packet EdenMoment.prices 2935 Bundle0366.v7 :=
  witness% EdenMoment.prices 2935 Zone366.valid7 Bundle0366.v7
private theorem check2935 : test 2935 Bundle0366.v7 (EdenMoment.prices 2935) pk2935.result = true := by decide +kernel
theorem ok2935 : Done EdenMoment.prices 2935 := ⟨Bundle0366.v7,pk2935,check2935⟩
theorem ready : Complete prices 2932 2936 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2932) (EdenMoment.single ok2933)) (EdenMoment.merge (EdenMoment.single ok2934) (EdenMoment.single ok2935)))
end TiltSeg0733
#print axioms TiltSeg0733.ready
