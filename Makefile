NUM_CORES := $(shell nproc)

CRATES := $(shell find . -name Cargo.toml | xargs -n 1 dirname)
.PHONY: $(CRATES)

test:
	$(MAKE) -j$(NUM_CORES) $(addsuffix /test, $(CRATES))

$(CRATES:%=%/test):
	cargo test --locked --manifest-path $(@D)/Cargo.toml

lint:
	$(MAKE) -j$(NUM_CORES) $(addsuffix /lint, $(CRATES))

$(CRATES:%=%/lint):
	cargo fmt --manifest-path $(@D)/Cargo.toml -- --check
	cargo clippy --locked --manifest-path $(@D)/Cargo.toml --all-targets --all-features -- -D warnings

upgrade:
	$(MAKE) -j$(NUM_CORES) $(addsuffix /upgrade, $(CRATES))

$(CRATES:%=%/upgrade):
	cargo upgrade -i allow --manifest-path $(@D)/Cargo.toml
