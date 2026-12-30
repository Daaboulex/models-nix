{
  lib,
  rustPlatform,
  fetchFromGitHub,
  installShellFiles,
  makeBinaryWrapper,
  versionCheckHook,
  which,
}:

let
  version = "0.14.1";
in
rustPlatform.buildRustPackage {
  pname = "models";
  inherit version;

  src = fetchFromGitHub {
    owner = "reyamira";
    repo = "models";
    rev = "v${version}";
    hash = "sha256-pnjYOeiyN13eHmU7y7HRxcOldDqry8M/3p7JEGes1Qg=";
  };

  cargoHash = "sha256-DCjX3BTrW45CTMjAo6ednQdDpPAHWqt0ReS3h4SOxVc=";

  nativeBuildInputs = [
    installShellFiles
    makeBinaryWrapper
  ];

  postInstall = ''
    wrapProgram $out/bin/models --suffix PATH : ${lib.makeBinPath [ which ]}
    installShellCompletion --cmd models \
      --bash <($out/bin/models completions bash) \
      --fish <($out/bin/models completions fish) \
      --zsh <($out/bin/models completions zsh)
  '';

  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;

  meta = with lib; {
    description = "TUI and CLI for browsing AI models, benchmarks, and coding agents";
    homepage = "https://github.com/reyamira/models";
    changelog = "https://github.com/reyamira/models/releases/tag/v${version}";
    license = licenses.mit;
    mainProgram = "models";
  };
}
