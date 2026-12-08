FROM snapshot/arch
RUN pacman --disable-sandbox --noconfirm --noprogressbar -Syy
RUN pacman --disable-sandbox --noconfirm --noprogressbar -Syu
RUN pacman --disable-sandbox --noconfirm --noprogressbar -S vim
RUN pacman --disable-sandbox --noconfirm --noprogressbar -Scc

# Remember to mark the packager for all builds in all arch images.
RUN echo 'PACKAGER="Ben Burton <bab@debian.org>"' >> /etc/makepkg.conf
