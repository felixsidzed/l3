#pragma once

#include <string>
#include <memory>
#include <llvm-c/Core.h>

#include "core/map.h"
#include "core/string.h"
#include "core/vector.h"

#define __debugprint3(x) #x
#define __debugprint2(x) __debugprint3(x)
#define debugprint() fprintf(stderr, __FILE__ ":" __debugprint2(__LINE__) "\n")

// class AutoCString {
// public:
// 	std::unique_ptr<char, decltype(&LLVMDisposeMessage)> p;

// 	AutoCString(char* s) : p(s, &LLVMDisposeMessage) {}

// 	char* c() const { return p.get(); }
// 	operator char*() const { return c(); }
// 	operator const char*() const { return c(); }
// };
typedef l3::string AutoCString;

inline AutoCString llstrtype(LLVMTypeRef ty) { return LLVMPrintTypeToString(ty); }
inline AutoCString llstrvalue(LLVMValueRef val) { return LLVMPrintValueToString(val); }
