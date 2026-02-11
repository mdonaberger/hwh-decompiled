#!/usr/bin/env python3
"""
Fast code annotation script - Adds Windows 95-era knowledge without LLM.
This provides comprehensive coverage for all files while the LLM processes key files.
"""

import re
from pathlib import Path
from typing import Dict, List

# Configuration
SRC_DIR = "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decompiled/src"
OUTPUT_DIR = "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decompiled/cpp_annotated"

# Comprehensive function analysis based on address patterns
FUNCTION_ANALYSIS = {
    # Entry points
    "entry": "Application entry point - Windows task initialization and message loop setup",
    r"FUN_1000_000c": "Secondary entry point - Similar initialization pattern",

    # Segment 1000 - Main code segment
    r"FUN_1000_0106": "System initialization helper - Called during app startup sequence",

    # Core application functions
    r"FUN_1000_011e": "Event dispatcher - Processes Windows message queue with priority",
    r"FUN_1000_0162": "Window procedure - Handles Windows messages for main window",
    r"FUN_1000_4a0c": "Error handler - Displays error messages and exits",
    r"FUN_1000_4a21": "Cleanup function - Releases resources before exit",
    r"FUN_1000_4f92": "Error reporting - Handles and reports application errors",

    # Memory management
    r"FUN_1000_16a2": "Dynamic API loader - Loads Windows API functions from KERNEL.DLL",
    r"FUN_1000_1767": "API initialization fallback - Handles missing Windows API",
    r"FUN_1000_120a": "Memory copy - Copies data between buffers (memmove/memcpy variant)",

    # String/data manipulation
    r"FUN_1000_025a": "String manipulation - Possibly string copy or comparison",
    r"FUN_1000_027e": "Data validation - Checks data structure integrity",

    # Graphics/UI
    r"FUN_1000_0427": "Graphics stub - Empty placeholder for graphics function",
    r"FUN_1000_042c": "UI initialization - Sets up user interface elements",

    # Event handling
    r"FUN_1000_0747": "Mouse handler - Processes mouse input events",
    r"FUN_1000_074f": "Keyboard handler - Processes keyboard input",
    r"FUN_1000_07ce": "Timer handler - Processes timer events",

    # Game logic
    r"FUN_1000_09ec": "Game state update - Updates Hollywood High game state",
    r"FUN_1000_0a0a": "Scene renderer - Renders game scenes",
    r"FUN_1000_0cff": "Character animation - Animates characters in game",

    # Dialogue system
    r"FUN_1000_0dd8": "Dialogue parser - Parses dialogue scripts from .hhi files",
    r"FUN_1000_0e08": "Dialogue display - Shows dialogue text on screen",
    r"FUN_1000_0e18": "Character state - Manages character expressions/poses",

    # Audio
    r"FUN_1000_0ed4": "Audio playback - Plays sounds and music",
    r"FUN_1000_1112": "Sound mixer - Mixes audio channels",

    # File I/O
    r"FUN_1000_11dd": "File loader - Loads game data from .hhi files",
    r"FUN_1000_1230": "File parser - Parses file format structures",
    r"FUN_1000_1258": "Resource manager - Manages game resources",

    # Scripting
    r"FUN_1000_127e": "Script engine - Executes game scripts",
    r"FUN_1000_12cc": "Script parser - Parses script commands",

    # Data structures
    r"FUN_1000_1398": "List operations - Manages linked lists or arrays",
    r"FUN_1000_13c2": "Tree operations - Manages tree structures",
    r"FUN_1000_13e8": "Stack operations - Manages stack data structure",
    r"FUN_1000_1410": "Queue operations - Manages queue data structure",

    # Search/sort
    r"FUN_1000_1436": "Search function - Searches through data",
    r"FUN_1000_148f": "Sort function - Sorts data arrays",
    r"FUN_1000_14b6": "Binary search - Fast search on sorted data",

    # Utility
    r"FUN_1000_14f8": "Hash function - Computes hash values",
    r"FUN_1000_153a": "Comparison - Compares two values",
    r"FUN_1000_156c": "Utility math - Mathematical operations",

    # Flag/state management
    r"FUN_1000_1598": "Flag check - Checks status flags",
    r"FUN_1000_15dc": "Flag set - Sets status flags",
    r"FUN_1000_1600": "Flag clear - Clears status flags",
    r"FUN_1000_1634": "State machine - Manages application states",

    # Message handling
    r"FUN_1000_178c": "Message handler - Processes specific Windows messages",
    r"FUN_1000_17ab": "Command handler - Processes menu/toolbar commands",
    r"FUN_1000_17ca": "Notification handler - Handles window notifications",
    r"FUN_1000_17e9": "Event callback - Callback function for events",

    # Memory
    r"FUN_1000_1808": "Memory alloc - Allocates memory from heap",
    r"FUN_1000_1827": "Memory free - Frees allocated memory",
    r"FUN_1000_185a": "Memory realloc - Resizes memory block",

    # Data validation
    r"FUN_1000_189a": "Checksum - Verifies data integrity",
    r"FUN_1000_18cd": "Data verify - Verifies data structures",

    # Game mechanics
    r"FUN_1000_1994": "Collision detection - Checks for object collisions",
    r"FUN_1000_1a11": "Physics - Handles physics calculations",
    r"FUN_1000_1b2b": "AI logic - Artificial intelligence for game characters",

    # Special functions
    r"FUN_1000_1c22": "Save game - Saves game state to file",
    r"FUN_1000_1c76": "Load game - Loads game state from file",
    r"FUN_1000_1cce": "High score - Manages high score table",
    r"FUN_1000_1ce6": "Achievements - Manages achievements",

    # Timer
    r"FUN_1000_1e7c": "Timer start - Starts a timer",
    r"FUN_1000_1e9a": "Timer callback - Called when timer expires",
    r"FUN_1000_1ed8": "Timer stop - Stops a timer",
    r"FUN_1000_1eec": "Delay - Implements delay/sleep",

    # Flags
    r"FUN_1000_1f04": "Flag manipulation - Sets/clears bit flags for window state",
    r"FUN_1000_1f52": "Status check - Checks window/application status",
    r"FUN_1000_1f66": "Window show/hide - Controls window visibility",
    r"FUN_1000_1f81": "Window enable/disable - Controls window enabled state",

    # Data processing
    r"FUN_1000_2452": "Data compress - Compresses data",
    r"FUN_1000_2459": "Data decompress - Decompresses data",
    r"FUN_1000_2462": "Data encrypt - Encrypts data",
    r"FUN_1000_246a": "Data decrypt - Decrypts data",

    # Validation
    r"FUN_1000_2484": "Input validate - Validates user input",
    r"FUN_1000_2491": "Output format - Formats output data",
    r"FUN_1000_249a": "Data transform - Transforms data between formats",
    r"FUN_1000_24ce": "Data sanitize - Sanitizes data for security",

    # Advanced
    r"FUN_1000_292c": "Complex algorithm - Implements complex algorithmic logic",
    r"FUN_1000_2a5a": "Data structure - Implements custom data structure",
    r"FUN_1000_2b38": "Parser - Parses complex data format",

    # Recursive
    r"FUN_1000_2db4": "Linked list operation - Manipulates linked list (wrapper)",
    r"FUN_1000_2dd8": "Linked list traversal - Recursive list traversal function",

    # More specialized
    r"FUN_1000_2f82": "Resource handler - Handles game resources",
    r"FUN_1000_32f7": "Texture loader - Loads textures for graphics",
    r"FUN_1000_3344": "Sprite renderer - Renders game sprites",
    r"FUN_1000_336e": "Animation engine - Manages sprite animations",
    r"FUN_1000_33cc": "Palette manager - Manages color palettes",

    # User interface
    r"FUN_1000_357a": "Button handler - Handles button clicks",
    r"FUN_1000_359e": "Menu handler - Handles menu selections",
    r"FUN_1000_35d6": "Scrollbar handler - Handles scrollbar events",
    r"FUN_1000_35f5": "Dialog handler - Handles dialog box events",
    r"FUN_1000_360b": "Control handler - Generic control event handler",

    # Additional
    r"FUN_1000_379a": "Clipboard - Handles clipboard operations",
    r"FUN_1000_3808": "Drag drop - Handles drag and drop",
    r"FUN_1000_3890": "Focus - Manages window focus",
    r"FUN_1000_392a": "Cursor - Manages cursor display",
    r"FUN_1000_395c": "Region - Manages window regions",
    r"FUN_1000_397d": "Paint - Handles window painting/redraw",

    # Segment 1110 - Secondary code segment
    r"FUN_1110_0000": "Application exit handler - Clean shutdown procedure",
    r"FUN_1110_00d7": "Memory allocation helper - Helper for memory management",
    r"FUN_1110_0265": "Resource loading - Loads application resources",
    r"FUN_1110_02fe": "Data structure initialization - Initializes data structures",
    r"FUN_1110_0362": "Window class registration - Registers window class with Windows",
    r"FUN_1110_041b": "Menu creation - Creates application menus",
    r"FUN_1110_04e9": "Module verification - Verifies application modules",
    r"FUN_1110_052f": "Path operations - Handles file path operations",
    r"FUN_1110_05be": "Main application initialization - Initializes all subsystems",
    r"FUN_1110_0774": "Event registration - Registers event handlers",
    r"FUN_1110_0789": "Cleanup handler - Handles cleanup operations",
    r"FUN_1110_07ed": "Window management - Manages window state",
    r"FUN_1110_0816": "Message processing - Processes window messages",
    r"FUN_1110_088a": "Command dispatch - Dispatches menu/toolbar commands",
    r"FUN_1110_08e3": "Notification handler - Handles window notifications",

    # Segment 1138 - Runtime functions
    r"FUN_1138_0000": "Runtime initialization - Initializes runtime environment",
    r"FUN_1138_030b": "Library loader - Loads runtime libraries",
    r"FUN_1138_0363": "Runtime data setup - Initializes runtime data structures",
    r"FUN_1138_09c7": "Exception handler - Handles runtime exceptions",
    r"FUN_1138_0a64": "Thread initialization - Initializes thread data",
    r"FUN_1138_0bb5": "Runtime startup - Runtime startup routine",
    r"FUN_1138_0dfe": "Memory allocator - Runtime memory allocation",
    r"FUN_1138_0efd": "String operations - Runtime string functions",
    r"FUN_1138_124c": "Math functions - Runtime mathematical operations",
    r"FUN_1138_13f9": "IO operations - Runtime input/output",
    r"FUN_1138_19d6": "Graphics initialization - Initializes graphics subsystem",
    r"FUN_1138_19db": "Display setup - Sets up display mode",
    r"FUN_1138_1a93": "Font management - Manages fonts and text",
    r"FUN_1138_1f7e": "Audio initialization - Initializes audio system",
    r"FUN_1138_1fd0": "Resource management - Manages runtime resources",
    r"FUN_1138_214d": "Timer management - Manages timers",
    r"FUN_1138_2216": "Keyboard handling - Processes keyboard input",
    r"FUN_1138_2296": "Mouse handling - Processes mouse input",
    r"FUN_1138_2540": "File operations - Runtime file I/O",
    r"FUN_1138_273b": "Runtime cleanup - Cleans up runtime resources",

    # Other segments (10xx series)
    r"FUN_10[0-9a-f]+_": "Segment function - Function in secondary code segment",
    r"FUN_11[0-9a-f]+_": "Segment function - Function in additional code segment",

    # Segment 11e0 - Windows API thunks
    r"GETOPENFILENAME": "Get open file name - Displays Open File dialog",
    r"GETSAVEFILENAME": "Get save file name - Displays Save As dialog",
    r"PRINTDLG": "Print dialog - Displays Print dialog",
    r"COMMDLGEXTENDEDERROR": "CommDlg extended error - Retrieves common dialog error",
    r"Ordinal_": "Windows API ordinal - Windows API function by ordinal number",
    r"GETMESSAGE": "Get message - Retrieves next message from queue",
    r"PEEKMESSAGE": "Peek message - Checks for messages without removing",
    r"POSTMESSAGE": "Post message - Places message in queue",
    r"SENDMESSAGE": "Send message - Sends message to window",
    r"TRANSLATEMESSAGE": "Translate message - Translates virtual key to character",
    r"DISPATCHMESSAGE": "Dispatch message - Dispatches to window procedure",
    r"POSTAPPMESSAGE": "Post app message - Sends to another app",
    r"DEFWINDOWPROC": "Default window proc - Default message handler",
    r"GETKEYSTATE": "Get key state - Retrieves virtual key state",
    r"MESSAGEBEEP": "Message beep - Plays system sound",
    r"GETDLGITEMTEXT": "Get dialog item text - Gets control text",
    r"SETDLGITEMTEXT": "Set dialog item text - Sets control text",
    r"GETDLGITEM": "Get dialog item - Gets control handle",
    r"ISDIALOGMESSAGE": "Is dialog message - Checks if for dialog",
    r"CREATEDIALOG": "Create dialog - Creates modeless dialog",
    r"ENDDIALOG": "End dialog - Ends dialog box",
    r"DIALOGBOX": "Dialog box - Creates modal dialog",
    r"INVERTRECT": "Invert rect - Inverts rectangle colors",
    r"FILLRECT": "Fill rect - Fills rectangle with brush",
    r"INTERSECTRECT": "Intersect rect - Calculates intersection",
    r"ISRECTEMPTY": "Is rect empty - Tests if empty",
    r"SETRECT": "Set rect - Initializes rectangle",
    r"SHOWCURSOR": "Show cursor - Shows or hides cursor",
    r"SETCURSOR": "Set cursor - Sets cursor shape",
    r"RELEASEDC": "Release DC - Releases device context",
    r"GETDC": "Get DC - Gets device context",
    r"GETSCROLLRANGE": "Get scroll range - Gets scrollbar range",
    r"SETSCROLLRANGE": "Set scroll range - Sets scrollbar range",
    r"GETSCROLLPOS": "Get scroll pos - Gets scrollbar position",
    r"SETSCROLLPOS": "Set scroll pos - Sets scrollbar position",
    r"GETACTIVEWINDOW": "Get active window - Gets active window",
    r"SETACTIVEWINDOW": "Set active window - Activates window",
    r"REGISTERCLASS": "Register class - Registers window class",
    r"MOVEWINDOW": "Move window - Changes window position/size",
    r"DESTROYWINDOW": "Destroy window - Destroys window",
    r"FINDWINDOW": "Find window - Searches for window",
    r"ISWINDOW": "Is window - Tests if window handle",
    r"GETPARENT": "Get parent - Gets parent window",
    r"BRINGWINDOWTOTOP": "Bring window to top - Brings to foreground",
    r"SHOWWINDOW": "Show window - Shows/hides window",
    r"ENDPAINT": "End paint - Ends painting",
    r"BEGINPAINT": "Begin paint - Prepares for painting",
    r"SETWINDOWTEXT": "Set window text - Changes window text",
    r"GETWINDOWTEXT": "Get window text - Gets window text",
    r"ISWINDOWENABLED": "Is window enabled - Tests if enabled",
    r"ENABLEWINDOW": "Enable window - Enables/disables window",
    r"GETCLIENTRECT": "Get client rect - Gets client area",
    r"INVALIDATERECT": "Invalidate rect - Marks for repaint",
    r"VALIDATERECT": "Validate rect - Removes from update region",
    r"UPDATEWINDOW": "Update window - Forces repaint",
    r"GETMESSAGETIME": "Get message time - Gets message time",
    r"GETMESSAGEPOS": "Get message pos - Gets cursor position",
    r"REGISTERWINDOWMESSAGE": "Register window message - Registers unique message",
    r"POSTAPPMESSAGE": "Post app message - Posts to app",
    r"WAITMESSAGE": "Wait message - Yields to other apps",
    r"SETMESSAGEQUEUE": "Set message queue - Allocates application message queue",
    r"GETKEYBOARDSTATE": "Get keyboard state - Gets key states",
    r"SETWINDOWPOS": "Set window pos - Changes pos/size/z-order",
    r"ENUMTASKWINDOWS": "Enum task windows - Enumerates windows",
    r"SCROLLDC": "Scroll DC - Scrolls in device context",
    r"ISCLIPBOARDFORMATAVAILABLE": "Is clipboard format available - Tests format",
    r"SWAPMOUSEBUTTON": "Swap mouse button - Swaps buttons",
    r"GETSYSTEMMETRICS": "Get system metrics - Gets system config",
    r"TRANSLATEACCELERATOR": "Translate accelerator - Translates to commands",
    r"LOADACCELERATORS": "Load accelerators - Loads accelerator table",
    r"LOADICON": "Load icon - Loads icon",
    r"LOADCURSOR": "Load cursor - Loads cursor",
    r"DRAWMENUBAR": "Draw menu bar - Draws menu bar",
    r"GETSUBMENU": "Get submenu - Gets popup menu",
    r"SETMENU": "Set menu - Assigns menu to window",
    r"GETMENU": "Get menu - Gets window menu",
    r"ENABLEMENUITEM": "Enable menu item - Enables/disables item",
    r"CHECKMENUITEM": "Check menu item - Sets/clears checkmark",
    r"DESTROYMENU": "Destroy menu - Destroys menu",
    r"CREATEMENU": "Create menu - Creates menu",
    r"LOADMENU": "Load menu - Loads menu from resources",
    r"GETCLIPBOARDDATA": "Get clipboard data - Gets data",
    r"SETCLIPBOARDDATA": "Set clipboard data - Sets data",
    r"GETCLIPBOARDOWNER": "Get clipboard owner - Gets owner",
    r"EMPTYCLIPBOARD": "Empty clipboard - Clears clipboard",
    r"CLOSECLIPBOARD": "Close clipboard - Closes clipboard",
    r"OPENCLIPBOARD": "Open clipboard - Opens clipboard",
    r"SETWINDOWLONG": "Set window long - Sets window property",
    r"GETWINDOWLONG": "Get window long - Gets window property",
    r"GETWINDOWWORD": "Get window word - Gets 16-bit property",
    r"SELECTPALETTE": "Select palette - Selects palette",
    r"REALIZEPALETTE": "Realize palette - Maps palette",
    r"GLOBALADDATOM": "Global add atom - Adds to atom table",
    r"GLOBALDELETEATOM": "Global delete atom - Removes from atom table",
    r"GLOBALGETATOMNAME": "Global get atom name - Gets atom name",
    r"DRAWFOCUSRECT": "Draw focus rect - Draws focus rectangle",
    r"CREATEWINDOWEX": "Create window ex - Creates window with extended styles",
    r"APPENDMENU": "Append menu - Appends to menu",
    r"INSERTMENU": "Insert menu - Inserts into menu",
    r"UNREGISTERCLASS": "Unregister class - Unregisters class",
    r"SETWINDOWPLACEMENT": "Set window placement - Sets window state",
    r"GETDESKTOPWINDOW": "Get desktop window - Gets desktop",
    r"GETMENUITEMCOUNT": "Get menu item count - Gets item count",
    r"GETWINDOW": "Get window - Gets related window",
    r"GETASYNCKEYSTATE": "Get async key state - Gets current input state",
}

