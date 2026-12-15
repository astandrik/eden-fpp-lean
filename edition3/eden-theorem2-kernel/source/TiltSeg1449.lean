import TiltDB
import TiltImport
import Zone0724
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1449

private noncomputable def pk5796 : Packet EdenMoment.prices 5796 Bundle0724.v4 :=
  witness% EdenMoment.prices 5796 Zone724.valid4 Bundle0724.v4
private theorem check5796 : test 5796 Bundle0724.v4 (EdenMoment.prices 5796) pk5796.result = true := by decide +kernel
theorem ok5796 : Done EdenMoment.prices 5796 := ⟨Bundle0724.v4,pk5796,check5796⟩

private noncomputable def pk5797 : Packet EdenMoment.prices 5797 Bundle0724.v5 :=
  witness% EdenMoment.prices 5797 Zone724.valid5 Bundle0724.v5
private theorem check5797 : test 5797 Bundle0724.v5 (EdenMoment.prices 5797) pk5797.result = true := by decide +kernel
theorem ok5797 : Done EdenMoment.prices 5797 := ⟨Bundle0724.v5,pk5797,check5797⟩

private noncomputable def pk5798 : Packet EdenMoment.prices 5798 Bundle0724.v6 :=
  witness% EdenMoment.prices 5798 Zone724.valid6 Bundle0724.v6
private theorem check5798 : test 5798 Bundle0724.v6 (EdenMoment.prices 5798) pk5798.result = true := by decide +kernel
theorem ok5798 : Done EdenMoment.prices 5798 := ⟨Bundle0724.v6,pk5798,check5798⟩

private noncomputable def pk5799 : Packet EdenMoment.prices 5799 Bundle0724.v7 :=
  witness% EdenMoment.prices 5799 Zone724.valid7 Bundle0724.v7
private theorem check5799 : test 5799 Bundle0724.v7 (EdenMoment.prices 5799) pk5799.result = true := by decide +kernel
theorem ok5799 : Done EdenMoment.prices 5799 := ⟨Bundle0724.v7,pk5799,check5799⟩
theorem ready : Complete prices 5796 5800 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5796) (EdenMoment.single ok5797)) (EdenMoment.merge (EdenMoment.single ok5798) (EdenMoment.single ok5799)))
end TiltSeg1449
#print axioms TiltSeg1449.ready
