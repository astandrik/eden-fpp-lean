import MoreMemoInputPacket
import MoreExpandBridge
namespace Memo897
open Arithmetic897 Accelerate897
set_option autoImplicit false
theorem slabInputs_eq : slabInputs = slab :=
  input_substitution.trans slabDClipShift_eq
theorem batchInputs_eq : batchInputs = batch := congrArg gather slabInputs_eq
#print axioms slabInputs_eq
#print axioms batchInputs_eq
end Memo897
