import TiltDB
import TiltImport
import Zone0354
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0709

private noncomputable def pk2836 : Packet EdenMoment.prices 2836 Bundle0354.v4 :=
  witness% EdenMoment.prices 2836 Zone354.valid4 Bundle0354.v4
private theorem check2836 : test 2836 Bundle0354.v4 (EdenMoment.prices 2836) pk2836.result = true := by decide +kernel
theorem ok2836 : Done EdenMoment.prices 2836 := ⟨Bundle0354.v4,pk2836,check2836⟩

private noncomputable def pk2837 : Packet EdenMoment.prices 2837 Bundle0354.v5 :=
  witness% EdenMoment.prices 2837 Zone354.valid5 Bundle0354.v5
private theorem check2837 : test 2837 Bundle0354.v5 (EdenMoment.prices 2837) pk2837.result = true := by decide +kernel
theorem ok2837 : Done EdenMoment.prices 2837 := ⟨Bundle0354.v5,pk2837,check2837⟩

private noncomputable def pk2838 : Packet EdenMoment.prices 2838 Bundle0354.v6 :=
  witness% EdenMoment.prices 2838 Zone354.valid6 Bundle0354.v6
private theorem check2838 : test 2838 Bundle0354.v6 (EdenMoment.prices 2838) pk2838.result = true := by decide +kernel
theorem ok2838 : Done EdenMoment.prices 2838 := ⟨Bundle0354.v6,pk2838,check2838⟩

private noncomputable def pk2839 : Packet EdenMoment.prices 2839 Bundle0354.v7 :=
  witness% EdenMoment.prices 2839 Zone354.valid7 Bundle0354.v7
private theorem check2839 : test 2839 Bundle0354.v7 (EdenMoment.prices 2839) pk2839.result = true := by decide +kernel
theorem ok2839 : Done EdenMoment.prices 2839 := ⟨Bundle0354.v7,pk2839,check2839⟩
theorem ready : Complete prices 2836 2840 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2836) (EdenMoment.single ok2837)) (EdenMoment.merge (EdenMoment.single ok2838) (EdenMoment.single ok2839)))
end TiltSeg0709
#print axioms TiltSeg0709.ready
