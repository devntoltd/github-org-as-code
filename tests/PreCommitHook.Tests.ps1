# Runs .githooks/pre-commit by git, as a commit does, in a repository of its own with fake Betterleaks commands: one
# pinned in .tools/bin, one elsewhere on PATH.
Describe '.githooks/pre-commit' {
    BeforeAll {
        $root = Split-Path -Path $PSScriptRoot -Parent

        function Write-FakeCommand {
            # A command that prints which one it is.
            param([string]$Directory, [string]$Text)

            New-Item -ItemType Directory -Path $Directory -Force | Out-Null
            $file = Join-Path -Path $Directory -ChildPath 'betterleaks'
            [System.IO.File]::WriteAllText($file, "#!/bin/sh`necho '$Text'`n")
            if (-not $IsWindows) {
                chmod +x $file
            }
        }

        $repository = Join-Path -Path $TestDrive -ChildPath 'repository'
        git init -q $repository
        $hooks = Join-Path -Path $repository -ChildPath '.githooks'
        New-Item -ItemType Directory -Path $hooks | Out-Null
        Copy-Item -Path (Join-Path -Path $root -ChildPath '.githooks/pre-commit') -Destination $hooks
        git -C $repository config --local core.hooksPath .githooks

        $other = Join-Path -Path $TestDrive -ChildPath 'other'
        Write-FakeCommand -Directory $other -Text 'other betterleaks'
        Write-FakeCommand -Directory (Join-Path -Path $repository -ChildPath '.tools/bin') -Text 'pinned betterleaks'
    }

    BeforeEach {
        $script:path = $env:PATH
        $script:pwdVariable = $env:PWD
        $env:PATH = $other + [System.IO.Path]::PathSeparator + $env:PATH
        Push-Location -Path $repository
    }

    AfterEach {
        Pop-Location
        $env:PATH = $path
        $env:PWD = $pwdVariable
    }

    It 'runs the Betterleaks of .tools/bin before another one on PATH' {
        $env:PWD = $null

        git hook run pre-commit 2>&1 | Should -Be 'pinned betterleaks'
    }

    # git-bash gives a program it starts, so git and its hooks, PWD as C:/..., whose colon splits PATH.
    It 'does so when PWD is the path git-bash passes on' {
        $env:PWD = $repository.Replace('\', '/')

        git hook run pre-commit 2>&1 | Should -Be 'pinned betterleaks'
    }
}
