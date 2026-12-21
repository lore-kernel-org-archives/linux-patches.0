Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873218;
	b=zF5oi7/WBIy85C1TtHTmb3HkkPegnkRBTRWNW8KwtJFrUa8ntcaftVZ73JeMFB/VzfvQ
	 HqKDwxQdvFEGONEhLf3h2r12t9Zv7QB0RWs5oPArUObvlW+FB74cVjPA8gmm2xlCCQuDv
	 iur458Yn36wVQYgUr/P8RLh9J3wUpqu2WU2N4Zygq2IGM1gFa0AaafaDyMH5RvkPDE3zo
	 +myxcBGp7MBZozheHTr57jsWbwIo8nktncNK110AMLd6w7y/ZWKHc0tPXwoGstWPU4t/E
	 SbsvHhw+nnYlXcqUJzyF7uGJPaHyv5hBvY0oMlNjWSU7n8IVljEWp5tE8qYE3E/9cQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873218;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ML/ubQGQC6nzMx/hBxexowcISXizuHGwgjD76t5wJsM=;
	b=4S8fRFPNFXAC1IxtpnOqWz+LlDpt74T1ezEZkI0/DY8Y0McWGvsEeE4tq0b1VR8UeRr5
	 bye6jhhoScJqQKxJdTrBQwAvrYCy10tj24kquI4Nku9nsVtsf0LcFSwIgf2RnJONgfYS0
	 TgnIWGOXS1rr8fK7hTvfpzY88xBEujAUWnoLUr7bvji0+IHSEebUbEJcmRAVr1IBNBvhD
	 RlnPvNrzC4LQCVEdgAX4r3UKtrVEZa7RjoqMjfrpgVEnpOtcPsXtliG3yHrsltHu3mC8l
	 mjl+XnUPeSN6Z4l0IPqIGcki8XA2Gb9++2x4w1QIyV/9Qh4FqPzVtCmF+6PlszoU0pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GctI/CGs";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9639F606A31A;
	Mon, 21 Dec 2026 17:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GctI/CGs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92E2C1F000E7;
	Mon, 21 Dec 2026 17:13:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873218;
	bh=ML/ubQGQC6nzMx/hBxexowcISXizuHGwgjD76t5wJsM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GctI/CGsjKgRor4BEw87d2P5TC46xNteDZ7wzG9MFGveTBRiBIRe+5h9tuI/K42U0
	 nX3lcGKMWZu5SFBE+hA43M3nR6GFe58+me+UpIbMbEMPXSzJNqpphzp0qCwkqx3fbU
	 WNKCW0RETgCgVSZsmy+mBA7ZeSM/dZHolwy/NcNbaU2yFsZes+/HZ4a2g2Kz53RAA9
	 hwemfOzhTwlEm2pkSMOYyhZJFcWHgRlQRfFbvLY+DjHwyU5gia2R99WDPMOG/JWBo8
	 mhUTooUT9KjolarK3LawH+Ai5VZQwwvb02ukNWMDznoCHuSJtEEdilQiReOocxnoIE
	 nnnA5e7FdpCfw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Michal Luczaj <mhal@rbox.co>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] bpf: Fix "unresolved symbol tcp_request_sock" build error
Date: Mon, 21 Dec 2026 11:48:48 -0500
Message-ID: <20261221171316.1184659-13-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Michal Luczaj <mhal@rbox.co>

[ Upstream commit 22bc1ef8ac8244eb260529215d82217fd757830d ]

CONFIG_WERROR=y CONFIG_NET=y CONFIG_INET=n build fails:

    WARN: resolve_btfids: unresolved symbol tcp_request_sock
    Failed to generate BTF for vmlinux
    Try to disable CONFIG_DEBUG_INFO_BTF
    make[2]: *** [scripts/Makefile.vmlinux:72: vmlinux.unstripped] Error 1
    make[1]: *** [.../Makefile:1379: vmlinux] Error 2
    make: *** [Makefile:248: __sub-make] Error 2

Handle it in the style of commit d82a532a6115 ("bpf: Fix "unresolved
symbol" build error with resolve_btfids"): force BTF generation.