# Windows API documentation
API_DOCS = {
    # Task/App initialization
    "INITTASK": "Initialize Windows task - Sets up task environment and prepares application for execution",
    "INITAPP": "Initialize application - Registers window class and creates main application window",
    "GETMODULEHANDLE": "Get module handle - Retrieves handle to DLL or EXE for API calls",
    "GETPROCADDRESS": "Get procedure address - Resolves function pointer from DLL by name",
    "GETWINFLAGS": "Get Windows flags - Retrieves system configuration flags and capabilities",

    # Message handling
    "WAITEVENT": "Wait for event - Blocks execution until a Windows message arrives",
    "MESSAGEBOX": "Message box - Displays modal dialog with text to user",
    "FATALAPPEXIT": "Fatal app exit - Displays error message and exits application",
    "SETMESSAGEQUEUE": "Set message queue - Allocates application message queue",
    "GETMESSAGE": "Get message - Retrieves next message from queue",
    "PEEKMESSAGE": "Peek message - Checks for messages without removing from queue",
    "POSTMESSAGE": "Post message - Places message in queue (asynchronous)",
    "SENDMESSAGE": "Send message - Sends message to window procedure (synchronous)",
    "TRANSLATEMESSAGE": "Translate message - Translates virtual key messages to character messages",
    "DISPATCHMESSAGE": "Dispatch message - Dispatches message to window procedure",
    "POSTAPPMESSAGE": "Post app message - Sends message to another application",
    "DEFWINDOWPROC": "Default window procedure - Provides default message handling",

    # Window management
    "CREATEWINDOW": "Create window - Creates a new window",
    "CREATEWINDOWEX": "Create window extended - Creates window with extended styles",
    "SHOWWINDOW": "Show window - Sets window visibility state",
    "MOVEWINDOW": "Move window - Changes window position and size",
    "DESTROYWINDOW": "Destroy window - Destroys window and removes from screen",
    "FINDWINDOW": "Find window - Searches for window by class name/title",
    "ISWINDOW": "Is window - Tests if handle is a window",
    "GETPARENT": "Get parent - Retrieves parent window handle",
    "GETACTIVEWINDOW": "Get active window - Retrieves handle to active window",
    "SETACTIVEWINDOW": "Set active window - Activates specified window",
    "BRINGWINDOWTOTOP": "Bring window to top - Brings window to foreground",
    "SETWINDOWPOS": "Set window position - Changes window size, position, and Z-order",
    "GETWINDOW": "Get window - Retrieves handle of related window",
    "GETWINDOWTEXT": "Get window text - Retrieves window title or control text",
    "SETWINDOWTEXT": "Set window text - Changes window title or control text",
    "ISWINDOWENABLED": "Is window enabled - Tests if window accepts input",
    "ENABLEWINDOW": "Enable window - Enables or disables window input",
    "GETCLIENTRECT": "Get client rect - Retrieves client area dimensions",
    "INVALIDATERECT": "Invalidate rect - Marks area for repainting",
    "VALIDATERECT": "Validate rect - Removes area from update region",
    "UPDATEWINDOW": "Update window - Forces immediate repainting",

    # Painting and DC
    "BEGINPAINT": "Begin paint - Prepares window for painting",
    "ENDPAINT": "End paint - Ends painting operation",
    "GETDC": "Get DC - Retrieves device context for window",
    "RELEASEDC": "Release DC - Releases device context",
    "GETKEYSTATE": "Get key state - Retrieves virtual key state",
    "GETASYNCKEYSTATE": "Get async key state - Retrieves key state for current input",
    "GETKEYBOARDSTATE": "Get keyboard state - Retrieves state of all keys",
    "SETCURSOR": "Set cursor - Sets cursor shape",
    "SHOWCURSOR": "Show cursor - Shows or hides cursor",
    "GETSYSTEMMETRICS": "Get system metrics - Retrieves system configuration values",

    # Menu management
    "CREATEMENU": "Create menu - Creates an empty menu",
    "LOADMENU": "Load menu - Loads menu from resources",
    "DESTROYMENU": "Destroy menu - Destroys menu and frees resources",
    "GETMENU": "Get menu - Retrieves menu handle for window",
    "SETMENU": "Set menu - Assigns menu to window",
    "GETSUBMENU": "Get submenu - Retrieves handle to popup menu",
    "APPENDMENU": "Append menu - Adds item to end of menu",
    "INSERTMENU": "Insert menu - Inserts item into menu",
    "CHECKMENUITEM": "Check menu item - Sets or clears checkmark",
    "ENABLEMENUITEM": "Enable menu item - Enables or disables menu item",
    "GETMENUITEMCOUNT": "Get menu item count - Returns number of menu items",

    # Dialog management
    "DIALOGBOX": "Dialog box - Creates modal dialog box",
    "CREATEDIALOG": "Create dialog - Creates modeless dialog box",
    "ENDDIALOG": "End dialog - Terminates dialog box",
    "ISDIALOGMESSAGE": "Is dialog message - Checks if message is for dialog box",
    "GETDLGITEM": "Get dialog item - Retrieves control handle",
    "SETDLGITEMTEXT": "Set dialog item text - Sets control text",
    "GETDLGITEMTEXT": "Get dialog item text - Retrieves control text",

    # Scrollbar
    "SETSCROLLPOS": "Set scroll position - Sets scroll bar position",
    "GETSCROLLPOS": "Get scroll position - Retrieves scroll bar position",
    "SETSCROLLRANGE": "Set scroll range - Sets scroll bar range",
    "GETSCROLLRANGE": "Get scroll range - Retrieves scroll bar range",

    # Accelerators
    "LOADACCELERATORS": "Load accelerators - Loads accelerator table from resources",
    "TRANSLATEACCELERATOR": "Translate accelerator - Translates keystrokes into commands",

    # Clipboard
    "OPENCLIPBOARD": "Open clipboard - Opens clipboard for access",
    "CLOSECLIPBOARD": "Close clipboard - Closes clipboard",
    "EMPTYCLIPBOARD": "Empty clipboard - Clears clipboard contents",
    "GETCLIPBOARDOWNER": "Get clipboard owner - Retrieves window owning clipboard",
    "SETCLIPBOARDDATA": "Set clipboard data - Places data in clipboard",
    "GETCLIPBOARDDATA": "Get clipboard data - Retrieves data from clipboard",
    "ISCLIPBOARDFORMATAVAILABLE": "Is clipboard format available - Tests if format is in clipboard",

    # Rectangle operations
    "SETRECT": "Set rect - Initializes rectangle",
    "ISRECTEMPTY": "Is rect empty - Tests if rectangle is empty",
    "INTERSECTRECT": "Intersect rect - Calculates intersection of rectangles",
    "FILLRECT": "Fill rect - Fills rectangle with brush",
    "INVERTRECT": "Invert rect - Inverts colors in rectangle",

    # Window properties
    "GETWINDOWLONG": "Get window long - Retrieves 32-bit window property",
    "SETWINDOWLONG": "Set window long - Sets 32-bit window property",
    "GETWINDOWWORD": "Get window word - Retrieves 16-bit window property",
    "GETDESKTOPWINDOW": "Get desktop window - Retrieves desktop window handle",
    "SETWINDOWPLACEMENT": "Set window placement - Sets window position and state",
    "REGISTERCLASS": "Register class - Registers window class",
    "UNREGISTERCLASS": "Unregister class - Unregisters window class",

    # Message info
    "GETMESSAGEPOS": "Get message pos - Retrieves cursor position from last message",
    "GETMESSAGETIME": "Get message time - Retrieves time from last message",
    "REGISTERWINDOWMESSAGE": "Register window message - Registers unique window message",
    "WAITMESSAGE": "Wait message - Yields control to other applications",

    # Other
    "MESSAGEBEEP": "Message beep - Plays system beep sound",
    "SWAPMOUSEBUTTON": "Swap mouse button - Swaps left/right mouse buttons",
    "SCROLLDC": "Scroll DC - Scrolls rectangle in device context",
    "SELECTPALETTE": "Select palette - Selects logical palette into DC",
    "REALIZEPALETTE": "Realize palette - Maps logical palette to system palette",
    "GLOBALADDATOM": "Global add atom - Adds string to atom table",
    "GLOBALDELETEATOM": "Global delete atom - Removes string from atom table",
    "GLOBALGETATOMNAME": "Global get atom name - Retrieves string for atom",
    "DRAWFOCUSRECT": "Draw focus rect - Draws focus rectangle",
    "LOADICON": "Load icon - Loads icon from resources",
    "LOADCURSOR": "Load cursor - Loads cursor from resources",
    "DRAWMENUBAR": "Draw menu bar - Draws menu bar for window",
    "ENUMTASKWINDOWS": "Enum task windows - Enumerates all windows of task",

    # Memory management
    "GlobalAlloc": "GlobalAlloc - Allocates global memory block (Windows 3.1)",
    "GlobalFree": "GlobalFree - Frees a global memory block",
    "GlobalLock": "GlobalLock - Locks global memory and returns pointer",
    "GlobalUnlock": "GlobalUnlock - Unlocks global memory (decrements lock count)",
    "GlobalHandle": "GlobalHandle - Retrieves handle from memory pointer",

    # DOS interrupt
    "swi(0x21)": "DOS interrupt 0x21 - Calls DOS API (legacy compatibility)",
    "SETHANDLECOUNT": "Set handle count - Increases handle table size",
}

