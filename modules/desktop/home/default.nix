{ ... }: 
{
  imports = [
    ./starship.nix
    ./kitty.nix
    ./wofi.nix
    ./quickshell/default.nix
    ./fastfetch/default.nix
    ./hypr/default.nix
  ];
}
