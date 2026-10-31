# PRAXO-CORE Lua Core

PRAXO-CORE is an embeddable, MIT-licensed agent framework. This rock is its
native Lua Core: an agent loop with tool registration and dispatch, policy
hooks, typed events, memory, checkpoints, context budgets, middleware, JSON
Schema validation, and plugin manifest parsing.

This repository is the LuaRocks publication split of
[`axisvela/praxo-core`](https://github.com/axisvela/praxo-core). The source of
truth and conformance vectors remain in the main repository.

- `SPEC_VERSION`: `0.2.0`
- Core version: `0.1.0`
- Rock revision: `0.1.0-2`
- License: MIT
- Dependencies: Lua standard library only

## Install

```bash
luarocks install praxo-core
```

## Quickstart

```lua
local agent = require("praxo.agent")

local model = agent.static_model("hello")
local options = agent.agent_options(model)
local result = agent.run_agent(options, { id = "demo" }, "hello")
print(result.output)
```

## Layout

- `praxo/` package modules.
- `api/0.1.0.txt` public API snapshot.

## Release

Tag shape: `v0.1.0`; LuaRocks revision `0.1.0-2`. Revision 2 fixes the module
paths used by the registry install.
