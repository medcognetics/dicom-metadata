.PHONY: quality style test clean

./target/release/%: $(shell find src/ -name "*.rs")
	cargo build --release --bin $*

quality:
	cargo fmt -- --check
	cargo check --all-features
	cargo clippy --all-features -- -D warnings

style:
	cargo fix --allow-dirty --all-features
	cargo clippy --all-features --fix --allow-dirty
	cargo fmt

test: 
	cargo test

clean:
	rm -rf target