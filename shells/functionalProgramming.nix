# My nix shell for functional programming (Just Haskell for now).
# If errors relating to QuickCheck arise, remember to Cabal install --lib QuickCheck once in the shell.
{ pkgs ? import <nixpkgs> {} }:
  pkgs.mkShell {
    nativeBuildInputs = with pkgs.buildPackages; [
      haskell.compiler.native-bignum.ghcHEAD 	# GHC
      haskellPackages.cabal-install		# Haskell build tool
      haskellPackages.QuickCheck		# QuickCheck
      stack					# Stacl Haskell tool
    ];
}
