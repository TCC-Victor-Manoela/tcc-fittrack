FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
  ghostscript \
  texlive-publishers \
  texlive-lang-portuguese \
  texlive-latex-extra \
  texlive-fonts-recommended \
  texlive-font-utils \
  texlive-extra-utils \
  latexmk \
  make \
  python3 \
  python3-pygments \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /home/latex