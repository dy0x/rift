# Rift

Rift is a tiling window manager for macOS. This glossary fixes the words used for its layouts and window commands.

## Master-stack layout

**Master region**:
The area of a master-stack layout that holds the first `master_count` tiled windows.
_Avoid_: master area, master pane, main area

**Stack region**:
The area of a master-stack layout that holds every tiled window not in the master region.
_Avoid_: stack area, side area, slave area

**Slot**:
One tiled position in a region. A tabbed group occupies one slot.
_Avoid_: cell, tile

**Slot order**:
The single ordering of a layout's slots: master region first, then stack region, whatever side the master region is on.
_Avoid_: combined order, window order, tree order

**Swap**:
Exchanging the focused window with one neighbour in slot order, leaving every other window where it is.
_Avoid_: move, rotate

**Rotate**:
Shifting every window one slot along slot order at once.
_Avoid_: cycle, swap

## Windows and focus

**Tiled window**:
A window that occupies a slot in the workspace's layout.
_Avoid_: managed window, layout window

**Floating window**:
A window on the workspace that has a free frame and no slot.
_Avoid_: unmanaged window, popup

**Focus order**:
The order window cycling steps through: every tiled window in layout order, optionally followed by the workspace's floating windows, wrapping at both ends.
_Avoid_: window order, cycle order
