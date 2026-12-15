import TiltDB
import TiltImport
import Zone0229
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0459

private noncomputable def pk1836 : Packet EdenMoment.prices 1836 Bundle0229.v4 :=
  witness% EdenMoment.prices 1836 Zone229.valid4 Bundle0229.v4
private theorem check1836 : test 1836 Bundle0229.v4 (EdenMoment.prices 1836) pk1836.result = true := by decide +kernel
theorem ok1836 : Done EdenMoment.prices 1836 := ⟨Bundle0229.v4,pk1836,check1836⟩

private noncomputable def pk1837 : Packet EdenMoment.prices 1837 Bundle0229.v5 :=
  witness% EdenMoment.prices 1837 Zone229.valid5 Bundle0229.v5
private theorem check1837 : test 1837 Bundle0229.v5 (EdenMoment.prices 1837) pk1837.result = true := by decide +kernel
theorem ok1837 : Done EdenMoment.prices 1837 := ⟨Bundle0229.v5,pk1837,check1837⟩

private noncomputable def pk1838 : Packet EdenMoment.prices 1838 Bundle0229.v6 :=
  witness% EdenMoment.prices 1838 Zone229.valid6 Bundle0229.v6
private theorem check1838 : test 1838 Bundle0229.v6 (EdenMoment.prices 1838) pk1838.result = true := by decide +kernel
theorem ok1838 : Done EdenMoment.prices 1838 := ⟨Bundle0229.v6,pk1838,check1838⟩

private noncomputable def pk1839 : Packet EdenMoment.prices 1839 Bundle0229.v7 :=
  witness% EdenMoment.prices 1839 Zone229.valid7 Bundle0229.v7
private theorem check1839 : test 1839 Bundle0229.v7 (EdenMoment.prices 1839) pk1839.result = true := by decide +kernel
theorem ok1839 : Done EdenMoment.prices 1839 := ⟨Bundle0229.v7,pk1839,check1839⟩
theorem ready : Complete prices 1836 1840 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1836) (EdenMoment.single ok1837)) (EdenMoment.merge (EdenMoment.single ok1838) (EdenMoment.single ok1839)))
end TiltSeg0459
#print axioms TiltSeg0459.ready