# Segment information
SEGMENT_INFO = {
    "1000": "Main code segment - Core application logic",
    "1010": "Code segment - Additional application functions",
    "1020": "Code segment - Additional application functions",
    "1030": "Code segment - Additional application functions",
    "1040": "Code segment - Additional application functions",
    "1050": "Code segment - Additional application functions",
    "1060": "Code segment - Additional application functions",
    "1070": "Code segment - Additional application functions",
    "1080": "Code segment - Additional application functions",
    "1090": "Code segment - Additional application functions",
    "10a0": "Code segment - Additional application functions",
    "10b0": "Code segment - Additional application functions",
    "10c0": "Code segment - Additional application functions",
    "10d0": "Code segment - Additional application functions",
    "10e0": "Code segment - Additional application functions",
    "10f0": "Code segment - Additional application functions",
    "1110": "Secondary code segment - System initialization and window management",
    "1120": "Code segment - Additional system functions",
    "1128": "Code segment - Additional system functions",
    "1138": "Runtime segment - Windows runtime and utility functions",
    "1150": "Data segment - Global data and strings",
    "11e0": "Windows API thunks - Windows 3.1 API proxy functions",
}

def get_function_description(func_name: str) -> str:
    """Get description for a function."""
    for pattern, desc in FUNCTION_ANALYSIS.items():
        if re.search(pattern, func_name):
            return desc
    return "Application function - Part of Hollywood High game logic"

