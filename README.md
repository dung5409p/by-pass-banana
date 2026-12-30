# Banana Cat Hub - keyless GitHub loader

Repository: https://github.com/dung5409p/by-pass-banana

## Files

- `main.lua`: Lua source loaded by the original inner `loadstring` call.
- `vm.bin`: VM bytecode buffer required by `main.lua`.
- `loader.lua`: direct loader that bypasses the original `banana.lua` / `bf_main.lua` key wrapper.
- `README.md`: this file.

## Run

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/dung5409p/by-pass-banana/main/loader.lua"))()
```

`loader.lua` already points to this repository, so no edit is needed.

If the inner menu still asks for a key, uncomment and fill in `getgenv().Key` inside `loader.lua`.

## Notes

- The original outer key-checking wrapper is bypassed.
- `main.lua` is still VM-protected (Luraph); it is the decoded inner chunk, not a fully rewritten plain-Lua menu.
- Do not commit your key to this repository.
- `vm.bin` is fetched as raw binary and converted with `buffer.fromstring`.

## SHA-256

```text
9bd420ebc2b9b8faf8d9059695f293ad0103b606cce811bc0e3eaa7b17e6876e  main.lua
27f2f209f0b796c054c5f76197b8b968c3ac534dd4402cae6110f04c26ed6a3f  vm.bin
```
