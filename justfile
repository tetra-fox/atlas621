default:
    @just --list

# the site's types, linters and tests, then the pipeline's
test: install
    pnpm test
    cargo test --release --manifest-path pipeline/Cargo.toml
    # the test run writes the typescript from the rust types, so a diff means one side changed alone
    git diff --exit-code src/lib/data/generated.ts

lint: install
    pnpm lint
    pnpm check
    cargo fmt --all --check --manifest-path pipeline/Cargo.toml
    cargo clippy --manifest-path pipeline/Cargo.toml --all-targets -- -D warnings

[private]
install:
    pnpm install --frozen-lockfile

# the gate for every push; ci.yml runs it
ci: lint test

# builds the site and puts it live. the deploy job runs it on a push to main
deploy: install
    pnpm run deploy
