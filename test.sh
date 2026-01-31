#!/usr/bin/env bash
set -e

echo "=== NixOS Dotfiles Configuration Test Suite ==="
echo

echo "✓ Checking core tools..."
for cmd in git nvim rustc cargo node npm fd rg bat gcc kate; do
    if command -v $cmd &> /dev/null; then
        echo "  ✓ $cmd installed"
    else
        echo "  ✗ $cmd NOT FOUND"
        exit 1
    fi
done

echo
echo "✓ Testing Neovim version..."
nvim_version=$(nvim --version | head -n1)
echo "  ✓ $nvim_version"

echo
echo "✓ Testing Neovim health..."
if nvim --headless -c ':checkhealth' -c ':q' 2>&1 | grep -i "error\|warn" > /dev/null; then
    echo "  ⚠ Neovim has some health warnings (check :checkhealth)"
else
    echo "  ✓ Neovim healthy"
fi

echo
echo "✓ Testing Rust toolchain..."
echo 'fn main() { println!("OK"); }' > /tmp/test.rs
rustc /tmp/test.rs -o /tmp/test_rust
if /tmp/test_rust | grep -q "OK"; then
    echo "  ✓ Rust compilation works"
    rm -f /tmp/test_rust /tmp/test.rs
else
    echo "  ✗ Rust compilation failed"
fi

echo
echo "✓ Testing Node..."
if node -e "console.log('OK')" | grep -q "OK"; then
    echo "  ✓ Node works"
else
    echo "  ✗ Node failed"
fi

echo
echo "✓ Testing environment..."
echo "  EDITOR: $EDITOR"
echo "  Shell: $SHELL"

echo
echo "=== All tests completed ==="
