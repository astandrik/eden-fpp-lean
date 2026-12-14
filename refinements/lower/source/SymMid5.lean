import ReadMirror
namespace EdenReads
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000
theorem mid_5 : midCheck 4 9 20 = true := by decide +kernel
#print axioms EdenReads.mid_5
end EdenReads
