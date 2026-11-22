{
  lib,
  stdenvNoCC,
  jq,
  pandoc,
  tailwindcss_3,
}:

stdenvNoCC.mkDerivation {
  pname = "homepage";
  version = "1.0.0";

  # Only inputs of the Makefile, so editing docs or the flake does not
  # trigger a rebuild.
  src = lib.fileset.toSource {
    root = ../.;
    fileset = lib.fileset.unions [
      ../Makefile
      ../input.css
      ../tailwind.config.js
      ../templates
      ../posts
      ../index.html
      ../category.html
      ../404.html
      ../js
      ../data
      ../images
      ../.well-known
    ];
  };

  strictDeps = true;
  __structuredAttrs = true;
  enableParallelBuilding = true;

  nativeBuildInputs = [
    jq
    pandoc
    # tailwind.config.js uses the v3 format.
    tailwindcss_3
  ];

  installFlags = [ "PREFIX=${placeholder "out"}" ];

  meta = {
    description = "Ruben Beck's homepage and blog";
    homepage = "https://ubbabeck.com";
    platforms = lib.platforms.all;
  };
}
