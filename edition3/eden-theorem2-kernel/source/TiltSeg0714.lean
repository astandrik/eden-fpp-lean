import TiltDB
import TiltImport
import Zone0357
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0714

private noncomputable def pk2856 : Packet EdenMoment.prices 2856 Bundle0357.v0 :=
  witness% EdenMoment.prices 2856 Zone357.valid0 Bundle0357.v0
private theorem check2856 : test 2856 Bundle0357.v0 (EdenMoment.prices 2856) pk2856.result = true := by decide +kernel
theorem ok2856 : Done EdenMoment.prices 2856 := ⟨Bundle0357.v0,pk2856,check2856⟩

private noncomputable def pk2857 : Packet EdenMoment.prices 2857 Bundle0357.v1 :=
  witness% EdenMoment.prices 2857 Zone357.valid1 Bundle0357.v1
private theorem check2857 : test 2857 Bundle0357.v1 (EdenMoment.prices 2857) pk2857.result = true := by decide +kernel
theorem ok2857 : Done EdenMoment.prices 2857 := ⟨Bundle0357.v1,pk2857,check2857⟩

private noncomputable def pk2858 : Packet EdenMoment.prices 2858 Bundle0357.v2 :=
  witness% EdenMoment.prices 2858 Zone357.valid2 Bundle0357.v2
private theorem check2858 : test 2858 Bundle0357.v2 (EdenMoment.prices 2858) pk2858.result = true := by decide +kernel
theorem ok2858 : Done EdenMoment.prices 2858 := ⟨Bundle0357.v2,pk2858,check2858⟩

private noncomputable def pk2859 : Packet EdenMoment.prices 2859 Bundle0357.v3 :=
  witness% EdenMoment.prices 2859 Zone357.valid3 Bundle0357.v3
private theorem check2859 : test 2859 Bundle0357.v3 (EdenMoment.prices 2859) pk2859.result = true := by decide +kernel
theorem ok2859 : Done EdenMoment.prices 2859 := ⟨Bundle0357.v3,pk2859,check2859⟩
theorem ready : Complete prices 2856 2860 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2856) (EdenMoment.single ok2857)) (EdenMoment.merge (EdenMoment.single ok2858) (EdenMoment.single ok2859)))
end TiltSeg0714
#print axioms TiltSeg0714.ready