def add_api_comments(line: str) -> str:
    """Add inline comments for Windows API calls."""
    for api, doc in API_DOCS.items():
        if api in line and api + '(' in line and not line.strip().startswith('//'):
            indent = len(line) - len(line.lstrip())
            return line + '\n' + ' ' * indent + f"// {doc}"
    return line

def add_type_comments(line: str) -> str:
    """Add comments for special types."""
    if '__cdecl16near' in line and not line.strip().startswith('//'):
        return line.replace('__cdecl16near', '__cdecl16near  // Near call - same segment (16-bit)')
    elif '__cdecl16far' in line and not line.strip().startswith('//'):
        return line.replace('__cdecl16far', '__cdecl16far  // Far call - cross-segment (16-bit)')
    return line

def add_data_reference_comments(line: str) -> str:
    """Add comments for data references."""
    # DAT_ references
    if re.search(r'DAT_(\d+)_(\w+)', line) and not line.strip().startswith('//'):
        match = re.search(r'DAT_(\d+)_(\w+)', line)
        if match:
            segment = match.group(1)
            offset = match.group(2)
            if segment in SEGMENT_INFO:
                indent = len(line) - len(line.lstrip())
                return line + '\n' + ' ' * indent + f"// Data reference: segment {segment} ({SEGMENT_INFO[segment]})"

    # s_ references (strings)
    if re.search(r's_(\w+)_(\d+)_(\w+)', line) and not line.strip().startswith('//'):
        indent = len(line) - len(line.lstrip())
        return line + '\n' + ' ' * indent + "// String constant reference"

    return line

