{
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    vale
    vale-ls
  ];
}
