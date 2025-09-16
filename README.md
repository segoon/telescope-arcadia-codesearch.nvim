# Quickstart

## Installation

If you use vim-plug, write the following into your `init.lua` config file:

```lua
plug('segoon/telescope-arcadia-codesearch.nvim')
...
vim.call('plug#end')

require'telescope'.load_extension('arcadia_cs')
```

## Usage

Search using `ya grep --remote` in local directory:

```vim
:Telescope arcadia_cs
```

or in Arcadia root:

```vim
:Telescope arcadia_cs root=1
```
