{
  lib,
  ...
} : final: prev: let
  pyopenjtalkFix = pyprev: {
    pyopenjtalk-plus = pyprev.pyopenjtalk-plus.overridePythonAttrs (old: {
      disabledTests = (old.disabledTests or []) ++ [
        "test_run_njd_from_mecab_invalid_input_should_not_break_next_call"
      ];
    });
  };

  patchedPython313 = prev.python313.override {
    packageOverrides = pyfinal: pyprev:
      (pyopenjtalkFix pyprev) // {
        nanoemoji = pyprev.nanoemoji.overrideAttrs (old: {
          src = old.src.overrideAttrs (_: {
            hash = "sha256-FysyKC01XBnRiur5RR9fcsTxQqE8x0JJHSoe3q6JtKc=";
          });
        });
      };
  };

  patchedPython314 = (prev.python314.override {
    packageOverrides = pyfinal: pyprev:
      pyopenjtalkFix pyprev;
  }).overrideAttrs (old: {
    passthru = old.passthru // {
      doc = null;
    };
  });
in {
  python313 = patchedPython313;
  python314 = patchedPython314;
  python313Packages = patchedPython313.pkgs;
  python314Packages = patchedPython314.pkgs;

}
