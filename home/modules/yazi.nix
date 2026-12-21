{ pkgs, ... }: {
  programs.yazi = {
    enable = true;
    enableBashIntegration = true; # provides the `y` wrapper that cd's on exit
  };

  # Optional helpers yazi shells out to for previews and search.
  home.packages = with pkgs; [
    ffmpegthumbnailer # video thumbnails
    poppler-utils # PDF previews (pdftoppm)
    unar # archive previews
    jq # JSON previews
    fd # faster file finder used by yazi
    ripgrep # content search
    imagemagick # image handling / conversions
  ];
}
