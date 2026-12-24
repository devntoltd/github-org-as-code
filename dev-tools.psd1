# Exact versions of the developer's tools, installed by tools/Install-DevTools.ps1. Dependabot does not update them; the
# weekly recurring.yml opens an issue for newer versions (tools/Invoke-DependencyUpdateCheck.ps1).
@{
    # PowerShell modules of the checks: name -> version. tools/Invoke-Coverage.ps1 and tools/Invoke-Lint.ps1 load
    # exactly these. Not read by the engine, whose runtime modules (none) are in modules.lock.psd1.
    Modules = @{
        'Pester'           = '6.3.0'
        'PSScriptAnalyzer' = '1.25.0'
    }
    # Command-line tools of the checks: command -> the version .github/workflows/ci.yml pins (a test keeps both equal),
    # the GitHub repository and tag of its release, and per platform the release file and its SHA-256, which
    # tools/Install-DevTools.ps1 checks before it extracts the file into .tools/bin. tools/Update-DevTool.ps1 checks
    # these against GitHub and raises a tool (docs/decisions/2026-11-14-dev-tools-download.md).
    Tools   = @{
        'actionlint'           = @{
            Version    = '1.7.12'
            Repository = 'rhysd/actionlint'
            Tag        = 'v1.7.12'
            Assets     = @{
                'linux-arm64' = @{ Name = 'actionlint_1.7.12_linux_arm64.tar.gz'; Sha256 = '325e971b6ba9bfa504672e29be93c24981eeb1c07576d730e9f7c8805afff0c6' }
                'linux-x64'   = @{ Name = 'actionlint_1.7.12_linux_amd64.tar.gz'; Sha256 = '8aca8db96f1b94770f1b0d72b6dddcb1ebb8123cb3712530b08cc387b349a3d8' }
                'macos-arm64' = @{ Name = 'actionlint_1.7.12_darwin_arm64.tar.gz'; Sha256 = 'aba9ced2dee8d27fecca3dc7feb1a7f9a52caefa1eb46f3271ea66b6e0e6953f' }
                'macos-x64'   = @{ Name = 'actionlint_1.7.12_darwin_amd64.tar.gz'; Sha256 = '5b44c3bc2255115c9b69e30efc0fecdf498fdb63c5d58e17084fd5f16324c644' }
                'windows-x64' = @{ Name = 'actionlint_1.7.12_windows_amd64.zip'; Sha256 = '6e7241b51e6817ea6a047693d8e6fed13b31819c9a0dd6c5a726e1592d22f6e9' }
            }
        }
        'betterleaks'          = @{
            Version    = '1.10.1'
            Repository = 'betterleaks/betterleaks'
            Tag        = 'v1.10.1'
            Assets     = @{
                'linux-arm64' = @{ Name = 'betterleaks_1.10.1_linux_arm64.tar.gz'; Sha256 = '62a63199f9f61a6b5e5a6f58f048493db20fbc8c770014f4d903a4d97886e1bf' }
                'linux-x64'   = @{ Name = 'betterleaks_1.10.1_linux_x64.tar.gz'; Sha256 = 'c174b42d7aa60caf58c0c3e555c0e4bed01fe6b0d99a412bce777b5af4ce913e' }
                'macos-arm64' = @{ Name = 'betterleaks_1.10.1_darwin_arm64.tar.gz'; Sha256 = 'ca91eb3b006f15478411f235b5e2712fb15cea74f6701ebadc2364efe0af1403' }
                'macos-x64'   = @{ Name = 'betterleaks_1.10.1_darwin_x64.tar.gz'; Sha256 = '1ae2e3885d161918d8ad2e911e205e73f0d9ffba52c85b38126586c52d355ef4' }
                'windows-x64' = @{ Name = 'betterleaks_1.10.1_windows_x64.zip'; Sha256 = '53d4b37635a999992fb8e1d79f8215279315cbb3b4139314289b69407e79143d' }
            }
        }
        'editorconfig-checker' = @{
            Version    = '4.0.2'
            Repository = 'editorconfig-checker/editorconfig-checker'
            Tag        = 'v4.0.2'
            # One macOS file for both architectures.
            Assets     = @{
                'linux-arm64' = @{ Name = 'editorconfig-checker-linux-arm64.tar.gz'; Sha256 = 'abad76da8c9950fdc2a314bcd66969172aa823e9c595fa7e3a389a91e34d025e' }
                'linux-x64'   = @{ Name = 'editorconfig-checker-linux-amd64.tar.gz'; Sha256 = '44efaef3ed14c6ab52eb87481d78e5e5c204796dccf26e2f4598a61ba17f8003' }
                'macos-arm64' = @{ Name = 'editorconfig-checker-darwin-all.tar.gz'; Sha256 = 'ff59f57717d95fc62b8e372c8051dbbb766f7d660942409a85d027b0feb2422c' }
                'macos-x64'   = @{ Name = 'editorconfig-checker-darwin-all.tar.gz'; Sha256 = 'ff59f57717d95fc62b8e372c8051dbbb766f7d660942409a85d027b0feb2422c' }
                'windows-x64' = @{ Name = 'editorconfig-checker-windows-amd64.zip'; Sha256 = '857f8f74dfc259d73dac93573e37cf3ce01150787d7b139bf839549cc6b5beb9' }
            }
        }
        'lychee'               = @{
            Version    = '0.24.2'
            Repository = 'lycheeverse/lychee'
            Tag        = 'lychee-v0.24.2'
            Assets     = @{
                'linux-arm64' = @{ Name = 'lychee-aarch64-unknown-linux-gnu.tar.gz'; Sha256 = '91a7bd65685da41b90ccb9bc867a3d649a7818042dae04ff405e55a25bddee4c' }
                'linux-x64'   = @{ Name = 'lychee-x86_64-unknown-linux-gnu.tar.gz'; Sha256 = '1f4e0ef7f6554a6ed33dd7ac144fb2e1bbed98598e7af973042fc5cd43951c9a' }
                'macos-arm64' = @{ Name = 'lychee-aarch64-apple-darwin.tar.gz'; Sha256 = 'c9d3740ea2d891854d37116c9fba840f37b6e7c89d330e7db84ac333631c4977' }
                'macos-x64'   = @{ Name = 'lychee-x86_64-apple-darwin.tar.gz'; Sha256 = '887503a9cff667d322b8d0892b40bf49976eb9507af8483220a3706cdad55978' }
                'windows-x64' = @{ Name = 'lychee-x86_64-pc-windows-msvc.zip'; Sha256 = '32975d1493ee1a975d6bb41e4fb56fe419cb442ded628bb772ba2e614acfacad' }
            }
        }
        # actionlint runs it on the run: scripts of the workflows only when it is installed, and skips them silently otherwise.
        'shellcheck'           = @{
            Version    = '0.12.0'
            Repository = 'koalaman/shellcheck'
            Tag        = 'v0.12.0'
            Assets     = @{
                'linux-arm64' = @{ Name = 'shellcheck-v0.12.0.linux.aarch64.tar.gz'; Sha256 = '67c620344c90f87fe229844d537bc45499c9e6bb93efeb136d0ccf05b6f51aed' }
                'linux-x64'   = @{ Name = 'shellcheck-v0.12.0.linux.x86_64.tar.gz'; Sha256 = '11b3672390576d2dc9d7172d52d51a90f917100b07e0f840a1a96bcc6bc9294e' }
                'macos-arm64' = @{ Name = 'shellcheck-v0.12.0.darwin.aarch64.tar.gz'; Sha256 = 'c014f7e5f766d68c9ce6f2cd322f8c2b7e531dc7ad7f008b30ec76b6d606a307' }
                'macos-x64'   = @{ Name = 'shellcheck-v0.12.0.darwin.x86_64.tar.gz'; Sha256 = '5d7d970bb3b1f4bbc085bb832931732628969873df9e13678cd0204ab540fc65' }
                'windows-x64' = @{ Name = 'shellcheck-v0.12.0.zip'; Sha256 = '42c9b96f4fe8a066c2895af28eb6ddfc95cc90ec17d0b7ddb8ced40237418507' }
            }
        }
        'zizmor'               = @{
            Version    = '1.33.1'
            Repository = 'zizmorcore/zizmor'
            Tag        = 'v1.33.1'
            Assets     = @{
                'linux-arm64' = @{ Name = 'zizmor-aarch64-unknown-linux-gnu.tar.gz'; Sha256 = 'aa487c792a7cbbe86e4f8dccd3b66de33b3b51813c090aaa0842d7ea08a3fc35' }
                'linux-x64'   = @{ Name = 'zizmor-x86_64-unknown-linux-gnu.tar.gz'; Sha256 = '3e6a301c7a820a2501915f5a9de8c0486da82bdec7965f068477538a98743d43' }
                'macos-arm64' = @{ Name = 'zizmor-aarch64-apple-darwin.tar.gz'; Sha256 = '68516d45723aac36e9c87c47d56e8418009fcb919c6ceb44514d85b9d0c1c011' }
                'macos-x64'   = @{ Name = 'zizmor-x86_64-apple-darwin.tar.gz'; Sha256 = '8b609d38243c6dd6ddd29bf93d02d886eb507383fe4735b1cde73e66e4de4f29' }
                'windows-x64' = @{ Name = 'zizmor-x86_64-pc-windows-msvc.zip'; Sha256 = 'f02ebeedf651da468b4de19d31f0609050af74e11be41dc46d82e355cf44f68b' }
            }
        }
    }
}
