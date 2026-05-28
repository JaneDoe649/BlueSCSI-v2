FROM nixos/nix:latest
WORKDIR /workdir
COPY flake.* .
RUN echo "experimental-features = nix-command flakes" >> /etc/nix/nix.conf
RUN cd /workdir 
RUN nix develop 
CMD ["/bin/sh"]    
