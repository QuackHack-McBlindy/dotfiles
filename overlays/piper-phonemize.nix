{
 lib,
 ...
} : final: prev: {
  piper-phonemize = prev.piper-phonemize.overrideAttrs (old: {
    cmakeFlags = (old.cmakeFlags or []) ++ [
      "-DBUILD_TESTING=OFF"
    ];

  });}
