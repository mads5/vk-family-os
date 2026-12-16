# Evidence: M16 interactive RDP smoke

- Status: **PARTIAL**
- Source revision: 49484bb
- Date (UTC): 2026-12-15T21:29:09Z
- Test id: TEST-M16-RDP
- Method: installed #vm-dev-rdp disk; firewall 3389 opened for smoke; sdl-freerdp (+auth-only / SSH tunnel)
- Known limitations: headless virtio-gpu; not Tailscale; lab password

```
=== M16 RDP retest 2026-12-15T21:28:27Z ===
DISK=/Users/veerkalantri/src/sovereign-home/releases/qemu-smoke/m16-rdp-aarch64.qcow2 FREERDP=/opt/homebrew/bin/sdl-freerdp REV=49484bb
active
XRDP_ACTIVE
LISTEN 0      2                  *:3389            *:*   
RDP_LISTEN_OK
FREERDP try port 13389
[02:58:51:652] [51282:07d49302] [WARN][com.freerdp.client.common.cmdline] - [warn_credential_args]: Using /p is insecure
[02:58:51:652] [51282:07d49302] [WARN][com.freerdp.client.common.cmdline] - [warn_credential_args]: Passing credentials or secrets via command line might expose these in the process list
[02:58:51:652] [51282:07d49302] [WARN][com.freerdp.client.common.cmdline] - [warn_credential_args]: Consider using one of the following (more secure) alternatives:
[02:58:51:652] [51282:07d49302] [WARN][com.freerdp.client.common.cmdline] - [warn_credential_args]:   - /args-from: pipe in arguments from stdin, file, file descriptor or environment variable
[02:58:51:652] [51282:07d49302] [WARN][com.freerdp.client.common.cmdline] - [warn_credential_args]:   - /from-stdin pass the credential via stdin
[02:58:51:652] [51282:07d49302] [WARN][com.freerdp.client.common.cmdline] - [warn_credential_args]:   - set environment variable FREERDP_ASKPASS to have a gui tool query for credentials
[02:58:52:806] [51282:6e14f001] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x1071f8fa0]: *************************************************
[02:58:52:806] [51282:6e14f001] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x1071f8fa0]: This build is using [runtime-check] build options:
[02:58:52:806] [51282:6e14f001] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x1071f8fa0]: * 'WITH_VERBOSE_WINPR_ASSERT=ON'
[02:58:52:806] [51282:6e14f001] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x1071f8fa0]: *
[02:58:52:806] [51282:6e14f001] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x1071f8fa0]: [runtime-check] build options might slow down the application
[02:58:52:806] [51282:6e14f001] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x1071f8fa0]: *************************************************
[02:58:52:809] [51282:6e14f001] [WARN][com.freerdp.crypto] - [ber_read_application_tag]: invalid tag, got 0x21, expected 0x7f
[02:58:52:809] [51282:6e14f001] [ERROR][com.freerdp.core.rdp] - [rdp_recv_callback_int][0x1071f8fa0]: mcs_recv_connect_response failure
[02:58:52:809] [51282:6e14f001] [ERROR][com.freerdp.core.rdp] - [rdp_recv_callback_int][0x1071f8fa0]: CONNECTION_STATE_MCS_CREATE_RESPONSE status STATE_RUN_FAILED [-1]
[02:58:52:809] [51282:6e14f001] [ERROR][com.freerdp.core.transport] - [transport_check_fds]: transport_check_fds: transport->ReceiveCallback() - STATE_RUN_FAILED [-1]
[02:58:52:809] [51282:6e14f001] [ERROR][com.freerdp.core] - [rdp_client_wait_for_activation]: ERRCONNECT_CONNECT_TRANSPORT_FAILED [0x0002000D]
[02:58:52:809] [51282:6e14f001] [ERROR][com.freerdp.core] - [freerdp_connect_begin]: Authentication only, exit status 0
[02:58:52:811] [51282:6e14f001] [WARN][com.freerdp.crypto] - [ber_read_application_tag]: invalid tag, got 0x21, expected 0x7f
[02:58:52:812] [51282:6e14f001] [ERROR][com.freerdp.core.rdp] - [rdp_recv_callback_int][0x1071f8fa0]: mcs_recv_connect_response failure
[02:58:52:812] [51282:6e14f001] [ERROR][com.freerdp.core.rdp] - [rdp_recv_callback_int][0x1071f8fa0]: CONNECTION_STATE_MCS_CREATE_RESPONSE status STATE_RUN_FAILED [-1]
[02:58:52:812] [51282:6e14f001] [ERROR][com.freerdp.core.transport] - [transport_check_fds]: transport_check_fds: transport->ReceiveCallback() - STATE_RUN_FAILED [-1]
[02:58:52:812] [51282:6e14f001] [ERROR][com.freerdp.core] - [rdp_client_wait_for_activation]: ERRCONNECT_CONNECT_TRANSPORT_FAILED [0x0002000D]
[02:58:52:812] [51282:6e14f001] [ERROR][com.freerdp.core] - [freerdp_connect]: freerdp_post_connect failed
[02:58:52:812] [51282:6e14f001] [ERROR][com.freerdp.client.SDL] - [sdl_client_thread_connect]: Authentication only, ERRCONNECT_CONNECT_TRANSPORT_FAILED [0x0002000d] The connection transport layer failed.
FREERDP_AUTH_ONLY_EXIT=147 port=13389
FREERDP try port 3390
[02:58:52:993] [51332:07d49302] [WARN][com.freerdp.client.common.cmdline] - [warn_credential_args]: Using /p is insecure
[02:58:52:993] [51332:07d49302] [WARN][com.freerdp.client.common.cmdline] - [warn_credential_args]: Passing credentials or secrets via command line might expose these in the process list
[02:58:52:993] [51332:07d49302] [WARN][com.freerdp.client.common.cmdline] - [warn_credential_args]: Consider using one of the following (more secure) alternatives:
[02:58:52:993] [51332:07d49302] [WARN][com.freerdp.client.common.cmdline] - [warn_credential_args]:   - /args-from: pipe in arguments from stdin, file, file descriptor or environment variable
[02:58:52:993] [51332:07d49302] [WARN][com.freerdp.client.common.cmdline] - [warn_credential_args]:   - /from-stdin pass the credential via stdin
[02:58:52:993] [51332:07d49302] [WARN][com.freerdp.client.common.cmdline] - [warn_credential_args]:   - set environment variable FREERDP_ASKPASS to have a gui tool query for credentials
[02:58:53:315] [51332:6e517001] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x106fecda0]: *************************************************
[02:58:53:315] [51332:6e517001] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x106fecda0]: This build is using [runtime-check] build options:
[02:58:53:315] [51332:6e517001] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x106fecda0]: * 'WITH_VERBOSE_WINPR_ASSERT=ON'
[02:58:53:315] [51332:6e517001] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x106fecda0]: *
[02:58:53:315] [51332:6e517001] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x106fecda0]: [runtime-check] build options might slow down the application
[02:58:53:315] [51332:6e517001] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x106fecda0]: *************************************************
[02:58:53:317] [51332:6e517001] [WARN][com.freerdp.crypto] - [ber_read_application_tag]: invalid tag, got 0x21, expected 0x7f
[02:58:53:317] [51332:6e517001] [ERROR][com.freerdp.core.rdp] - [rdp_recv_callback_int][0x106fecda0]: mcs_recv_connect_response failure
[02:58:53:317] [51332:6e517001] [ERROR][com.freerdp.core.rdp] - [rdp_recv_callback_int][0x106fecda0]: CONNECTION_STATE_MCS_CREATE_RESPONSE status STATE_RUN_FAILED [-1]
[02:58:53:317] [51332:6e517001] [ERROR][com.freerdp.core.transport] - [transport_check_fds]: transport_check_fds: transport->ReceiveCallback() - STATE_RUN_FAILED [-1]
[02:58:53:317] [51332:6e517001] [ERROR][com.freerdp.core] - [rdp_client_wait_for_activation]: ERRCONNECT_CONNECT_TRANSPORT_FAILED [0x0002000D]
[02:58:53:317] [51332:6e517001] [ERROR][com.freerdp.core] - [freerdp_connect_begin]: Authentication only, exit status 0
[02:58:53:319] [51332:6e517001] [WARN][com.freerdp.crypto] - [ber_read_application_tag]: invalid tag, got 0x21, expected 0x7f
[02:58:53:319] [51332:6e517001] [ERROR][com.freerdp.core.rdp] - [rdp_recv_callback_int][0x106fecda0]: mcs_recv_connect_response failure
[02:58:53:319] [51332:6e517001] [ERROR][com.freerdp.core.rdp] - [rdp_recv_callback_int][0x106fecda0]: CONNECTION_STATE_MCS_CREATE_RESPONSE status STATE_RUN_FAILED [-1]
[02:58:53:319] [51332:6e517001] [ERROR][com.freerdp.core.transport] - [transport_check_fds]: transport_check_fds: transport->ReceiveCallback() - STATE_RUN_FAILED [-1]
[02:58:53:319] [51332:6e517001] [ERROR][com.freerdp.core] - [rdp_client_wait_for_activation]: ERRCONNECT_CONNECT_TRANSPORT_FAILED [0x0002000D]
[02:58:53:319] [51332:6e517001] [ERROR][com.freerdp.core] - [freerdp_connect]: freerdp_post_connect failed
[02:58:53:319] [51332:6e517001] [ERROR][com.freerdp.client.SDL] - [sdl_client_thread_connect]: Authentication only, ERRCONNECT_CONNECT_TRANSPORT_FAILED [0x0002000d] The connection transport layer failed.
FREERDP_AUTH_ONLY_EXIT=147 port=3390
[02:58:53:451] [51351:07d49302] [WARN][com.freerdp.client.common.cmdline] - [warn_credential_args]: Using /p is insecure
[02:58:53:451] [51351:07d49302] [WARN][com.freerdp.client.common.cmdline] - [warn_credential_args]: Passing credentials or secrets via command line might expose these in the process list
[02:58:53:451] [51351:07d49302] [WARN][com.freerdp.client.common.cmdline] - [warn_credential_args]: Consider using one of the following (more secure) alternatives:
[02:58:53:451] [51351:07d49302] [WARN][com.freerdp.client.common.cmdline] - [warn_credential_args]:   - /args-from: pipe in arguments from stdin, file, file descriptor or environment variable
[02:58:53:451] [51351:07d49302] [WARN][com.freerdp.client.common.cmdline] - [warn_credential_args]:   - /from-stdin pass the credential via stdin
[02:58:53:451] [51351:07d49302] [WARN][com.freerdp.client.common.cmdline] - [warn_credential_args]:   - set environment variable FREERDP_ASKPASS to have a gui tool query for credentials
[02:58:54:325] [51351:6c3e3001] [WARN][com.freerdp.codec.nsc.neon] - [nsc_init_neon_int]: TODO: Implement neon optimized version of this function
[02:58:54:327] [51351:6c3e3001] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x109078f20]: *************************************************
[02:58:54:327] [51351:6c3e3001] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x109078f20]: This build is using [runtime-check] build options:
[02:58:54:327] [51351:6c3e3001] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x109078f20]: * 'WITH_VERBOSE_WINPR_ASSERT=ON'
[02:58:54:327] [51351:6c3e3001] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x109078f20]: *
[02:58:54:327] [51351:6c3e3001] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x109078f20]: [runtime-check] build options might slow down the application
[02:58:54:327] [51351:6c3e3001] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x109078f20]: *************************************************
[02:58:54:332] [51351:6c3e3001] [WARN][com.freerdp.crypto] - [ber_read_application_tag]: invalid tag, got 0x21, expected 0x7f
[02:58:54:332] [51351:6c3e3001] [ERROR][com.freerdp.core.rdp] - [rdp_recv_callback_int][0x109078f20]: mcs_recv_connect_response failure
[02:58:54:333] [51351:6c3e3001] [ERROR][com.freerdp.core.rdp] - [rdp_recv_callback_int][0x109078f20]: CONNECTION_STATE_MCS_CREATE_RESPONSE status STATE_RUN_FAILED [-1]
[02:58:54:333] [51351:6c3e3001] [ERROR][com.freerdp.core.transport] - [transport_check_fds]: transport_check_fds: transport->ReceiveCallback() - STATE_RUN_FAILED [-1]
[02:58:54:333] [51351:6c3e3001] [ERROR][com.freerdp.core] - [rdp_client_wait_for_activation]: ERRCONNECT_CONNECT_TRANSPORT_FAILED [0x0002000D]
[02:58:54:333] [51351:6c3e3001] [WARN][com.freerdp.codec.nsc.neon] - [nsc_init_neon_int]: TODO: Implement neon optimized version of this function
[02:58:54:337] [51351:6c3e3001] [WARN][com.freerdp.crypto] - [ber_read_application_tag]: invalid tag, got 0x21, expected 0x7f
[02:58:54:337] [51351:6c3e3001] [ERROR][com.freerdp.core.rdp] - [rdp_recv_callback_int][0x109078f20]: mcs_recv_connect_response failure
[02:58:54:337] [51351:6c3e3001] [ERROR][com.freerdp.core.rdp] - [rdp_recv_callback_int][0x109078f20]: CONNECTION_STATE_MCS_CREATE_RESPONSE status STATE_RUN_FAILED [-1]
[02:58:54:337] [51351:6c3e3001] [ERROR][com.freerdp.core.transport] - [transport_check_fds]: transport_check_fds: transport->ReceiveCallback() - STATE_RUN_FAILED [-1]
[02:58:54:337] [51351:6c3e3001] [ERROR][com.freerdp.core] - [rdp_client_wait_for_activation]: ERRCONNECT_CONNECT_TRANSPORT_FAILED [0x0002000D]
[02:58:54:337] [51351:6c3e3001] [ERROR][com.freerdp.core] - [freerdp_connect]: freerdp_post_connect failed
[02:58:53:617] [51351:07d49302] [INFO][com.freerdp.client.SDL] - [winpr_LogOutputFunction]: [SDL_LOG_CATEGORY_RENDER] Created renderer: metal
[02:58:54:340] [51351:07d49302] [INFO][com.freerdp.client.SDL] - [winpr_LogOutputFunction]: [SDL_LOG_CATEGORY_RENDER] Created renderer: metal
[02:58:54:360] [51351:07d49302] [INFO][com.freerdp.client.SDL] - [winpr_LogOutputFunction]: [SDL_LOG_CATEGORY_RENDER] Created renderer: metal
[02:58:54:381] [51351:07d49302] [INFO][com.freerdp.client.SDL] - [winpr_LogOutputFunction]: [SDL_LOG_CATEGORY_RENDER] Created renderer: metal
[02:58:54:394] [51351:07d49302] [INFO][com.freerdp.client.SDL] - [winpr_LogOutputFunction]: [SDL_LOG_CATEGORY_RENDER] Created renderer: metal
FREERDP_FULL_EXIT=147
RDP_CLIENT_STILL_FAIL
```
