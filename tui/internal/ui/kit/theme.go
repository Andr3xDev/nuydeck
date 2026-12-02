// Package kit is the UI framework shared by the shell and the screens: theme, key bindings, boxes, lists, tables, popups and scrolling.
// It knows nothing about the shell or the domain packages.
package kit

import (
	"image/color"

	"charm.land/lipgloss/v2"
)

const variantZenit = "zenit"

// palette is the subset of Nuytek tokens the TUI uses.
type palette struct {
	dark          bool
	border        color.Color
	textMuted     color.Color
	textSecondary color.Color
	textPrimary   color.Color
	onAccent      color.Color
	accent        color.Color
	warning       color.Color
	failure       color.Color
	success       color.Color
}

// Values from the Nuytek DS tokens (nadir theme); onAccent is on-fill, success is accent-secondary.
var nadir = palette{
	dark:          true,
	border:        lipgloss.Color("#393939"),
	textMuted:     lipgloss.Color("#869B94"),
	textSecondary: lipgloss.Color("#ADBEB8"),
	textPrimary:   lipgloss.Color("#E7EFEC"),
	onAccent:      lipgloss.Color("#121212"),
	accent:        lipgloss.Color("#5AE2DD"),
	warning:       lipgloss.Color("#E18E22"),
	failure:       lipgloss.Color("#FA777E"),
	success:       lipgloss.Color("#65CBA0"),
}

// Values from the Nuytek DS tokens (zenit theme); onAccent is the surface token (light text on the deep accent), success is accent-secondary.
var zenit = palette{
	dark:          false,
	border:        lipgloss.Color("#C8C8C8"),
	textMuted:     lipgloss.Color("#556761"),
	textSecondary: lipgloss.Color("#2F3B37"),
	textPrimary:   lipgloss.Color("#14211D"),
	onAccent:      lipgloss.Color("#F7F7F7"),
	accent:        lipgloss.Color("#006561"),
	warning:       lipgloss.Color("#854F01"),
	failure:       lipgloss.Color("#A82B3B"),
	success:       lipgloss.Color("#15563C"),
}

// Theme is the styles every screen renders with; its zero value renders unstyled.
type Theme struct {
	Dark bool

	Plain, Secondary, Muted, Title lipgloss.Style
	Accent, OnAccent, Selected     lipgloss.Style
	Section                        lipgloss.Style
	Border, BorderFocus            lipgloss.Style
	OK, Warning, Err, Badge        lipgloss.Style

	// PanelHasFocus reports whether the content panel holds focus; nil means always, as for popups and a zero theme.
	// Theme values must not be compared with ==: a func field makes that a compile error.
	PanelHasFocus func() bool
}

// PanelFocused reports whether the panel has focus; a theme without PanelHasFocus is always focused.
func (t Theme) PanelFocused() bool { return t.PanelHasFocus == nil || t.PanelHasFocus() }

func newTheme(p palette) Theme {
	fg := func(c color.Color) lipgloss.Style { return lipgloss.NewStyle().Foreground(c) }
	return Theme{
		Dark:        p.dark,
		Plain:       fg(p.textPrimary),
		Secondary:   fg(p.textSecondary),
		Muted:       fg(p.textMuted),
		Title:       lipgloss.NewStyle().Bold(true),
		Accent:      fg(p.accent),
		OnAccent:    fg(p.onAccent).Background(p.accent),
		Selected:    fg(p.onAccent).Background(p.accent).Bold(true),
		Section:     fg(p.accent).Bold(true),
		Border:      fg(p.border),
		BorderFocus: fg(p.accent),
		OK:          fg(p.success),
		Warning:     fg(p.warning),
		Err:         fg(p.failure),
		Badge:       fg(p.onAccent).Background(p.warning).Bold(true).Padding(0, 1),
	}
}

// BorderFor is the border style for a focused or unfocused box.
func (t Theme) BorderFor(focused bool) lipgloss.Style {
	if focused {
		return t.BorderFocus
	}
	return t.Border
}

// ForVariant returns Zenit for "zenit" and Nadir for anything else, so a
// missing or invalid variant never surfaces as an error.
func ForVariant(variant string) Theme {
	if variant == variantZenit {
		return newTheme(zenit)
	}
	return newTheme(nadir)
}
