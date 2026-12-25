import sublime
import sublime_plugin


class ColumnClickCommand(sublime_plugin.TextCommand):
    """Column selection from the cursor to the clicked point, like VS Code."""

    # Anchor and resulting selection of the previous column click, so that
    # consecutive clicks keep growing/shrinking from the same starting point.
    last_anchor = None
    last_selection = None

    def want_event(self):
        return True

    def run(self, edit, event):
        view = self.view
        if not len(view.sel()):
            return

        if self.last_selection == self.current_selection():
            anchor = self.last_anchor
        else:
            anchor = view.sel()[0].a

        position = (event["x"], event["y"])
        click = view.window_to_text(position)

        x1 = view.text_to_layout(anchor)[0]
        x2 = view.window_to_layout(position)[0]

        row1 = view.rowcol(anchor)[0]
        row2 = view.rowcol(click)[0]

        regions = []
        for row in range(min(row1, row2), max(row1, row2) + 1):
            y = view.text_to_layout(view.text_point(row, 0))[1]
            a = view.layout_to_text((x1, y))
            b = view.layout_to_text((x2, y))
            regions.append(sublime.Region(a, b))

        view.sel().clear()
        view.sel().add_all(regions)

        self.last_anchor = anchor
        self.last_selection = self.current_selection()

    def current_selection(self):
        return [(region.a, region.b) for region in self.view.sel()]
