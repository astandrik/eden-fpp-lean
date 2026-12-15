import TiltDB
import TiltImport
import Zone0599
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1199

private noncomputable def pk4796 : Packet EdenMoment.prices 4796 Bundle0599.v4 :=
  witness% EdenMoment.prices 4796 Zone599.valid4 Bundle0599.v4
private theorem check4796 : test 4796 Bundle0599.v4 (EdenMoment.prices 4796) pk4796.result = true := by decide +kernel
theorem ok4796 : Done EdenMoment.prices 4796 := ⟨Bundle0599.v4,pk4796,check4796⟩

private noncomputable def pk4797 : Packet EdenMoment.prices 4797 Bundle0599.v5 :=
  witness% EdenMoment.prices 4797 Zone599.valid5 Bundle0599.v5
private theorem check4797 : test 4797 Bundle0599.v5 (EdenMoment.prices 4797) pk4797.result = true := by decide +kernel
theorem ok4797 : Done EdenMoment.prices 4797 := ⟨Bundle0599.v5,pk4797,check4797⟩

private noncomputable def pk4798 : Packet EdenMoment.prices 4798 Bundle0599.v6 :=
  witness% EdenMoment.prices 4798 Zone599.valid6 Bundle0599.v6
private theorem check4798 : test 4798 Bundle0599.v6 (EdenMoment.prices 4798) pk4798.result = true := by decide +kernel
theorem ok4798 : Done EdenMoment.prices 4798 := ⟨Bundle0599.v6,pk4798,check4798⟩

private noncomputable def pk4799 : Packet EdenMoment.prices 4799 Bundle0599.v7 :=
  witness% EdenMoment.prices 4799 Zone599.valid7 Bundle0599.v7
private theorem check4799 : test 4799 Bundle0599.v7 (EdenMoment.prices 4799) pk4799.result = true := by decide +kernel
theorem ok4799 : Done EdenMoment.prices 4799 := ⟨Bundle0599.v7,pk4799,check4799⟩
theorem ready : Complete prices 4796 4800 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4796) (EdenMoment.single ok4797)) (EdenMoment.merge (EdenMoment.single ok4798) (EdenMoment.single ok4799)))
end TiltSeg1199
#print axioms TiltSeg1199.ready
