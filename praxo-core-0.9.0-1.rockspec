package = "praxo-core"
version = "0.9.0-1"

source = {
  url = "git+https://github.com/axisvela/praxo-core-lua.git",
  tag = "v0.9.0",
}

description = {
  summary = "Embeddable, policy-governed AI agent framework for Lua",
  detailed = [[
    Native Lua 5.4 Core for PRAXO-CORE: a dependency-free agent loop with tools,
    policy and HITL decisions, events, memory, context, middleware, checkpoints,
    JSON Schema, OpenAI-compatible, Anthropic, and Gemini adapters with SSE
    streaming, MCP, OpenTelemetry, Harmovela, retriever, and delegation.

    Includes a deterministic consumer allow/deny starter and examples for
    streaming, structured output, MCP, identity and policy, checkpoints, HITL,
    provider fallback, and event sinks:
    https://github.com/axisvela/praxo-core/tree/main/language/lua/examples

    Limits: an execution framework, not a hosted model, crawler, workflow
    engine, or production sandbox. Checkpoints are recovery hints, not
    transactions; provider credentials, retries, and durable state are
    caller-owned. Go remains the reference implementation.
  ]],
  homepage = "https://axisvela.github.io/praxo-core/",
  license = "MIT",
}

dependencies = {
  "lua >= 5.4",
}

build = {
  type = "builtin",
  modules = {
    ["praxo.agent"] = "praxo/agent.lua",
    ["praxo.errors"] = "praxo/errors.lua",
    ["praxo.json"] = "praxo/json.lua",
    ["praxo.jsonschema"] = "praxo/jsonschema.lua",
    ["praxo.middleware"] = "praxo/middleware.lua",
    ["praxo.models"] = "praxo/models.lua",
    ["praxo.openai_compatible"] = "praxo/openai_compatible.lua",
    ["praxo.harmovela_sink"] = "praxo/harmovela_sink.lua",
    ["praxo.adapters.openai_compatible"] = "praxo/adapters/openai_compatible.lua",
    ["praxo.adapters.anthropic"] = "praxo/adapters/anthropic.lua",
    ["praxo.adapters.mcp"] = "praxo/adapters/mcp.lua",
    ["praxo.adapters.gemini"] = "praxo/adapters/gemini.lua",
    ["praxo.adapters.harmovela_sink"] = "praxo/adapters/harmovela_sink.lua",
    ["praxo.adapters.otel_sink"] = "praxo/adapters/otel_sink.lua",
    ["praxo.retriever"] = "praxo/retriever.lua",
    ["praxo.delegation"] = "praxo/delegation.lua",
    ["praxo.plugin"] = "praxo/plugin.lua",
    ["praxo.runtime"] = "praxo/runtime.lua",
    ["praxo.sse"] = "praxo/sse.lua",
    ["praxo.toolcall"] = "praxo/toolcall.lua",
  },
}
