{ pkgs, ... }:

{
  # Migrated from mise.toml, which is kept only as an artifact.
  packages = with pkgs; [
    nodejs_24
    pnpm_12
    prettier
    typescript
    tailwindcss-language-server
    vscode-langservers-extracted
  ];
}
