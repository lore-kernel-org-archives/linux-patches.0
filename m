Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874732;
	b=EtjUA2pJ41TyPSfSrHIX514U0YqkW2cRemoJGnFPv9StEUIvZF5x2lPXXdcBj3WTBd5H
	 euPd+qdjx7pB15DCMdTiN5cmNS2dxX+bmrt9zYZbNGGJbof+liUSAD10rP8L7X9NOGPdO
	 dFc7iIR+BvZJ3wKpm3wq+X86jpj2SDqu4PgDjqCVWufAdXnAUgxJ7AhCDJeT7JcNYWGiY
	 tlRIiYE6boqzSnR/xvJ74oNdn1YS8lpecugTk6k48v/7ZReheDwPpj+c/ccHMwLvicwCW
	 bGoZ3q92z56G/XOzNiIwVj7M9oOgaMvQ80xWo9nQ189mG4BMI+w/+6/LrV/gHCF7vAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874732;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=CkRBJFjybMd2JF9/OaBzUuPX3Uwv+IrQQqGGFQq/voY=;
	b=vEkoElLiXbWVZKg22PxlWKIxlK4gq4uMxZZqVJzGefWb6TjJhZiC20s1wH9rnQOzDrYQ
	 +3U/GkBpYwpZwNMEsEEd+dOuvxDjs7VrZ7gBBxcgjIv+EZ5XsW65JCnqBgQWOiZNV7xO1
	 RtW41qJDDaWT+xvKXYR7stFfunscfolpUmWjXHCC0/VLUnHR8gAbd6qksrSIbr8UZNQ9r
	 oz+pP47P/cdId1qpSscDresBpYyx7UWo8S5L13hhfTGs2KTSbqXKX0kT+0aR4+zV5SbgM
	 J4A6Tr6fsifY7II9VaPMzKfq+PaMasnJsYQZYN9lp59UfTtTAaHlPWjmNLPDy0ENXWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4WDByaa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664FC6142AD0;
	Mon, 21 Dec 2026 17:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4WDByaa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF1951F000DC;
	Mon, 21 Dec 2026 17:38:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874731;
	bh=CkRBJFjybMd2JF9/OaBzUuPX3Uwv+IrQQqGGFQq/voY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z4WDByaapKqGEwzotD3faCemmZHKYFkjcn9WsLueOk0W/7jzPsfD/+EYxZqenbd8z
	 ihyOTpYsKM9broQp7JZv3Tp/cTJMC3rj7Wdy4a1WUFjfjkatzuAxHeKtTwA+dErnCJ
	 XoYs61JiEwF1MCY/x56ZD3tHeiXNXqMwGXoyCjHmqjjNFrIusH8y8+bBHdIhz+5N30
	 LlD2q/66j44ncWq1ZnDXLiKQG4H/dqyES3nmJfQRU7SFOR/vTXwm11X/XURxihDGsp
	 qEXlPMoNhGURjW+g1+2ZMpqQbdjx924rGYYtnBE87h27YCoGqYJPsL4V8Ud7oh4a3p
	 HfawiCrbArMAw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	ast@kernel.org,
	daniel@iogearbox.net,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] libbpf: Fix debian kernel version information parsing
Date: Mon, 21 Dec 2026 12:02:24 -0500
Message-ID: <20261221171316.1184659-829-sashal@kernel.org>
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

From: Sudip Mukherjee <sudipm.mukherjee@gmail.com>

[ Upstream commit 7bf591f26545f5776a4e42d08c06fd94469766dd ]

Currently get_debian_kernel_version() expects the version to be in the
form of x.y.z but the Debian kernels uploaded to experimental are not
always LTS kernels. Like the current Debian kernel in experimental
is 7.2~rc7-1~exp1 and uname -v reported "Debian 7.2~rc7-1~exp1".

Signed-off-by: Sudip Mukherjee <sudipm.mukherjee@gmail.com>
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
Link: https://lore.kernel.org/bpf/20260831134537.1227914-1-sudipm.mukherjee@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The Debian version parser in this 7.3.6 tree rejects two-component
kernel strings, so libbpf reports version 0 and refuses to load BPF
objects that use `LINUX_KERNEL_VERSION`. The fix is small, matches this
tree exactly, and should be backported.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [libbpf] [Fix] [Debian kernel version parsing].
The subject is a userspace libbpf bug fix, not a new feature.

**Step 1.2.** Tags present:
- `Signed-off-by: Sudip Mukherjee <sudipm.mukherjee@gmail.com>` (author;
  Debian libbpf maintainer)