Signed-off-by: Michal Luczaj <mhal@rbox.co>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261107-sockmap-update-limit-iter-v3-8-7c0bad1ad036@rbox.co
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `22bc1ef8ac824` to the checked-out **Linux v7.3.6** tree. I
reproduced the failure on that exact source. The unpatched build stopped
because `resolve_btfids` could not resolve either `tcp_request_sock` or
`inet_request_sock`. With only the candidate applied and the same
`.config`, `vmlinux` linked successfully, both BTF IDs resolved, and the
`.text` section of `net/core/filter.o` was byte-for-byte identical.
[Unpatched build log](/tmp/tcp-req-btf.7PVCamCE/before.log) · [Patched
build log](/tmp/tcp-req-btf.7PVCamCE/after.log)

## Verification

### Phase 1 — Commit message

- **1.1 Record:** `bpf` is the subsystem and `Fix` is the action. A
  path-limited `git log` and `git show` identified `22bc1ef8ac824` as
  the commit matching the supplied subject and diff.
- **1.2 Record:** The complete trailers are `Signed-off-by: Michal
  Luczaj <mhal@rbox.co>`, `Signed-off-by: Alexei Starovoitov
  <ast@kernel.org>`, and `Link:` to the original submission. There are
  no `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or
  `Cc` trailers. [Original
  submission](https://patch.msgid.link/20261107-sockmap-update-limit-
  iter-v3-8-7c0bad1ad036@rbox.co)
- **1.3 Record:** The author supplied the build diagnostic, the
  `WERROR=y`, `NET=y`, `INET=n` configuration, and the failing `vmlinux`
  target. The message names no affected release. It cites `d82a532a6115`
  as a precedent for forcing type emission.
- **1.4 Record:** This is an explicit build fix. The reported failure
  and the changed statements concern the same missing BTF type.

### Phase 2 — Diff

- **2.1 Record:** `git show --numstat` reports **4 additions, 0
  deletions**, all in one hunk in `bpf_skc_to_tcp_request_sock()`. The
  additions are one comment, two `BTF_TYPE_EMIT()` statements, and a
  blank line. [Local helper](/home/sasha/linux-
  cve/net/core/filter.c:12295)
- **2.2 Record:** Before the change, the helper examined a generic
  `struct sock` under the IPv4 and IPv6 configuration guards. With both
  paths compiled out, it returned `NULL`. The patch references both
  concrete request-socket types before those guards, so their
  definitions can be emitted even in that configuration.
- **2.3 Record:** The defect is a build-time metadata mismatch. With
  networking and BTF enabled, the socket ID list requests both struct
  IDs independently of `CONFIG_INET`. A build can therefore require
  types that its compiled networking code no longer causes to be
  emitted. [Socket ID list](/home/sasha/linux-
  cve/include/linux/btf_ids.h:242) · [ID list
  expansion](/home/sasha/linux-cve/net/core/filter.c:12224)
- **2.4 Record:** `BTF_TYPE_EMIT(type)` expands to `((void)(type *)0)`.
  The fix changes no helper condition, return value, or prototype. I
  extracted and compared `filter.o`’s `.text` before and after the
  patch. `cmp` found identical bytes. [Macro
  definition](/home/sasha/linux-cve/include/linux/btf.h:14)

### Phase 3 — Git history

- **3.1 Record:** `git blame`, `git show`, and release-tag ancestry
  checks distinguish the age of the helper from the age of the
  regression. `478cfbdf5f13` introduced the helper and `bc4f0548f683`
  moved socket ID resolution to build time for v5.9. The relevant
  regression was the later `a90765c6f603`, first present in
  **v7.0-rc1**. It moved `reqsk_fastopen_remove()`, including its
  `tcp_rsk(req)->tfo_listener` access, from an unconditional networking
  object into `net/ipv4/`, which requires `CONFIG_INET`. `git merge-base
  --is-ancestor` confirmed that move is in the local tree. [Current type
  access](/home/sasha/linux-cve/net/ipv4/tcp_fastopen.c:62) · [IPv4
  build guard](/home/sasha/linux-cve/net/Makefile:17)
- **3.2 Record:** The candidate has no `Fixes:` trailer. I separately
  checked the commit identified during review, `a90765c6f603`, against
  its parent’s Makefile, its diff, local ancestry, and subsequent file
  history. The typed access is still in the IPv4-only object.
- **3.3 Record:** The last 20 local changes to `net/core/filter.c`
  include skb, redirect, and verifier fixes. The directly relevant
  precedent is `d82a532a6115`, which already emits both time-wait socket
  types in the neighboring helper.
- **3.4 Record:** Author-filtered history under `net/core/` shows Michal
  Luczaj previously contributed request-socket and sockmap changes,
  including `3c3d2c09ec4e` and `66efd3368ae1`. `MAINTAINERS` lists co-
  signer Alexei Starovoitov as a BPF maintainer. [BPF
  maintainers](/home/sasha/linux-cve/MAINTAINERS:4950)
- **3.5 Record:** The referenced precedent, emission macro, struct
  definitions, and ID table all exist locally. The standalone
  application and successful rebuild verified that the other patches in
  the submission are unnecessary here.

### Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig -c 22bc1ef8ac824` matched the exact patch ID.
  `-a` found v1, v2, and v3. The v3 cover letter identifies this build
  fix as new in v3, the latest revision found. In the patch-specific
  replies, Sashiko suggested `a90765c6f603` as the regression origin,
  and Luczaj agreed. I found no technical objection or stable nomination
  in those replies. [Cover
  letter](https://lore.kernel.org/bpf/20261107-sockmap-update-limit-
  iter-v3-0-7c0bad1ad036@rbox.co/) · [Author’s
  reply](https://lore.kernel.org/bpf/9c411cda-
  cac9-4287-868f-79ac7dcf3b27@rbox.co/)
