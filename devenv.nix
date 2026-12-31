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

  # Formats staged files on commit. If a file changes, the commit stops so it can be staged again.
  git-hooks.hooks.prettier.enable = true;
}
