# Evidence: M8 AI lab runtime

- Status: **VERIFIED**
- Source revision: e181bca
- ISO SHA256: 5b0fed822d99166ae562d3611315b7d2e8d39d3f9d4d2bfe6bb2832c319fb99a
- Date (UTC): 2026-12-15T18:06:01Z
- Test id: TEST-M8-AI-RUNTIME
- Method: QEMU HVF boot `sovereign-ai` live ISO → SSH → Ollama active + `/api/tags` (no model pull)
- Environment: QEMU aarch64, 6144M RAM, SSH :2228
- Known limitations: no model download; no GPU passthrough; AI not on personal desktop

```
=== M8 AI runtime smoke 2026-12-15T18:05:08Z ===
ISO=sovereign-ai-aarch64.iso
MEM=6144
REV=e181bca
QEMU up pid=7037
=== AI lab checks (no model pull) ===
hostname=sovereign-ai-live
PRETTY_NAME="NixOS 26.11 (Zokor)"
/run/current-system/sw/bin/ollama
/run/current-system/sw/bin/curl
/run/current-system/sw/bin/jq
ollama_active
active
true
NAME    ID    SIZE    MODIFIED 
AI_RUNTIME_OK
HOST_NEGATIVE_OK
```
