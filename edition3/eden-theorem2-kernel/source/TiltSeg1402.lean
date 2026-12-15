import TiltDB
import TiltImport
import Zone0701
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1402

private noncomputable def pk5608 : Packet EdenMoment.prices 5608 Bundle0701.v0 :=
  witness% EdenMoment.prices 5608 Zone701.valid0 Bundle0701.v0
private theorem check5608 : test 5608 Bundle0701.v0 (EdenMoment.prices 5608) pk5608.result = true := by decide +kernel
theorem ok5608 : Done EdenMoment.prices 5608 := ⟨Bundle0701.v0,pk5608,check5608⟩

private noncomputable def pk5609 : Packet EdenMoment.prices 5609 Bundle0701.v1 :=
  witness% EdenMoment.prices 5609 Zone701.valid1 Bundle0701.v1
private theorem check5609 : test 5609 Bundle0701.v1 (EdenMoment.prices 5609) pk5609.result = true := by decide +kernel
theorem ok5609 : Done EdenMoment.prices 5609 := ⟨Bundle0701.v1,pk5609,check5609⟩

private noncomputable def pk5610 : Packet EdenMoment.prices 5610 Bundle0701.v2 :=
  witness% EdenMoment.prices 5610 Zone701.valid2 Bundle0701.v2
private theorem check5610 : test 5610 Bundle0701.v2 (EdenMoment.prices 5610) pk5610.result = true := by decide +kernel
theorem ok5610 : Done EdenMoment.prices 5610 := ⟨Bundle0701.v2,pk5610,check5610⟩

private noncomputable def pk5611 : Packet EdenMoment.prices 5611 Bundle0701.v3 :=
  witness% EdenMoment.prices 5611 Zone701.valid3 Bundle0701.v3
private theorem check5611 : test 5611 Bundle0701.v3 (EdenMoment.prices 5611) pk5611.result = true := by decide +kernel
theorem ok5611 : Done EdenMoment.prices 5611 := ⟨Bundle0701.v3,pk5611,check5611⟩
theorem ready : Complete prices 5608 5612 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5608) (EdenMoment.single ok5609)) (EdenMoment.merge (EdenMoment.single ok5610) (EdenMoment.single ok5611)))
end TiltSeg1402
#print axioms TiltSeg1402.ready
