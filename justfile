# Get current user and group info
usr := `id -u`
grp := `id -g`
pwd := `pwd`

# Build the cheatsheet (A4 portrait)
tex:
    xelatex -synctex=1 -interaction=nonstopmode cheatsheet.tex

# Build the cheatsheet (A4 landscape)
tex-landscape:
    xelatex -synctex=1 -interaction=nonstopmode -jobname=cheatsheet "\def\landscapemode{1}\input{cheatsheet.tex}"

# Build using docker (recipe: tex or tex-landscape)
docker recipe='tex':
    docker run --rm -u {{usr}}:{{grp}} -v {{pwd}}:/wd -w /wd -e HOME=/wd/build texlive/texlive just {{recipe}}

# Remove build artifacts
clean:
    rm -f cheatsheet.aux cheatsheet.log cheatsheet.out cheatsheet.synctex.gz