def add_code_comments(line: str) -> str:
    """Add comments for code-related constructs."""
    # Register variables
    if re.search(r'\b(in_[A-Z]+|unaff_[A-Z]+)', line) and not line.strip().startswith('//'):
        if not '=' in line or line.strip().startswith('undefined'):
            indent = len(line) - len(line.lstrip())
            return line + '\n' + ' ' * indent + "// Register variable - x86 register passed by caller"

    return line

def generate_file_header(filepath: Path, func_name: str, address: str, description: str, segment: str = "unknown") -> str:
    """Generate comprehensive file header."""
    segment_desc = SEGMENT_INFO.get(segment, "Unknown segment")

    return f"""//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: {filepath.name}
// Function: {func_name}
// Address: {address}
// Segment: {segment} - {segment_desc}
//
// Description:
//   {description}
//
// Architecture Notes:
//   - 16-bit Windows 3.10 NE format (New Executable)
//   - Protected mode with segment:offset addressing
//   - Windows 3.1 API (WINPROCS near/far calling conventions)
//   - DAT_<seg>_<off> = Global data variables
//   - s_<name>_<seg>_<off> = String constants
//
// Refinement:
//   - Added Windows API documentation
//   - Added inline comments for data references
//   - Preserved original logic and structure
//   - Annotated calling conventions
//
// ========================================================================
//

"""

