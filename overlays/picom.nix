self: super: {
  picom-r0 = super.picom.overrideAttrs (old: {
    src = super.fetchFromGitHub {
      owner = "r0-zero";
      repo = "picom";
      rev = "master";
      sha256 = "FmORxY7SLFnAmtQyC82sK36RoUBa94rJ7BsDXjXUCXk=";    
      };

    # Add asciidoc to nativeBuildInputs to satisfy the a2x dependency
    nativeBuildInputs = old.nativeBuildInputs ++ [ 
      super.meson 
      super.ninja 
      super.pkg-config 
      super.asciidoc 
    ];
	doInstallCheck = false;
  });
}
