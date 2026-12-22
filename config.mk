MOZILLA_UNIFIED_URL := https://github.com/mozilla-firefox/firefox.git
MOZILLA_UNIFIED_REV := FIREFOX_RELEASE_162_BASE

PDF_JS_URL := https://codeberg.org/kafva/pdf.js
PDF_JS_REV := 361263e17c82391e3fd9051003bc593feb07670b

# https://firefox-source-docs.mozilla.org/writing-rust-code/update-policy.html
RUST_VERSION = 1.95

# Target settings
ifeq ($(TARGET),macos)
export TARGET_TRIPLE ?= aarch64-apple-darwin
# export LDFLAGS := -L/usr/local/opt/llvm/lib
# export CPPFLAGS := -I/usr/local/opt/llvm/include
export PATH := /usr/local/opt/llvm/bin:${PATH}
else ifeq ($(TARGET),linux)
export TARGET_TRIPLE ?= x86_64-linux-gnu
endif

# Tag for new build
TAG ?= $(shell date '+%Y.%m.%d')

# Disable terminal-notifier and hide warnings from the build log.
# Do not use MOZ_AUTOMATION, it has *many* other side-effects besides disabling
# the terminal-notifier, we want a manually invoked ./mach to be as similar to
# the ./mach we run here as possible.
export MOZ_NOSPAM = true

export MOZ_PARALLEL_BUILD ?= $(shell nproc)
# Need to be explicitly set for ./mach package stage on macOS(?)
export MOZ_SOURCE_REPO = $(CURDIR)/mozilla-unified
export MOZ_SOURCE_CHANGESET = $(MOZILLA_UNIFIED_REV)
export MOZ_BUILD_DATE = $(shell date '+%Y%m%d%H%M%S')
export MH_BRANCH = $(MOZILLA_UNIFIED_REV)