- `Signed-off-by: Andrii Nakryiko <andrii@kernel.org>` (libbpf
  maintainer, applied the patch)
- `Link: https://lore.kernel.org/bpf/20260831134537.1227914-1-
  sudipm.mukherjee@gmail.com`

No `Fixes:`, `Reported-by:`, `Tested-by:`, `Reviewed-by:`, `Acked-by:`,
or `Cc: stable`. That absence is expected for this review and is not a
reason to reject the patch. Upstream commit is `7bf591f26545` on bpf-
next (full hash `7bf591f26545f5776a4e42d08c06fd94469766dd`), applied
2026-09-02. It is not in this tree.

**Step 1.3.** Record: `get_debian_kernel_version()` only accepts
`x.y.z`. Debian experimental kernels are not always LTS; `uname -v` for
`7.2~rc7-1~exp1` is `Debian 7.2~rc7-1~exp1`. The message does not
include a stack trace or a kernel oops. No version range is named.

**Step 1.4.** Record: This is an explicit bug fix, not a cleanup
disguised as one. The verb is "Fix" and the body describes a failed
parse.

## Phase 2: Diff analysis

**Step 2.1.** Record: One file, `tools/lib/bpf/libbpf_probes.c`,
function `get_debian_kernel_version()`. About +7/−4. Single-file
surgical change. The blob in this tree is `e40819465ddc7`, the same
index the patch was written against.

**Step 2.2.** Before: `patch` is uninitialized; `sscanf(...,
"%u.%u.%u")` must return 3 or the function returns 0. After: `patch` is
initialized to 0; a three-component match still returns
`KERNEL_VERSION(major, minor, patch)`; otherwise a two-component match
returns `KERNEL_VERSION(major, minor, 0)`; anything else returns 0. Only
the Debian-version parse path changes. `get_kernel_version()` is
untouched.

