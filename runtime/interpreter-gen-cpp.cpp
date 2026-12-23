// Fallback for architectures without an assembly interpreter or JIT:
// the "asm" interpreter is just the C++ interpreter, and nothing compiles.
#include "interpreter-gen.h"

#include "asserts.h"
#include "interpreter.h"

namespace py {

Interpreter* createAsmInterpreter() { return createCppInterpreter(); }

bool canCompileFunction(Thread*, const Function&) { return false; }

void compileFunction(Thread*, const Function&) {
  UNREACHABLE("JIT is not supported on this architecture");
}

}  // namespace py
