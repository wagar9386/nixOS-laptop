{ pkgs }:
pkgs.stdenvNoCC.mkDerivation {
  pname = "custom-plymouth-themes";
  version = "1";
  src = ./plymouth-src;

  dontBuild = true;

  installPhase = ''
    mkdir -p $out/share/plymouth/themes

    for dir in ./*/; do
      [ -d "$dir" ] || continue
      name="$(basename "$dir")"
      mkdir -p "$out/share/plymouth/themes/$name"
      cp -r "$dir"* "$out/share/plymouth/themes/$name/"
    done

    chmod -R u+w $out/share/plymouth/themes

    find $out/share/plymouth/themes -name '*.plymouth' -exec \
      sed -i \
        -e "s@/usr/share/plymouth/themes@$out/share/plymouth/themes@g" \
        -e "s@EVANGELION_UI_PATH@$out/share/plymouth/themes/evangelion-ui@g" \
        {} +
  '';
}
