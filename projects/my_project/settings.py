# YOUR project's names and labels. Fill these in during Part 4, Step 2 of
# the guide (docs/04-write-your-sql.md). Change only the text inside the
# quotes. projects/library_example/settings.py shows every one filled in.

SITE_NAME = "Trail Log"
TAGLINE = "A log of the trails I have hiked, with ratings and times."
ICON = "compass"                             # any icon name from icons.getbootstrap.com

YOUR_NAME = "Your Real Name"
COURSE = "CIS 4720"
GITHUB_URL = "https://github.com/jett978477/CIS4720_FinalProject"

ITEM = "trail"
ITEMS = "trails"

BROWSE_TITLE = "All trails"
BROWSE_INTRO = "Every trail, A to Z. Click one to see its details and hike history."

DETAIL_RELATED_TITLE = "Hikes"
DETAIL_RELATED_EMPTY = "This trail has not been hiked yet."

SEARCH_HINT = "Search by trail or region"

REPORT_TITLE = "Ratings by difficulty"
REPORT_INTRO = "How many hikes and what average rating each difficulty level gets."

ADD_TITLE = "Add a trail"

# One entry for each box on the Add page, in the order they should appear.
# The name must match a placeholder in queries/add.sql (name "title" fills
# :title). Leave this list empty until you reach Step 11 of Part 4.
#
#   type "text"    a text box
#   type "number"  a number box
#   type "date"    a date picker, saved as YYYY-MM-DD
#   type "select"  a dropdown, filled by the query file named in "options"
#
# Example, from the library:
#   ADD_FORM = [
#       {"name": "title", "label": "Title", "type": "text", "required": True},
#       {"name": "author_id", "label": "Author", "type": "select",
#        "options": "queries/add_options.sql", "required": True},
#       {"name": "pages", "label": "Pages", "type": "number"},
#   ]
# settings.py
ADD_FORM = [
    {"name": "name", "label": "Trail name", "type": "text", "required": True},
    {"name": "region_id", "label": "Region", "type": "select",
     "options": "queries/add_options.sql", "required": True},
    {"name": "length_miles", "label": "Length (miles)", "type": "number", "required": True},
    {"name": "difficulty", "label": "Difficulty", "type": "text", "required": True},
]
