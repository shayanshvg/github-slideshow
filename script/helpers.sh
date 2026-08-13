#!/bin/sh
#
# Shared helpers for the scripts in this directory. Source it with:
#
#   . "$(dirname "$0")/helpers.sh"

grn=$(printf '\033[1;32m')
end=$(printf '\033[0m')

# Print a highlighted section heading.
heading() {
  printf "\n%s# %s\n--------------------------------------------------%s\n" "$grn" "$1" "$end"
}

# Build the Jekyll site with the given baseurl.
jekyll_build() {
  bundle exec jekyll build --baseurl "$1"
}
