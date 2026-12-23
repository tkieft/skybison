# Toolchain settings for a local macOS (Apple Silicon) build.
# System libraries come from the macOS SDK; the rest from Homebrew.

execute_process(
  COMMAND xcrun --show-sdk-path
  OUTPUT_VARIABLE MACOS_SDK
  OUTPUT_STRIP_TRAILING_WHITESPACE)
set(HOMEBREW /opt/homebrew/opt)

# No darwin sysconfig data exists in the repo; borrow the Linux one for now.
set(SYSCONFIGDATA ${CMAKE_CURRENT_LIST_DIR}/linux/_sysconfigdata__linux_.py)

# From the macOS SDK.
set(BZIP2_LIBRARIES bz2)
set(FFI_LIBRARIES ffi)
set(FFI_INCLUDE_DIRS ${MACOS_SDK}/usr/include/ffi)
set(NCURSES_LIBRARIES ncurses)
set(SQLITE_LIBRARIES sqlite3)
set(ZLIB_LIBRARIES z)

# From Homebrew. These are keg-only, so give full paths.
set(OPENSSL_PREFIX ${HOMEBREW}/openssl@3)
set(OPENSSL_INCLUDE_DIRS ${OPENSSL_PREFIX}/include)
set(OPENSSL_LIBRARY_DIRS ${OPENSSL_PREFIX}/lib)
set(OPENSSL_LIBRARIES
    ${OPENSSL_PREFIX}/lib/libcrypto.dylib
    ${OPENSSL_PREFIX}/lib/libssl.dylib)
set(READLINE_INCLUDE_DIRS ${HOMEBREW}/readline/include)
set(READLINE_LIBRARY_DIRS ${HOMEBREW}/readline/lib)
set(READLINE_LIBRARIES ${HOMEBREW}/readline/lib/libreadline.dylib)
set(XZ_INCLUDE_DIRS ${HOMEBREW}/xz/include)
set(XZ_LIBRARY_DIRS ${HOMEBREW}/xz/lib)
set(XZ_LIBRARIES ${HOMEBREW}/xz/lib/liblzma.dylib)
