import TiltDB
import TiltImport
import Zone0227
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0455

private noncomputable def pk1820 : Packet EdenMoment.prices 1820 Bundle0227.v4 :=
  witness% EdenMoment.prices 1820 Zone227.valid4 Bundle0227.v4
private theorem check1820 : test 1820 Bundle0227.v4 (EdenMoment.prices 1820) pk1820.result = true := by decide +kernel
theorem ok1820 : Done EdenMoment.prices 1820 := ⟨Bundle0227.v4,pk1820,check1820⟩

private noncomputable def pk1821 : Packet EdenMoment.prices 1821 Bundle0227.v5 :=
  witness% EdenMoment.prices 1821 Zone227.valid5 Bundle0227.v5
private theorem check1821 : test 1821 Bundle0227.v5 (EdenMoment.prices 1821) pk1821.result = true := by decide +kernel
theorem ok1821 : Done EdenMoment.prices 1821 := ⟨Bundle0227.v5,pk1821,check1821⟩

private noncomputable def pk1822 : Packet EdenMoment.prices 1822 Bundle0227.v6 :=
  witness% EdenMoment.prices 1822 Zone227.valid6 Bundle0227.v6
private theorem check1822 : test 1822 Bundle0227.v6 (EdenMoment.prices 1822) pk1822.result = true := by decide +kernel
theorem ok1822 : Done EdenMoment.prices 1822 := ⟨Bundle0227.v6,pk1822,check1822⟩

private noncomputable def pk1823 : Packet EdenMoment.prices 1823 Bundle0227.v7 :=
  witness% EdenMoment.prices 1823 Zone227.valid7 Bundle0227.v7
private theorem check1823 : test 1823 Bundle0227.v7 (EdenMoment.prices 1823) pk1823.result = true := by decide +kernel
theorem ok1823 : Done EdenMoment.prices 1823 := ⟨Bundle0227.v7,pk1823,check1823⟩
theorem ready : Complete prices 1820 1824 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1820) (EdenMoment.single ok1821)) (EdenMoment.merge (EdenMoment.single ok1822) (EdenMoment.single ok1823)))
end TiltSeg0455
#print axioms TiltSeg0455.ready