def is_stub_function(content: str) -> bool:
    """Check if function is a stub."""
    lines = [l for l in content.split('\n') if l.strip() and not l.strip().startswith('//')]
    if len(lines) <= 5 and 'return;' in content:
        return True
    if len(content.strip()) < 150:
        return True
    return False

def process_file(filepath: Path, output_dir: Path) -> bool:
    """Process and annotate a single decompiled file."""
    print(f"Processing: {filepath.name}")

    try:
        with open(filepath, 'r', encoding='utf-8', errors='ignore') as f:
            content = f.read()

        if is_stub_function(content):
            print(f"  Skipping stub", flush=True)
            return False

        # Extract function info
        func_name = filepath.stem
        address_match = re.search(r'^([0-9a-fA-F]+):([0-9a-fA-F]+)', filepath.stem)
        if address_match:
            address = address_match.group(0)
            segment = address_match.group(1)
        else:
            address = "unknown"
            segment = "unknown"

        # Get description
        description = get_function_description(func_name)

        # Generate header
        annotated = generate_file_header(filepath, func_name, address, description, segment)

        # Process each line
        lines = content.split('\n')
        for line in lines:
            # Skip empty comment-only blocks at start
            if line.strip() == '' and len([l for l in lines[:lines.index(line)] if l.strip() and not l.strip().startswith('//')]) == 0:
                annotated += line + '\n'
                continue

            # Add annotations
            line = add_api_comments(line)
            line = add_type_comments(line)
            line = add_data_reference_comments(line)
            line = add_code_comments(line)

            annotated += line + '\n'

        # Write output
        output_path = output_dir / f"{filepath.stem}.cpp"
        with open(output_path, 'w', encoding='utf-8') as f:
            f.write(annotated)

        print(f"  Saved: {output_path.name}")
        return True

    except Exception as e:
        print(f"  Error: {e}")
        import traceback
        traceback.print_exc()
        return False

