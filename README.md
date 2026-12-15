# Yang Gao's academic website

## Preview and publish

Run these commands from the Git clone. On Windows, use RubyInstaller with Devkit (the local preview was tested with Ruby 3.3).

```sh
bundle install
bundle exec jekyll serve --config _config.yml,_config.dev.yml --port 4001
```

Open `http://127.0.0.1:4001/`. Stop the server with Ctrl+C. If the port is already in use, choose another. Restart Jekyll after changing either config file. The development config keeps assets local while canonical and social URLs continue to use the production domain.

Before publishing, run:

```sh
bundle exec jekyll build
bundle exec ruby script/check-site.rb _site
```

The check covers the main pages, content structure, paper and award references, local assets and links, and metadata. It does not fetch external links or replace browser accessibility testing. Commit and push through GitHub Desktop to the branch configured in **Settings > Pages**, then check the Pages deployment. No change to the deployment setup is required.

## Update content

- **Biography:** edit `_data/profile.yml` for the name, title, affiliation, biography paragraphs, contact information, and profile links. The `background` field supports Markdown links. The homepage and academic structured data share these fields.
- **Research:** edit `_data/research.yml`. Each topic has an ID, title, description, and an ordered `papers` list. Add the new paper under its topic. Keep each `id` unique and unchanged after publishing, since it is the address after `/#`.
- **Awards:** edit `_data/honors.yml`; entries appear in file order, grouped by year. Use `featured: true` to highlight an award. Set `paper_id` to link the timeline entry to the paper and show the honor beneath the paper. Use `kind: finalist` for a Recognition label instead of Award. Use `paper_note` to override the annotation wording.
- **Students:** edit `_data/students.yml`. Keep each student in their advising or committee section. Update `placement` for the newest position and move older roles to `previous_appointments`. Add work using `research` entries with a `paper_id`; for work not on the homepage, provide a `title` and optionally a verified `url`. Use `honor_ids` to refer to entries in `_data/honors.yml`.
- **Service:** edit `_data/service.yml`. Add roles to the appropriate section and supply `start` and `end` when known. Group conference appearances under a role's `activities` list. Maintain the two reviewing lists under Ad Hoc Reviewing. Links and additional descriptions are optional.
- **Gallery:** add the original to `images/misc/` and an entry to `_data/gallery.yml`. Provide `src`, original pixel `width` and `height`, and concise `alt` text. Optional `thumbnail` points to a smaller copy with the same aspect ratio. Use `position: left center` (or another CSS object position) to adjust the square crop for a photo. An optional `caption` appears in the gallery and the viewer. The lightbox opens the uncropped original.
- **Metadata:** page titles, descriptions, and share images live in the front matter of the pages in `_pages/`. Set the production domain in `_config.yml`. Add `sitemap: true` to any new page intended for indexing; legacy starter URLs are still served but not listed.

### Paper example

In `_data/research.yml`, this is the shape of the crowdchecking paper entry under Misinformation (abstract and media list shortened here):

```yaml
  - id: crowdchecking-community-notes
    title: "Can Crowdchecking Curb Misinformation? Evidence from Community Notes"
    authors: [Yang Gao, Maggie Mengqing Zhang, Huaxia Rui]
    title_url: https://pubsonline.informs.org/doi/full/10.1287/isre.2024.1609
    journal: Information Systems Research
    doi: 10.1287/isre.2024.1609
    year: 2026
    volume: 37
    issue: 2
    pages: "1242-1258"
    abstract: >-
      Enter the full abstract here. Omit the field to hide the Abstract control.
    media:
    - title: Outlet name
      url: https://example.com/coverage
```

For a working paper use `status: "Revise & Resubmit"` (or the actual status) rather than a publication year. When it is published, remove `status`, add the verified year and citation details, and keep the ID. `title_url` links the title to the journal or SSRN. Separate optional `paper_url` and `slides_url` fields add the Paper and Slides controls. Use `recognition` with a `label` and an `items` list for paper-specific awards.

### Linked award example

```yaml
- title: CIST 2026 Best Student Paper Award
  year: "2026"
  organization: Conference on Information Systems and Technology (CIST)
  paper_id: political-bias
```

Use an optional `url` to link an award title to its announcement. Quote years and year ranges (for example, `"2026-2027"`).

## Acknowledgments

This site is built with [Jekyll](https://jekyllrb.com/) and adapted from [AcademicPages](https://github.com/academicpages/academicpages.github.io), a fork of Michael Rose's [Minimal Mistakes](https://github.com/mmistakes/minimal-mistakes) theme. The inherited MIT copyright and permission notice are in [LICENSE](LICENSE). Third-party notices in the bundled assets remain with their source files.