**Step 2.3.** Record: Logic/correctness bug. On the string from Debian
bug #1144636, `#1 SMP PREEMPT_DYNAMIC Debian 7.2~rc7-1~exp1
(2026-08-11)`, the old `sscanf` stops at `~` and returns 2, so the
function returns 0. `uname -r` is `7.2-amd64`, so the fallback
`sscanf(info.release, "%u.%u.%u")` also fails and `get_kernel_version()`
returns 0. The new code returns `KERNEL_VERSION(7, 2, 0)` (`0x70200`).
That matches `LINUX_VERSION_CODE` for a 7.2-rc kernel, where `SUBLEVEL`
is 0. The three-component path is unchanged: `Debian 4.19.260-1` still
yields `KERNEL_VERSION(4, 19, 260)`, and `Debian 7.3.6-1` still yields
`KERNEL_VERSION(7, 3, 6)`.

**Step 2.4.** Record: Obviously correct and minimal. The `x.y.z` path
returns before the new `x.y` path. Regression risk is low: a two-
component Debian string is a pre-release (`X.Y~rc…`), whose patch level
is 0. A stable Debian point release such as `7.3.6-1` still takes the
three-component path.

## Phase 3: Git history

**Step 3.1.** Record: `git blame` shows the whole Debian parser, lines
53–101, coming from `d1d7730ff8756` ("libbpf: Correctly set the kernel
code version in Debian kernel.", Hao Xiang, 2023-02-06). `git merge-base
--is-ancestor d1d7730ff8756 HEAD` succeeds. That commit is in this tree.
It first appeared in the 6.3 cycle.

**Step 3.2.** No `Fixes:` tag in the commit message. The introducing
commit is `d1d7730ff8756`, and it is in this tree. That commit exists
because Debian `utsname.release` is `X.Y.0-abi` while
`LINUX_VERSION_CODE` is the version embedded in `utsname.version`. On
old kernels a mismatch made kprobe programs fail to load. On this tree
the UAPI field `kern_version` is marked `/* not used */`, so that
particular failure mode is not the one here.

**Step 3.3.** Record: Recent history of `tools/lib/bpf/libbpf_probes.c`
is feature work (arena, struct_ops, netfilter, ringbuf). Nothing else
touches `get_debian_kernel_version()`. Standalone patch, not `patch
X/Y`.

**Step 3.4.** Record: Sudip Mukherjee has no other commits under
`tools/lib/bpf/` in this tree. He maintains Debian's libbpf package and
wrote this after a Debian bug. Andrii Nakryiko, the libbpf maintainer,
applied it.

**Step 3.5.** Record: No prerequisite commits. The patch uses only
`sscanf`, `strstr`, and `KERNEL_VERSION`, all already present. It
applies on its own.

## Phase 4: Mailing list and external reports

**Step 4.1.** Record: `b4 dig -c 7bf591f26545` found one revision only:
https://patch.msgid.link/20260831134537.1227914-1-
sudipm.mukherjee@gmail.com
(v1, 2026-08-31, Sudip Mukherjee). The applied diff matches v1. Patchew
shows a bpf CI bot suggesting `Fixes: d1d7730ff875`; no human NAK and no
request for code changes. No reviewer added `Cc: stable`. Applied to
bpf-next, not the bpf fixes tree:
https://lkml.indiana.edu/2609.0/06065.html

**Step 4.2.** Record: To/Cc includes Andrii Nakryiko, Alexei
Starovoitov, Daniel Borkmann, Martin KaFai Lau, Song Liu, Yonghong Song,
Jiri Olsa, Eduard Zingerman, and `bpf@vger.kernel.org`. The subsystem
maintainers were on the submission. Andrii applied it.

**Step 4.3.** Record: Debian bug #1144636, severity normal, filed
2026-08-17 by richardn against `libbpf1` 1.7.0-1. Running kernel:
`linux-image-7.2-amd64` from experimental.

- `uname -v`: `#1 SMP PREEMPT_DYNAMIC Debian 7.2~rc7-1~exp1
  (2026-08-11)`
- `uname -r`: `7.2-amd64`

Both parsers require three numbers, so both fail. Trace from the report:

```
bpftune: libbpf: extern (kcfg) 'LINUX_KERNEL_VERSION': failed to get
kernel version
bpftune: libbpf: failed to load BPF skeleton 'tcp_buffer_tuner_bpf':
-EINVAL
```

The same failure was seen earlier with `Debian 7.1~rc2-1~exp1` /
`7.1-amd64`. Closed in Debian libbpf 1.8.0-1~exp1 on 2026-11-07. One
reporter; concrete and reproduced. Not a syzbot report.

**Step 4.4.** Record: Single patch, not part of a series. No dependency
patches.

**Step 4.5.** Record: A lore search of the stable list for this subject
did not find a nomination or a rejection thread. Results were unrelated
stable-review announcements.

## Phase 5: Code semantic analysis

**Step 5.1.** Record: Modified function is static
`get_debian_kernel_version()`. Its only caller, `get_kernel_version()`,
is unchanged.

**Step 5.2.** Callers of `get_kernel_version()` in this tree:
- `bpf_object__new()` (`tools/lib/bpf/libbpf.c:1570`) stores
  `obj->kern_version`, later passed into `bpf_prog_load`. On this kernel
  that attribute is ignored (`include/uapi/linux/bpf.h`: `kern_version`
  is `/* not used */`). `kernel/bpf` does not read it.
- `bpf_object__resolve_externs()` (`libbpf.c:8960`) fills the
  `LINUX_KERNEL_VERSION` `__kconfig` extern. If the value is 0 it warns
  and returns `-EINVAL`, so the whole object fails to load.
- `probe_prog_load()` (`libbpf_probes.c:127`) sets `opts.kern_version`
  only for `BPF_PROG_TYPE_KPROBE`. The kernel ignores that field here,
  so feature probes are not the failure mode.

In-tree BPF users of the extern include
`tools/sched_ext/include/scx/common.bpf.h` and `compat.bpf.h`, plus BPF
selftests. sched_ext objects that reference `LINUX_KERNEL_VERSION`
cannot load when detection returns 0.

**Step 5.3.** Callees: `strstr`, `sscanf`, `KERNEL_VERSION`. No
allocation, locking, or I/O in the changed function.

**Step 5.4.** Record: Userspace path only. Any libbpf caller that loads
an object with `extern ... LINUX_KERNEL_VERSION __kconfig` hits it
(bpftune, sched_ext). Not a kernel crash path. Loading BPF still needs
`CAP_BPF` or root; the bug is a failed load, not privilege escalation.

**Step 5.5.** Record: The Ubuntu helper `get_ubuntu_kernel_version()`
still requires three components from `/proc/version_signature`. It runs
first and is a different string format. No sibling bug in this diff.

## Phase 6: This tree

**Step 6.1.** Record: `git describe HEAD` is `v7.3.6`. Makefile is
`VERSION=7`, `PATCHLEVEL=3`, `SUBLEVEL=6`. The buggy three-component-
only parser is present at `tools/lib/bpf/libbpf_probes.c:63-78`. The bug
has been in-tree since `d1d7730ff8756` (2023).

**Step 6.2.** Record: Clean apply. The file blob is `e40819465ddc7`,
identical to the patch's base index. No context drift.

**Step 6.3.** Record: `git log --grep` on `tools/lib/bpf/` finds no
other Debian version-parser fix. `7bf591f26545` is not an ancestor of
HEAD.

## Phase 7: Subsystem

**Step 7.1.** Record: `tools/lib/bpf` is userspace libbpf, shipped with
the kernel and linked by bpftool and sched_ext. Criticality is IMPORTANT
for BPF users, not core kernel.

**Step 7.2.** Record: The file is actively developed (arena, struct_ops,
token probing). The Debian parser itself has been stable since 2023;
this bug is an incomplete format assumption in that old code, not a bug
in code added after 7.3 branched.

## Phase 8: Impact and risk

**Step 8.1.** Record: Userspace, distro-specific. Affected when the
running kernel's `utsname.version` contains `Debian X.Y` with no patch
component and `utsname.release` is also not `X.Y.Z`. Confirmed for
Debian experimental images `linux-image-7.2-amd64` (`7.2-amd64`) and
`7.1-amd64`. Ubuntu is handled earlier via `/proc/version_signature`.
Debian stable/backports point releases such as `Debian 7.3.6-1` already
parse correctly and are not the broken case.

**Step 8.2.** Record: Trigger is every BPF object load that needs
`LINUX_KERNEL_VERSION`, on those Debian kernels. Not timing-dependent.
An unprivileged user cannot crash the kernel with it; a user who can
load BPF sees the load fail.

**Step 8.3.** Record: Failure mode is userspace `-EINVAL` while
resolving the extern, so BPF applications do not load (bpftune tuners,
sched_ext schedulers that reference the symbol). The kernel does not
oops. Severity is HIGH for those users (hard functional failure) and
MEDIUM against the stable bar (not a panic, corruption, or security
bug).

**Step 8.4.** Record: Benefit is high for that Debian kernel format and
zero for everyone else. Risk is very low (a few lines, old path
preserved, patch context identical). Benefit outweighs risk.

## Phase 9: Synthesis

**For backporting**
- Confirmed user bug: both version strings fail to parse,
  `get_kernel_version()` returns 0, and libbpf aborts the load with
  `-EINVAL`.
- The parser and the failing extern path both exist in 7.3.6.
- The fix returns `KERNEL_VERSION(major, minor, 0)`, which is the real
  `LINUX_VERSION_CODE` for these `X.Y~rc` kernels.
- `x.y.z` Debian strings, including a 7.3.6-style string, keep the old
  result.
- The patch applies with no dependencies. The libbpf maintainer applied
  the submitted v1.

**Against**
- Userspace only. This kernel does not consult `kern_version`.
- Debian marked the bug severity normal. Only two-component Debian
  versions are affected; a packaged 7.3.6 kernel whose version string is
  `Debian 7.3.6-1` already works.
- It landed in bpf-next rather than the bpf fixes tree, and nobody
  nominated it for stable on the list.
- Debian already shipped the same fix in standalone libbpf 1.8.0.
  Backporting still matters for the copy inside this kernel tree
  (bpftool, sched_ext, anything built from `tools/lib/bpf`).

**Stable checklist**
1. Obviously correct and tested? PASS. The parse logic matches the
   reported strings; a local `sscanf` check reproduced old=0,
   new=`0x70200`, and unchanged results for `4.19.260` and `7.3.6`.
   Maintainer applied v1 unchanged. No formal `Tested-by`.
2. Fixes a real bug that affects users? PASS. Debian #1144636, bpftune
   load failure.
3. Important? PASS, as an "oh, that's not good" functional failure: BPF
   objects that use a standard libbpf kconfig extern fail to load. Not a
   crash, corruption, or security issue.
4. Small and contained? PASS. One function, well under 100 lines.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. Blob `e40819465ddc7` matches.

**Exception category:** none. This is a plain bug fix, not a device ID,
quirk, DT update, build fix, or documentation fix.

The 7.3.6 tree contains the broken parser. On Debian kernels such as
`7.2-amd64`, libbpf cannot determine a kernel version and rejects BPF
programs that depend on `LINUX_KERNEL_VERSION`. The correction is local,
preserves existing three-component versions, and applies unchanged.

Verification:
- [Phase 1] Parsed subject and tags from the supplied message; only two
  `Signed-off-by` lines and one lore `Link`. No `Fixes:`, `Reported-by`,
  or `Cc: stable`.
- [Phase 2] Diff is `get_debian_kernel_version()` in
  `tools/lib/bpf/libbpf_probes.c` only. Read the current function at
  lines 63–101.
- [Phase 2] Local `sscanf` test: `Debian 7.2~rc7-1~exp1` old=0
  new=`0x70200`; release `7.2-amd64` fallback=0; `Debian 4.19.260-1`
  stays `0x41404`; `Debian 7.3.6-1` stays `0x70306`.
- [Phase 3] `git blame`: parser introduced by `d1d7730ff8756`
  (2023-02-06). `git merge-base --is-ancestor` exit 0.
- [Phase 3] `git show d1d7730ff8756`: Debian release `4.19.0-23-amd64`
  vs version `4.19.269-1`; added because kprobe version checks failed on
  old Debian kernels.
- [Phase 3] `git log --oneline -30 -- tools/lib/bpf/libbpf_probes.c`: no
  other Debian parser fix. No Sudip commits under `tools/lib/bpf/`.
- [Phase 4] `b4 dig -c 7bf591f26545`: v1 only, https://patch.msgid.link/
  20260831134537.1227914-1-sudipm.mukherjee@gmail.com
- [Phase 4] `b4 dig -a`: single revision, 2026-08-31. `b4 dig -w`: BPF
  maintainers and `bpf@vger.kernel.org` were recipients.
- [Phase 4] Openwall copy of the submission matches the committed diff.
  LKML archive: applied to bpf-next by Andrii Nakryiko. Patchew: CI bot
  suggested a `Fixes:` tag; no NAK.
- [Phase 4] Debian SOAP `get_bug_log` for bug 1144636: severity normal,
  `uname -r` `7.2-amd64`, bpftune `-EINVAL` on `LINUX_KERNEL_VERSION`.
  Closed in libbpf 1.8.0-1~exp1.
- [Phase 4] lore stable search returned no thread about this patch.
- [Phase 5] `git grep get_kernel_version`: callers at `libbpf.c:1570`,
  `libbpf.c:8960`, `libbpf_probes.c:127`. `-EINVAL` on a zero version is
  at `libbpf.c:8960-8964`.
- [Phase 5] `include/uapi/linux/bpf.h:1616` says `kern_version` is not
  used. No `kern_version` matches under `kernel/bpf`.
- [Phase 5] `LINUX_KERNEL_VERSION` is used by
  `tools/sched_ext/include/scx/common.bpf.h` and `compat.bpf.h`.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Makefile `7.3.6`. `git rev-
  parse HEAD:tools/lib/bpf/libbpf_probes.c` = `e40819465ddc7…`, the
  patch's index. `7bf591f26545` is not in HEAD.
- [Phase 8] Failure mode verified from the Debian report and from
  `bpf_object__resolve_externs()`, not inferred.
- UNVERIFIED: No separate `Tested-by` beyond the Debian reporter's trace
  and the maintainer applying the patch. No stable-list discussion
  found.

**YES**

 tools/lib/bpf/libbpf_probes.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/tools/lib/bpf/libbpf_probes.c b/tools/lib/bpf/libbpf_probes.c
index e40819465ddc7..5acf0f84a40a1 100644
--- a/tools/lib/bpf/libbpf_probes.c
+++ b/tools/lib/bpf/libbpf_probes.c
@@ -62,7 +62,7 @@ static __u32 get_ubuntu_kernel_version(void)
  */
 static __u32 get_debian_kernel_version(struct utsname *info)
 {
-	__u32 major, minor, patch;
+	__u32 major, minor, patch = 0;
 	char *p;
 
 	p = strstr(info->version, "Debian ");
@@ -71,10 +71,13 @@ static __u32 get_debian_kernel_version(struct utsname *info)
 		return 0;
 	}
 
-	if (sscanf(p, "Debian %u.%u.%u", &major, &minor, &patch) != 3)
-		return 0;
+	if (sscanf(p, "Debian %u.%u.%u", &major, &minor, &patch) == 3)
+		return KERNEL_VERSION(major, minor, patch);
 
-	return KERNEL_VERSION(major, minor, patch);
+	if (sscanf(p, "Debian %u.%u", &major, &minor) == 2)
+		return KERNEL_VERSION(major, minor, patch);
+
+	return 0;
 }
 
 __u32 get_kernel_version(void)
-- 
2.53.0