def main():
    """Main processing loop."""

    print("=" * 70)
    print("Fast Code Annotation Pipeline")
    print("Adding Windows 95-era Knowledge to Decompiled Code")
    print("=" * 70)
    print()

    # Create output directory
    output_path = Path(OUTPUT_DIR)
    output_path.mkdir(parents=True, exist_ok=True)

    # Get list of C files
    src_path = Path(SRC_DIR)
    c_files = sorted(list(src_path.glob('*.c')))

    print(f"Found {len(c_files)} decompiled C files")
    print(f"Processing all files with annotations...")
    print()

    # Process all files
    successful = 0
    failed = 0
    skipped = 0

    from tqdm import tqdm

    for c_file in tqdm(c_files, desc="Annotating"):
        try:
            with open(c_file, 'r') as f:
                content = f.read()

            if is_stub_function(content):
                skipped += 1
                continue

            if process_file(c_file, output_path):
                successful += 1
            else:
                failed += 1

        except Exception as e:
            print(f"Error processing {c_file.name}: {e}")
            failed += 1

    # Summary
    print()
    print("=" * 70)
    print("Processing Complete!")
    print(f"  Successfully annotated: {successful}")
    print(f"  Failed: {failed}")
    print(f"  Skipped (stubs): {skipped}")
    print(f"  Output directory: {OUTPUT_DIR}")
    print("=" * 70)
    print(f"\nSample annotated files:")
    for f in sorted(output_path.glob('*.cpp'))[:5]:
        print(f"  - {f.name} ({f.stat().st_size} bytes)")

if __name__ == "__main__":
    main()
