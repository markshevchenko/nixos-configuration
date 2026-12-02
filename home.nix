{ unstablePkgs, ... }:
{
  home-manager.useGlobalPkgs = true;
  home-manager.extraSpecialArgs = { inherit unstablePkgs; };
  home-manager.users.mark = import ./home;
}
