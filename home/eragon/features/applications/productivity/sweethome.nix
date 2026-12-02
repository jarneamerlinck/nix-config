{ pkgs, ... }:
let
  sweethome3d-custom-theme = pkgs.symlinkJoin {
    name = "sweethome3d-custom-theme";
    paths = [ pkgs.sweethome3d ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/sweethome3d \
        --set GTK_THEME "Adwaita:dark"
    '';
  };
in
{
  home.packages = with pkgs; [
    sweethome3d-custom-theme
    sweethome3d-furniture-editor
    sweethome3d-textures-editor
  ];
}
