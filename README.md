# Launch-No-Admin

Launch a Windows `.exe` without requesting administrator elevation.

Launch-No-Admin opens a file picker, lets you choose an executable, and starts it with the current user's permissions.

## Features

- Native Windows file picker
- No installation required
- Lightweight batch script
- Starts the selected program without requesting elevation

## Usage

1. Download `LancheNoAdmin.bat` from this repository.
2. Double-click the batch file.
3. Select the `.exe` you want to launch.
4. The program starts using your current Windows account.

## Requirements

- Windows
- Windows PowerShell
- A desktop session (the file picker uses Windows Forms)

## Important notes

- This does **not** grant administrator privileges.
- It does **not** bypass Windows file permissions, security policies, or other access restrictions.
- Programs that genuinely require administrator rights may fail to start or may have limited functionality.
- Only launch executables you trust.

## How it works

The script uses the Windows `RunAsInvoker` compatibility environment variable before starting the selected executable. This asks Windows to run the program with the current process's security context rather than requesting elevation.

## License

This project is licensed under the [MIT License](LICENSE).

---

Made by [Mioxyky](https://github.com/mioxyky).
