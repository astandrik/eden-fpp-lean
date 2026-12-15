import TiltSeed
open EdenMoment EdenWorld
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltLeads10
private theorem p160 : leaders 65536 (page 160) = true := by decide +kernel
private theorem p161 : leaders 65536 (page 161) = true := by decide +kernel
private theorem p162 : leaders 65536 (page 162) = true := by decide +kernel
private theorem p163 : leaders 65536 (page 163) = true := by decide +kernel
private theorem p164 : leaders 65536 (page 164) = true := by decide +kernel
private theorem p165 : leaders 65536 (page 165) = true := by decide +kernel
private theorem p166 : leaders 65536 (page 166) = true := by decide +kernel
private theorem p167 : leaders 65536 (page 167) = true := by decide +kernel
private theorem p168 : leaders 65536 (page 168) = true := by decide +kernel
private theorem p169 : leaders 65536 (page 169) = true := by decide +kernel
private theorem p170 : leaders 65536 (page 170) = true := by decide +kernel
private theorem p171 : leaders 65536 (page 171) = true := by decide +kernel
private theorem p172 : leaders 65536 (page 172) = true := by decide +kernel
private theorem p173 : leaders 65536 (page 173) = true := by decide +kernel
private theorem p174 : leaders 65536 (page 174) = true := by decide +kernel
private theorem p175 : leaders 65536 (page 175) = true := by decide +kernel
theorem ready : Led 160 176 := (Led.merge (Led.merge (Led.merge (Led.merge (Led.single p160) (Led.single p161)) (Led.merge (Led.single p162) (Led.single p163))) (Led.merge (Led.merge (Led.single p164) (Led.single p165)) (Led.merge (Led.single p166) (Led.single p167)))) (Led.merge (Led.merge (Led.merge (Led.single p168) (Led.single p169)) (Led.merge (Led.single p170) (Led.single p171))) (Led.merge (Led.merge (Led.single p172) (Led.single p173)) (Led.merge (Led.single p174) (Led.single p175)))))
end TiltLeads10
#print axioms TiltLeads10.ready
