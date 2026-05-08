return {
	ui = {
		-- Main editor background. Use "NONE" for transparency.
		bg = "NONE",
		-- Foreground for regular body text and most identifiers.
		fg = "#f8f8f2",
		-- Secondary foreground for less important text, separators, and subtle UI.
		muted = "#7f8c98",
		-- Background used for floating windows, popups, and menus.
		panel = "#151922",
		-- Slightly elevated background for cursorline, selection surfaces, and active UI.
		surface = "#1d2230",
		-- Border and separator color for windows, menus, and structural UI lines.
		border = "#3c5166",
		-- Selection background for visual mode and menu selection.
		selection = "#2a3550",
		-- Search match background. Should stand out clearly without washing out text.
		search = "#4361a8",
		-- Current-line number or focal accent for active UI elements.
		accent = "#ffd866",
		-- Invisible/end-of-buffer filler or very low emphasis whitespace.
		ghost = "#11151d",
	},

	syntax = {
		-- Regular comments and doc comments.
		comment = "#7f8c98",
		-- String literals and text-like quoted values.
		string = "#a6e22e",
		-- Escapes, regex pieces, and punctuation inside strings when you want more contrast.
		string_special = "#d7ff87",
		-- Numeric literals including integers and floats.
		number = "#ffb454",
		-- Booleans and language constants such as true/false/null-ish values.
		boolean = "#7fe7c7",
		-- Primary keyword color for control flow and declarations.
		keyword = "#ffb454",
		-- Operators and symbolic language glue such as =, +, ->, ::, etc.
		operator = "#ffb454",
		-- Function and method names.
		func = "#ffd866",
		-- Type names, constructors, classes, interfaces, and typedef-like entities.
		type = "#ff7f50",
		-- Constants, enum members, and immutable named values.
		constant = "#f8f8f2",
		-- Variable-like identifiers when they need a dedicated color distinct from `fg`.
		identifier = "#f8f8f2",
		-- Delimiters, braces, commas, semicolons, and general punctuation.
		punctuation = "#78dce8",
		-- Special tokens, builtin magic values, decorators, macros, and odd syntax cases.
		special = "#ab9df2",
		-- Preprocessor directives, includes, and compiler-facing annotations.
		preproc = "#ab9df2",
		-- Tags and markup delimiters used in HTML/XML/JSX/TSX-style languages.
		tag = "#ff6188",
		-- Attribute names and tag properties in markup languages.
		attribute = "#fc9867",
	},

	diagnostic = {
		-- Fatal or error-level diagnostics. ERROR:
		error = "#ff6188",
		-- Warning-level diagnostics. WARN:
		warn = "#ffb454",
		-- Informational diagnostics and notes. TODO:
		info = "#78dce8",
		-- Hint-level diagnostics with lower urgency. NOTE:
		hint = "#a9dc76",
		-- Successful or valid-state diagnostics when plugins expose them.
		ok = "#a9dc76",
	},

	diff = {
		-- Added lines or inserted text in diff views.
		add = "#a9dc76",
		-- Modified lines or changed text in diff views.
		change = "#78dce8",
		-- Deleted lines or removed text in diff views.
		delete = "#ff6188",
		-- Extra emphasis for the currently focused changed region.
		text = "#ffd866",
	},

	git = {
		-- Git additions in signs, hunks, and lightweight source control UI.
		add = "#a9dc76",
		-- Git modifications in signs, hunks, and lightweight source control UI.
		change = "#78dce8",
		-- Git deletions in signs, hunks, and lightweight source control UI.
		delete = "#ff6188",
		-- Inline blame text or metadata that should stay visible but unobtrusive.
		blame = "#7f8c98",
	},

	markup = {
		-- Headings, titles, and large document anchors.
		heading = "#ffd866",
		-- Inline links and URLs.
		link = "#78dce8",
		-- Raw/code blocks inside prose formats.
		code = "#a6e22e",
		-- Quotes, muted prose fragments, and low-emphasis markdown structure.
		quote = "#7f8c98",
		-- List bullets, checklist markers, and structural punctuation in markup.
		list = "#ab9df2",
	},

	terminal = {
		-- ANSI black.
		black = "#1b1f27",
		-- ANSI red.
		red = "#ff6188",
		-- ANSI green.
		green = "#a9dc76",
		-- ANSI yellow.
		yellow = "#ffd866",
		-- ANSI blue.
		blue = "#78dce8",
		-- ANSI magenta.
		magenta = "#ab9df2",
		-- ANSI cyan.
		cyan = "#78dce8",
		-- ANSI white.
		white = "#f8f8f2",
		-- Bright black / grey.
		bright_black = "#727b86",
		-- Bright red.
		bright_red = "#ff7a9a",
		-- Bright green.
		bright_green = "#b8e986",
		-- Bright yellow.
		bright_yellow = "#ffe08a",
		-- Bright blue.
		bright_blue = "#8be9fd",
		-- Bright magenta.
		bright_magenta = "#c4a7ff",
		-- Bright cyan.
		bright_cyan = "#8be9fd",
		-- Bright white.
		bright_white = "#ffffff",
	},
}
