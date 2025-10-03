# SuperCollider Setup - Session Notes

## Project Goal
Set up SuperCollider to run a jazz fusion backing track, with the ability for Claude to:
- Edit SuperCollider `.scd` files
- Execute them via PowerShell from WSL
- Make iterative changes and re-run

## Current Status

### ✅ Completed
1. **Created jazz fusion track**: `/mnt/c/Code/supercollider/jazz_fusion.scd`
   - Jazz Fusion + Prog Metal Drums backing track
   - Key: D minor, Tempo: 85 BPM
   - Fully self-contained with SynthDefs and patterns

2. **WSL SuperCollider installation**: Installed in WSL but has Qt5 library issues
   - WSL Version: WSL 1
   - `scsynth` works fine
   - `sclang` has broken Qt5 dependency (cannot load `libQt5Core.so.5`)
   - Not fixable without major WSL/Qt reconfiguration

### ⏳ Next Steps
1. **Install SuperCollider on Windows**
   - Download from: https://supercollider.github.io/downloads
   - OR via PowerShell: `winget install SuperCollider.SuperCollider`
   - Default install location: `C:\Program Files\SuperCollider\`

2. **Test execution from PowerShell**
   ```powershell
   & "C:\Program Files\SuperCollider\sclang.exe" "C:\Code\supercollider\jazz_fusion.scd"
   ```

3. **Workflow once installed**
   - Claude can edit: `C:\Code\supercollider\jazz_fusion.scd` (via WSL path: `/mnt/c/Code/supercollider/`)
   - Claude can run via: `powershell.exe -Command "& 'C:\Program Files\SuperCollider\sclang.exe' 'C:\Code\supercollider\jazz_fusion.scd'"`
   - User can request changes, Claude edits and re-runs

## File Locations
- **Jazz fusion track**: `/mnt/c/Code/supercollider/jazz_fusion.scd` (WSL) = `C:\Code\supercollider\jazz_fusion.scd` (Windows)
- **Run script** (WSL, not working): `/mnt/c/Code/supercollider/run_jazz_fusion.sh`
- **This notes file**: `/mnt/c/Code/supercollider/CLAUDE_SESSION_NOTES.md`

## Technical Notes
- WSL 1 has Qt5 library loading issues
- `sclang` requires Qt5 even for CLI mode (no headless build available)
- Windows native SuperCollider is the practical solution
- Audio will work from Windows, not from WSL (WSL has no audio support)

## To Stop the Track
Once running, use this in SuperCollider or add to code:
```supercollider
~chords.stop; ~pads.stop; ~bass.stop; ~kick.stop; ~snare.stop; ~hihat.stop; ~ride.stop; ~toms.stop;
```

## Quick Start for Next Session
1. Check if SuperCollider installed: `powershell.exe -Command "Test-Path 'C:\Program Files\SuperCollider\sclang.exe'"`
2. If yes, run track: `powershell.exe -Command "& 'C:\Program Files\SuperCollider\sclang.exe' 'C:\Code\supercollider\jazz_fusion.scd'"`
3. If no, remind user to install from link above

---
*Last updated: 2025-10-03*
