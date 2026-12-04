{
  pkgs,
  self,
  ...
}: let
  src = self.inputs.downmix-renderer;

  downmix-renderer =
    pkgs.runCommand "downmix-renderer-${src.shortRev}"
    {nativeBuildInputs = [pkgs.unzip];}
    ''
      mkdir -p $out/Applications
      unzip -q "${src}/Downmix Renderer.zip" -x '*/._*' -d $out/Applications
    '';
in {
  environment.systemPackages = [downmix-renderer];
}
