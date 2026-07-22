# Get current user and group info
usr := `id -u`
grp := `id -g`
pwd := `pwd`

# Build the cheatsheet
tex:
    xelatex -synctex=1 -interaction=nonstopmode cheatsheet.tex

# Build using docker
docker:
    docker run --rm -u {{usr}}:{{grp}} -v {{pwd}}:/wd -w /wd -e HOME=/wd/build texlive/texlive just tex

# Remove build artifacts
clean:
    rm -f cheatsheet.aux cheatsheet.log cheatsheet.out cheatsheet.synctex.gz
