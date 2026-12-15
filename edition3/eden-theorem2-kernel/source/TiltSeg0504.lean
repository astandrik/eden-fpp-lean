import TiltDB
import TiltImport
import Zone0252
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0504

private noncomputable def pk2016 : Packet EdenMoment.prices 2016 Bundle0252.v0 :=
  witness% EdenMoment.prices 2016 Zone252.valid0 Bundle0252.v0
private theorem check2016 : test 2016 Bundle0252.v0 (EdenMoment.prices 2016) pk2016.result = true := by decide +kernel
theorem ok2016 : Done EdenMoment.prices 2016 := ⟨Bundle0252.v0,pk2016,check2016⟩

private noncomputable def pk2017 : Packet EdenMoment.prices 2017 Bundle0252.v1 :=
  witness% EdenMoment.prices 2017 Zone252.valid1 Bundle0252.v1
private theorem check2017 : test 2017 Bundle0252.v1 (EdenMoment.prices 2017) pk2017.result = true := by decide +kernel
theorem ok2017 : Done EdenMoment.prices 2017 := ⟨Bundle0252.v1,pk2017,check2017⟩

private noncomputable def pk2018 : Packet EdenMoment.prices 2018 Bundle0252.v2 :=
  witness% EdenMoment.prices 2018 Zone252.valid2 Bundle0252.v2
private theorem check2018 : test 2018 Bundle0252.v2 (EdenMoment.prices 2018) pk2018.result = true := by decide +kernel
theorem ok2018 : Done EdenMoment.prices 2018 := ⟨Bundle0252.v2,pk2018,check2018⟩

private noncomputable def pk2019 : Packet EdenMoment.prices 2019 Bundle0252.v3 :=
  witness% EdenMoment.prices 2019 Zone252.valid3 Bundle0252.v3
private theorem check2019 : test 2019 Bundle0252.v3 (EdenMoment.prices 2019) pk2019.result = true := by decide +kernel
theorem ok2019 : Done EdenMoment.prices 2019 := ⟨Bundle0252.v3,pk2019,check2019⟩
theorem ready : Complete prices 2016 2020 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2016) (EdenMoment.single ok2017)) (EdenMoment.merge (EdenMoment.single ok2018) (EdenMoment.single ok2019)))
end TiltSeg0504
#print axioms TiltSeg0504.ready
