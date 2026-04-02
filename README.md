# turbotouch

`turbotouch` is an ultra small macOS command-line utility for biometric confirmation using Touch ID.

The tool uses Apple’s `LocalAuthentication` framework, shows a biometric authentication dialog, and returns the result via its exit code. This makes it useful for shell scripts, automation workflows, or as a confirmation step before sensitive actions.

## Features

- biometric authentication via Touch ID
- custom prompt text for the authentication dialog
- easy integration into shell scripts
- clear exit codes for success, cancellation, or unavailable biometrics

## Requirements

- macOS
- a device with biometric authentication available
- `clang`
- the `Foundation` and `LocalAuthentication` frameworks

## Project Structure

```text
src/
├── main.m   # main program
└── run.sh   # build script
```

## Build

From inside the `src` directory:

```bash
chmod +x run.sh
./run.sh
```

The script creates a binary named:

```bash
ttou
```

Alternatively, build it directly with `clang`:

```bash
clang -framework Foundation -framework LocalAuthentication -fobjc-arc main.m -o ttou
```

## Usage

Without a custom prompt:

```bash
./ttou
```

With a custom prompt:

```bash
./ttou "Authorize protected action"
```

## Exit Codes

| Code | Meaning |
|------|---------|
| `0`  | Authentication successful |
| `1`  | Authentication failed or was canceled |
| `2`  | Biometrics not available |

## Example in a Shell Script

```bash
#!/bin/bash

./ttou "Confirm admin action"
if [ $? -eq 0 ]; then
  echo "Authentication successful"
  # run protected action
else
  echo "Authentication failed"
  exit 1
fi
```

## Prebuilt macOS Binary

A prebuilt macOS binary is available on the [GitHub Releases](../../releases) page. For convenience, the macOS release binary is signed by the author, so you can use it directly without compiling the project yourself.

## Technical Notes

- The program first checks whether biometric authentication is available.
- The authentication dialog is started through `LocalAuthentication`.
- The optional command-line argument is used as the `localizedReason`.
- The result is waited for synchronously and then returned as an exit code.

## Motivation

`turbotouch` is useful when a local action on macOS should be explicitly confirmed with Touch ID before execution, for example:

- approving scripts
- protecting sensitive local tools
- confirming administrative actions
- securing developer workflows

## License

There is currently no license file in the repository. If the project is meant to be reused publicly, adding a suitable `LICENSE` file is recommended.
