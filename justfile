# CLI helpers.

# Help
help:
    @just -l

# Run all pre-commit checks
all-checks:
   pre-commit run --all-files

# Setup pre-commit
setup:
  pre-commit install --install-hooks # uninstall: `pre-commit uninstall`

# Remove pre-commit
teardown:
  pre-commit uninstall

# install dependencies
install:
   bundle install

# install linters
install-linters:
   npm install -g markdownlint-cli
   npm install -g prettier

# create search index
search-index:
   bundle exec just-the-docs rake search:init

# build pages
build:
   bundle exec jekyll build

# serve pages
serve:
   bundle exec jekyll serve --livereload

# clean jekyll deployment
clean: 
   bundle clean --force

md := `git ls-files '*.md'`

# Lint markdown
lint-markdown:
  #prettier ./**/*.md --write --print-width 80 --prose-wrap always --no-color
  for x in "{{md}}"; do markdownlint --fix $x; done
