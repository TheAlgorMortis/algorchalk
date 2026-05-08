return {
	ui = {
		-- Main editor background. Use "NONE" for transparency.
		bg = "NONE",
		-- Foreground for regular body text and most identifiers.
		fg = "#FFFF00",
		-- Secondary foreground for less important text, separators, and subtle UI.
		muted = "#00aa00",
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
		accent = "#4361a8",
		-- Background used for full-line comment headings or banner comments.
		comment_heading_background = "#2b1738",
		-- Invisible/end-of-buffer filler or very low emphasis whitespace.
		ghost = "#11151d",
	},

	syntax = {
		-- Regular comments and doc comments.
		comment = "#ff49f9",
		-- Documentation comments and docstrings when you want them distinct from comments.
		docstring = "#9A6BFF",
		-- Documentation tags such as `@param`, `@return`, or XML doc tag markers.
		doc_tag = "#9ABBEE",
		-- Parameter names or tag payload identifiers inside documentation comments.
		doc_param = "#CAA0FF",
		-- String literals and text-like quoted values.
		string = "#4FFF00",
		-- Escapes, regex pieces, and punctuation inside strings when you want more contrast.
		string_special = "#d7ff87",
		-- Numeric literals including integers and floats.
		number = "#4FFF00",
		-- Booleans and language constants such as true/false/null-ish values.
		boolean = "#ff9900",
		-- Primary keyword color for control flow and declarations.
		keyword = "#ff9900",
		-- Operators and symbolic language glue such as =, +, ->, ::, etc.
		operator = "#ff9900",
		-- Function and method names.
		func = "#ff5500",
		-- Type names, constructors, classes, interfaces, and typedef-like entities.
		type = "#ff9900",
		-- Constants, enum members, and immutable named values.
		constant = "#FFFF00",
		-- Variable-like identifiers when they need a dedicated color distinct from `fg`.
		identifier = "#FFFF00",
		-- Delimiters, braces, commas, semicolons, and general punctuation.
		punctuation = "#00DDDD",
		-- Matched delimiters such as the bracket under the cursor and its paired match.
		punctuation_matched = "#FF0000",
		-- Special tokens, builtin magic values, decorators, macros, and odd syntax cases.
		special = "#FF9900",
		-- Preprocessor directives, includes, and compiler-facing annotations.
		preproc = "#ff4500",
		-- Tags and markup delimiters used in HTML/XML/JSX/TSX-style languages.
		tag = "#ff6188",
		-- Attribute names and tag properties in markup languages.
		attribute = "#fc9867",
	},

	diagnostic = {
		-- Fatal or error-level diagnostics. ERROR:
		error = "#ff6188",
		-- Warning-level diagnostics. WARN:
		warn = "#ff0000",
		-- Informational diagnostics and notes. TODO:
		info = "#125fff",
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
		heading = "#FF9900",
		-- Inline links and URLs.
		link = "#78dce8",
		-- Raw/code blocks inside prose formats.
		code = "#a6e22e",
		-- Quotes, muted prose fragments, and low-emphasis markdown structure.
		quote = "#4FFF00",
		-- List bullets, checklist markers, and structural punctuation in markup.
		list = "#ab9df2",
		-- Foreground override for LaTeX prose/body text.
		latex_fg = "#ffd866",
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
