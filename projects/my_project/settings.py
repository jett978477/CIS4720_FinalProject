# YOUR project's names and labels. Change only the text inside the
# quotes. projects/library_example/settings.py shows every one filled in.

SITE_NAME = "Game Collection Logger"         # the name at the top of every page
TAGLINE = "Track the games I own, what I am playing now, and how many hours I have put in."
ICON = "controller"                          # any icon name from icons.getbootstrap.com

YOUR_NAME = "Jett White"                   # <-- replace with your own name
COURSE = "CIS 4720"                          # or CIS 2020
GITHUB_URL = "https://github.com/jett978477/CIS4720_FinalProject"                 # your repository address, once you have one

# What one row on the Browse page is called, for example "recipe" and "recipes"
ITEM = "game"
ITEMS = "games"

BROWSE_TITLE = "All games"
BROWSE_INTRO = "Every game in the collection, A to Z, with the hours I have logged. Click a title to see its details and play sessions."

DETAIL_RELATED_TITLE = "Play sessions"
DETAIL_RELATED_EMPTY = "No play sessions logged yet. This one is still waiting in the backlog."

SEARCH_HINT = "Search by title, studio, platform, or genre"

REPORT_TITLE = "Games by genre"
REPORT_INTRO = "How many games I own in each genre, my average rating for it, and the total hours I have played."

ADD_TITLE = "Add a game"

# One entry for each box on the Add page, in the order they should appear.
# The name must match a placeholder in queries/add.sql (name "title" fills
# :title). The two dropdowns are filled by the SQL files named in "options".
# New games start in the backlog, so there is no box for status.
#
#   type "text"    a text box
#   type "number"  a number box
#   type "date"    a date picker, saved as YYYY-MM-DD
#   type "select"  a dropdown, filled by the query file named in "options"
ADD_FORM = [
    {"name": "title", "label": "Title", "type": "text", "required": True},
    {"name": "studio_id", "label": "Studio", "type": "select",
     "options": "queries/add_options.sql", "required": True},
    {"name": "platform_id", "label": "Platform", "type": "select",
     "options": "queries/add_platform_options.sql", "required": True},
    {"name": "genre", "label": "Genre", "type": "text"},
    {"name": "release_year", "label": "Release year", "type": "number"},
    {"name": "purchase_date", "label": "Purchase date", "type": "date"},
    {"name": "price_paid", "label": "Price paid ($)", "type": "number"},
    {"name": "rating", "label": "My rating (1 to 10)", "type": "number"},
]