- **4.2 Record:** `b4 dig -w` confirmed that recipients included BPF
  maintainers Alexei Starovoitov, Daniel Borkmann, and Andrii Nakryiko,
  plus the BPF and netdev lists. Starovoitov signed the commit. The
  recipient list alone establishes no individual review.
- **4.3 Record:** `b4 dig -m` recovered the discussion despite direct
  web access failures and intermittent HTTP 503 responses. The author’s
  submission contains the build report. The archive search found no
  separate reporter or affected-user count. [Recovered thread](/tmp/tcp-
  req-btf.7PVCamCE/series.mbox)
- **4.4 Record:** This was **v3 patch 8/8**. The cover letter and series
  diffs identify patches 1–7 as iterator restrictions, tests,
  documentation, and verifier metadata changes. Patch 8 builds
  independently on `v7.3.6`. [Series cover
  letter](https://lore.kernel.org/bpf/20261107-sockmap-update-limit-
  iter-v3-0-7c0bad1ad036@rbox.co/)
- **4.5 Record:** Stable-archive queries for the diagnostic and the
  implicated function returned no matches through `liblore` (HTTP 404).
  I could not verify a separate stable discussion or disposition.
  Neither enters the verdict.

### Phase 5 — Code semantics

- **5.1 Record:** Hunk inspection identified one modified function,
  `bpf_skc_to_tcp_request_sock()`.
- **5.2 Record:** Source search traced the helper through
  `bpf_skc_to_tcp_request_sock_proto` to `bpf_sk_base_func_proto()` and
  `tracing_prog_func_proto()`. The tree also has a TC ingress selftest
  that calls the helper. [Networking dispatch](/home/sasha/linux-
  cve/net/core/filter.c:12406) · [Tracing dispatch](/home/sasha/linux-
  cve/kernel/trace/bpf_trace.c:1742) · [Selftest
  call](/home/sasha/linux-
  cve/tools/testing/selftests/bpf/progs/test_btf_skc_cls_ingress.c:133)
- **5.3 Record:** The helper’s original body checks socket fields and
  returns the pointer or `NULL`. The added macro expressions allocate
  nothing and call no runtime function. In the tested configuration,
  disassembly shows the helper returns zero.
- **5.4 Record:** The failure occurs during `vmlinux` linking. `gen-
  btf.sh` runs `pahole` and then `resolve_btfids`. `CONFIG_WERROR`
  supplies `--fatal_warnings`, so an unresolved ID makes the tool fail
  and the link script exit. No userspace BPF program or network traffic
  is required. [BTF generation](/home/sasha/linux-cve/scripts/gen-
  btf.sh:69) · [Fatal-warning flag](/home/sasha/linux-
  cve/scripts/Makefile.btf:28) · [Link failure path](/home/sasha/linux-
  cve/scripts/link-vmlinux.sh:224)
