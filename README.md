# EdinburghNLP Jekyll template (2026)

Install the Ruby dependencies with `bundle install`, then preview with `bundle exec jekyll serve`. Run `bundle exec jekyll build` to generate the static site in `_site/`.

- `index.md` contains the About page. Add the original group photo at `assets/group.jpg`, or change `group_photo` to match its filename.
- `people/index.md` contains the directory in YAML front matter, grouped as Faculty, Research staff, Students and Alumni. Portrait paths use the first initial followed by the surname in lowercase, with a numeric suffix for filename collisions. With network access, run `ruby scripts/download-portraits.rb` to copy the indexed image URLs to `people/img/`. The layout uses those local files when available and otherwise uses the original image URLs. Entries without a source image use initials. The local directory includes the original source portraits and placeholders, plus a labelled portrait of Adam Lopez from a coauthor’s presentation. See `portrait-download-report.csv` for each entry.
- `publications.md` is the source bibliography. It lists published faculty articles and proceedings papers by publication year, starting in 2015.
- `_includes/footer.html` contains the Related Groups and university links and statements. These were recovered from the original footer in the Safari archive.
