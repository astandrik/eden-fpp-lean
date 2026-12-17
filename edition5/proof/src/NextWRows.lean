import NextWRows0
import NextWRows1
import NextWRows2
import NextWRows3
import NextWRows4
import NextWRows5
import NextWRows6
import NextWRows7

namespace Memo897.NextW
open Arithmetic897 Accelerate897
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000
def wTable : RightTable
  | 0 => nwRows0
  | 1 => nwRows1
  | 2 => nwRows2
  | 3 => nwRows3
  | 4 => nwRows4
  | 5 => nwRows5
  | 6 => nwRows6
  | 7 => nwRows7
  | _ => (fun _ => [])

def sparseW : Action := fun v i f => applyForm (wTable v i) f

def slabRows : Run := runSparse sparseW
def batchRows := gather slabRows

end Memo897.NextW