- **5.5 Record:** The neighboring time-wait helper uses the same paired
  emission pattern. Other helpers in the file explicitly emit
  `tcp6_sock`, `udp6_sock`, `unix_sock`, and `mptcp_sock`. [Time-wait
  precedent](/home/sasha/linux-cve/net/core/filter.c:12266)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The Makefile and isolated build’s `kernel.release`
  both confirmed `7.3.6`. On an export of that source, the unpatched
  x86-64 build exited **2**, naming both unresolved types. [Build
  configuration](/tmp/tcp-req-btf.7PVCamCE/out/.config) · [Failure
  log](/tmp/tcp-req-btf.7PVCamCE/before.log)
- **6.2 Record:** `git apply --check --verbose` succeeded with an
  86-line offset. I applied the exact diff in the isolated source copy
  and repeated the build. The `.config` checksum matched, the build
  exited **0**, and `pahole -F btf` read both complete struct
  definitions from the resulting kernel. [Successful build](/tmp/tcp-
  req-btf.7PVCamCE/after.log)
- **6.3 Record:** Path-limited history found the time-wait fix. The
  unpatched build established that this checkout still lacked an
  effective request-socket fix. After patching, inspection of the linked
  `.BTF_ids` section found nonzero IDs for both types: `25575` for
  `inet_request_sock` and `32934` for `tcp_request_sock` in this build.

### Phase 7 — Subsystem context

- **7.1 Record:** **CORE**, by the requested `net/core` classification.
  The affected population is narrower than the subsystem: kernel
  builders using the affected BPF/BTF configuration.
- **7.2 Record:** `git log -20 -- net/core` showed active work on
  networking and BPF, including skb handling, socket storage, and
  another configuration-specific BPF build fix. The regression
  attribution comes from the code movement and build evidence.

### Phase 8 — Impact and risk

- **8.1 Record:** The verified population is builders with
  `CONFIG_NET=y`, `CONFIG_INET=n`, `CONFIG_BPF_SYSCALL=y`,
  `CONFIG_DEBUG_INFO_BTF=y`, and `CONFIG_WERROR=y`. The local test used
  x86-64, Clang 21.1.8, and pahole 1.32.
- **8.2 Record:** Building `vmlinux` with that configuration triggered
  the defect. It requires neither a timing window nor a runtime syscall.
  Its prevalence among deployed configurations is unverified.
- **8.3 Record:** **HIGH for affected builders.** The build stops before
  it produces `vmlinux`. The evidence establishes a build failure, with
  no reported runtime crash or data loss.
- **8.4 Record:** **High benefit for the affected configuration, very
  low regression risk.** The patch restores the complete build, both
  metadata references resolve, and the compiled networking object’s
  `.text` compares equal.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes a reproduced local
  failure, verified regression ancestry, clean standalone application,
  successful same-config rebuild, and identical `.text`. The limiting
  factors are configuration-specific exposure and testing on one
  compiler/architecture combination. The affected-user count and
  separate stable-list history remain unverified.
- **9.2 Record:** The six requested criteria follow the local stable
  rules, which explicitly accept build-error fixes. [Stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:10)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Before/after build and linked
  BTF ID inspection |
  | Fixes a real user-affecting bug | PASS | Unpatched `v7.3.6` failed
  to produce `vmlinux` |
  | Important issue | PASS | Complete build failure for a valid
  configuration |
  | Small and contained | PASS | Four added lines in one helper |
  | No new feature or API | PASS | Two type-emission annotations for
  existing IDs |
  | Applies to the local tree | PASS | Exact diff applied and built
  without adjustment |

- **9.3 Record:** The stable **build-fix exception** applies.
- **9.4 Record:** The standalone candidate fixes the demonstrated
  `v7.3.6` failure with no prerequisite backport.

**YES**

 net/core/filter.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/core/filter.c b/net/core/filter.c
index 759f9793f6a0e..d0fe86e1bf9c2 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -12384,6 +12384,10 @@ const struct bpf_func_proto bpf_skc_to_tcp_timewait_sock_proto = {
 
 BPF_CALL_1(bpf_skc_to_tcp_request_sock, struct sock *, sk)
 {
+	/* Ensure BTF for the structs exists even with CONFIG_INET=n. */
+	BTF_TYPE_EMIT(struct inet_request_sock);
+	BTF_TYPE_EMIT(struct tcp_request_sock);
+
 #ifdef CONFIG_INET
 	if (sk && sk->sk_prot == &tcp_prot && sk->sk_state == TCP_NEW_SYN_RECV)
 		return (unsigned long)sk;
-- 
2.53.0

