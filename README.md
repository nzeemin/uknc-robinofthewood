# uknc-robinofthewood

Porting Robin of the Wood game from ZX Spectrum to UKNC.

![](screenshot/gameplay.png)


### Project Status

Work in Progress.


### Code Structure

 - `ROBIN1.MAC`: system-specific code: startup, RT-11 exit, channel 2, palette, shadow buffers and stack; the only file assembled, includes all the others
 - `ROBINPP.MAC`: PPU code block (uploaded to the PPU at startup, overlaid on the `SHADOWPIX` area)
 - `ROBINCOR.MAC`: game logic (code only)
 - `ROBINVAR.MAC`: all variables and non-constant arrays (world map, object tables, guard/boar state, etc.)
 - `ROBINDAT.MAC`: misc read-only data tables (animation frame lists, scenery lists, bit-reverse table)
 - `ROBINFNT.MAC`: font glyphs (the HUD/message font)
 - `ROBINGFN.MAC`: wide-class sprite glyph font
 - `ROBININD.MAC`: HUD icons, message icons, ornaments and screen messages
 - `ROBINRBL.MAC`: room blocks
 - `ROBINRMX.MAC`: additional room elements
 - `ROBINRTP.MAC`: room type descriptors
 - `ROBINSPR.MAC`: sprite frame data, frame pointer tables and the cell-colour ramp
 - `VERSIO.MAC`: build version string


### Tools

 - [macro11](https://gitlab.com/Rhialto/macro11) cross-compiler
 - [pclink11](https://github.com/nzeemin/pclink11) cross-linker
 - [UKNCBTL utilities](https://github.com/nzeemin/ukncbtl-utils): `rt11dsk` to work with disk images

Emulators of the machine, to test the result:
 - [UKNCBTL](https://github.com/nzeemin/ukncbtl)
 - UKNCBTL CLI debugger


### Credits

Original game by Odin Computer Graphics for ZX Spectrum.

This port Co-Authored-By: Claude Sonnet 5


### See Also

 - [Robin of the Wood ZX Spectrum disassembly](https://nzeemin.github.io/skoolkit-game-revs/robinofthewood-zx/robin/)
