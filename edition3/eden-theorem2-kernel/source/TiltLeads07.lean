import TiltSeed
open EdenMoment EdenWorld
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltLeads07
private theorem p112 : leaders 65536 (page 112) = true := by decide +kernel
private theorem p113 : leaders 65536 (page 113) = true := by decide +kernel
private theorem p114 : leaders 65536 (page 114) = true := by decide +kernel
private theorem p115 : leaders 65536 (page 115) = true := by decide +kernel
private theorem p116 : leaders 65536 (page 116) = true := by decide +kernel
private theorem p117 : leaders 65536 (page 117) = true := by decide +kernel
private theorem p118 : leaders 65536 (page 118) = true := by decide +kernel
private theorem p119 : leaders 65536 (page 119) = true := by decide +kernel
private theorem p120 : leaders 65536 (page 120) = true := by decide +kernel
private theorem p121 : leaders 65536 (page 121) = true := by decide +kernel
private theorem p122 : leaders 65536 (page 122) = true := by decide +kernel
private theorem p123 : leaders 65536 (page 123) = true := by decide +kernel
private theorem p124 : leaders 65536 (page 124) = true := by decide +kernel
private theorem p125 : leaders 65536 (page 125) = true := by decide +kernel
private theorem p126 : leaders 65536 (page 126) = true := by decide +kernel
private theorem p127 : leaders 65536 (page 127) = true := by decide +kernel
theorem ready : Led 112 128 := (Led.merge (Led.merge (Led.merge (Led.merge (Led.single p112) (Led.single p113)) (Led.merge (Led.single p114) (Led.single p115))) (Led.merge (Led.merge (Led.single p116) (Led.single p117)) (Led.merge (Led.single p118) (Led.single p119)))) (Led.merge (Led.merge (Led.merge (Led.single p120) (Led.single p121)) (Led.merge (Led.single p122) (Led.single p123))) (Led.merge (Led.merge (Led.single p124) (Led.single p125)) (Led.merge (Led.single p126) (Led.single p127)))))
end TiltLeads07
#print axioms TiltLeads07.ready
