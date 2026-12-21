Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874979;
	b=Vx6sr+02jxSePaly30Jo0YRoBGNvBi+pjphEgQQvLnpv28yLs1joBepQUkc7/psLdAN7
	 ehJ2mSuqKtWJ7Bt2rPaEXniw+nnnvu79UrqXP8SzNG84jz/Ache/t2LbnTWicLq0v9Z5p
	 o01ZoqWxdcGxB9ldCD443rshcz2nV2bTCiR3mY85clTfMTAk/OVyQX6OrlFFMkBITlwj4
	 lNjhBO2HDGr7rWFCiJdAKZvvBYoqLFqWyCNO7eozwaNguqYFYxO5kG7lxGEwr7P6p9ovZ
	 GWiTngWwmykkxLeQniZZZ6jDtrT/SxbDcBsy9Es1NG6dG7xEUDnzVTatoKJvqcrMClg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874979;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=nQaHf/O1Q+xcX4esteko82fIGMxjGEo6VtIlOSNqyys=;
	b=bdxDXDnixnk3sSrDkZ+xE/n4/DkUr2tHKDHd7X8tLoqRCz3OHFjP5l7aL/1yT3/x/H9S
	 f7lUX3cJGrKTm5QkLzb2n1SIIPNPU6UHeReOy863YIbHRIhAT5TYQhgcg9c5wZeDRJOkM
	 /xg1JJUVUblWkvHApmB+19pEbRTi/actG0Nd3qVJhXVoFsODyqX+cj2TwVEZI4pE6kU0L
	 78r0P31eEk/QzkjDchtaawGI+7TgzGM0fWYhErBu1zLZ52nUqb7laSkIMkt/bExmwXqy9
	 JBt2IOqtDwXoV3el6ZVotUyFVOSyb4hugc+f6HBX+wtodolwcSUK7PM1jMpCzCd9vNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9krbetH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EDB2608682F;
	Mon, 21 Dec 2026 17:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9krbetH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06F021F000DD;
	Mon, 21 Dec 2026 17:42:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874978;
	bh=nQaHf/O1Q+xcX4esteko82fIGMxjGEo6VtIlOSNqyys=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W9krbetH1UPbyevp0U5N7rrqbZGl8zITFXUKWLH3E2uH3dEDYavJCNnFsId4KTWpv
	 2lu9Kd66PkDWKxAK+34q6psgjbxztQecphMd7fli9a1rMS0moFtfx5SA1FYXJTUVCx
	 8cD/Nyx8gnCj93GZ0RI3vX5xTVG3mgxuygd/+S5QOkhOb4nGN4FlWz7Lhb0TQiQUS0
	 5LJsBG6WrGlp7U0J6iwTyvNhtp7EtSURJOOyXwK1vyQiN7x+TeXv+buYSu5F8XGdsG
	 7931+NYq96n1Rzdyo/AvqOhi4cpO2QFf0y7WXhTpeu5Jil/99gnWEDiUdDAY6eYIeK
	 NiDMjwwEkFJfw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ian Rogers <irogers@google.com>,
	sashiko-bot@kernel.org,
	Namhyung Kim <namhyung@kernel.org>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] tools include: Add missing stdarg.h include
Date: Mon, 21 Dec 2026 12:04:47 -0500
Message-ID: <20261221171316.1184659-972-sashal@kernel.org>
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

From: Ian Rogers <irogers@google.com>

[ Upstream commit 8c74fcecb46c964af42385e492b43382ef0517d9 ]

Header file makes use of varargs but doesn't directly include stdarg.h.

Closes: https://lore.kernel.org/linux-perf-users/20260916062233.192271F000FF@smtp.kernel.org/
Reported-by: sashiko-bot@kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
Acked-by: Namhyung Kim <namhyung@kernel.org>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `8c74fcecb46c` to the checked-out v7.3.6 tree.** I reproduced
a build failure in the tree’s `bpf_jit_disasm` target with GCC 16.2 and
Debian binutils 2.25. GCC rejected `va_start` and `va_end` in
`fprintf_styled()`. With the candidate’s one-line include, the same
target compiled and linked against the same libraries. With the
installed binutils 2.47.50, both builds succeeded and produced byte-
identical executables.

## Verification

### Phase 1 — Commit message

- **1.1 Record:** `git show` identifies the subsystem as `tools
  include`, the action as `Add`, and the intent as supplying the header
  that declares the variadic interfaces used by the disassembly wrapper.
  [Original submission](https://lists.openwall.net/linux-
  kernel/2026/09/17/376)
- **1.2 Record:** The complete trailers are `Closes:` [Sashiko
  report](https://lore.kernel.org/linux-perf-
  users/20260916062233.192271F000FF@smtp.kernel.org/), `Reported-by:
  sashiko-bot@kernel.org`, `Signed-off-by: Ian Rogers
  <irogers@google.com>`, `Acked-by: Namhyung Kim <namhyung@kernel.org>`,
  and `Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>`. The
  commit carries no `Fixes:`, `Tested-by:`, `Reviewed-by:`, `Link:`, or
  stable `Cc:` trailer.
- **1.3 Record:** The body identifies the root cause directly. The
  header uses varargs without including `<stdarg.h>`. It gives no
  compiler diagnostic, affected version, or reproduction steps. The
  compiler diagnostics above come from the local build.
- **1.4 Record:** The subject sounds like include cleanup, but the
  before-and-after build establishes a functional fix. An existing tool
  fails to compile when its other headers do not supply the macros.

### Phase 2 — Diff and fix quality

- **2.1 Record:** `git diff --numstat` reports **one insertion, zero
  deletions**, all in `tools/include/tools/dis-asm-compat.h`. The single
  hunk changes the include block. It modifies no function body. [Local
  header](/home/sasha/linux-cve/tools/include/tools/dis-asm-compat.h:5)
- **2.2 Record:** Before the patch, the compiler reached the inline
  definition of `fprintf_styled()` after including `<stdio.h>` and
  `<dis-asm.h>`. After the patch, it first includes `<stdarg.h>`,
  supplying `va_list`, `va_start`, and `va_end` where they are used.
  [Wrapper body](/home/sasha/linux-cve/tools/include/tools/dis-asm-
  compat.h:18)
- **2.3 Record:** This is a build-portability defect. Debian binutils
  2.25 does not supply `<stdarg.h>` through `bfd.h` in the tested build.
  The resulting diagnostics point to lines 27 and 29 of the local
  wrapper. The inspected 2.28 and installed 2.47.50 headers supply the
  dependency indirectly, explaining why those builds pass.
- **2.4 Record:** The fix supplies the missing dependency at its point
  of use. Compilation of `bpf_jit_disasm.c` produced identical before-
  and-after object files with both 2.28 and 2.47.50 headers. The full
  2.47.50 builds also produced identical executables. Regression risk is
  very low.

### Phase 3 — Git history

- **3.1 Record:** `git blame -L 5,31` attributes the original includes,
  wrapper, and varargs operations to `a45b3d6926231`, *tools include:
  add dis-asm-compat.h to handle version differences*. `git merge-base
  --is-ancestor` places it in local `HEAD` and in v6.0-rc1, after v5.19.
  Its first mainline release was v6.0.
- **3.2 Record:** There is no `Fixes:` target. I inspected the blame-
  identified commit instead. It created the header to accommodate
  different binutils disassembler signatures.
- **3.3 Record:** Path-limited `git log -20` on local `HEAD` returns
  only the header’s creation. The same history at the candidate returns
  the creation and this fix. There is no intervening edit to reconcile.
- **3.4 Record:** Author-filtered logs show repeated perf contributions
  by Ian Rogers, including other perf fixes around the submission date.
  The local `MAINTAINERS` file lists him as a performance-events
  reviewer and lists Namhyung Kim and Arnaldo Carvalho de Melo as
  maintainers. [Maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:21389)
- **3.5 Record:** Function- and subject-filtered history revealed no
  prerequisite. The separate perf include reorder discussed in review,
  `f963226016450`, is outside local `HEAD`. The successful local build
  with only the candidate header verifies that the reorder is
  unnecessary for this fix.

### Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig -c 8c74fcecb46c` matched the original
  submission by patch ID. `b4 dig -a` returned one revision, v1. The
  thread saved with `b4 dig -m` contained the submission and three
  replies. Namhyung acknowledged it, Sashiko reported no further issue,
  and Arnaldo recorded its upstream disposition. The thread contains no
  objection or stable nomination. [Patch
  thread](https://lore.kernel.org/linux-perf-
  users/20260917040454.32916-1-irogers@google.com/) · [Maintainer
  acknowledgement](https://lists.openwall.net/linux-
  kernel/2026/09/19/391)
- **4.2 Record:** `b4 dig -w` listed Ian Rogers, Arnaldo Carvalho de
  Melo, Namhyung Kim, Jiri Olsa, Adrian Hunter, James Clark, `linux-
  perf-users`, `linux-kernel`, and Sashiko. Namhyung’s reply confirms
  his acknowledgement independently of the recipient list. [Original
  recipients](https://lists.openwall.net/linux-kernel/2026/09/17/376)
- **4.3 Record:** `b4 mbox` retrieved the linked report. Sashiko rated
  the issue low severity and raised a *possible* musl build failure
  after a perf include reorder. Ian initially called the issue minor.
  Namhyung identified the compatibility header as the proper place for
  the include. The exchange supplied neither a musl build log nor a
  count of affected users. The local binutils 2.25 reproduction
  independently establishes impact. [Bot
  report](https://lore.kernel.org/linux-perf-
  users/20260916062233.192271F000FF@smtp.kernel.org/) · [Namhyung’s
  reply](https://lore.kernel.org/linux-perf-users/aqrT8kgw9ob-
  ILOj@google.com/)
- **4.4 Record:** The report arose during review of patch 3/9 in a perf
  build series. The candidate was submitted separately as a single
  patch, consistent with the maintainer’s assessment and the successful
  standalone build. [Separate
  submission](https://lists.openwall.net/linux-kernel/2026/09/17/376)
- **4.5 Record:** Direct lore stable-list searches returned HTTP
  403/503, including a retry. A stable-list mirror returned zero matches
  for both the exact subject and the header name paired with `stdarg.h`.
  Wider stable-specific discussion remains **unverified** and carries no
  weight in the decision.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** No function changed. The inline definition that needs
  the include is `fprintf_styled()`. The adjacent
  `init_disassemble_info_compat()` passes callbacks to binutils
  according to its detected interface. I used `git grep` and source
  inspection because semcode was unavailable. [Compatibility
  wrappers](/home/sasha/linux-cve/tools/include/tools/dis-asm-
  compat.h:18)
- **5.2 Record:** `git grep` found four source files including the
  header. The standalone BPF disassembler, perf’s libbfd BPF disassembly
  path, and bpftool’s non-JSON libbfd path pass `fprintf_styled` as a
  callback. Objtool includes the header and passes its own styled
  callback. [Standalone tool](/home/sasha/linux-
  cve/tools/bpf/bpf_jit_disasm.c:70) · [perf](/home/sasha/linux-
  cve/tools/perf/util/libbfd.c:581) · [bpftool](/home/sasha/linux-
  cve/tools/bpf/bpftool/jit_disasm.c:274) · [objtool](/home/sasha/linux-
  cve/tools/objtool/disas.c:367)
- **5.3 Record:** `fprintf_styled()` starts a `va_list`, passes it to
  `vfprintf()`, ends it, and returns the print result. The compiler must
  parse the inline body even in the older binutils configuration, where
  the initialization wrapper discards the styled callback. [Header
  implementation](/home/sasha/linux-cve/tools/include/tools/dis-asm-
  compat.h:22)
- **5.4 Record:** The verified trigger is compiling the userspace
  target. Its source-level runtime chain is `main()` → `get_asm_insns()`
  → `init_disassemble_info_compat()`. Compilation fails before
  execution, so reproducing it requires neither a BPF program nor
  privileged kernel operations. [Build rule](/home/sasha/linux-
  cve/tools/bpf/Makefile:76) · [Call site](/home/sasha/linux-
  cve/tools/bpf/bpf_jit_disasm.c:307)
- **5.5 Record:** Nearby consumers illustrate the masking effect.
  Bpftool includes `<stdarg.h>` before the compatibility header. Local
  perf includes `debug.h` first, and `debug.h` includes `<stdarg.h>`.
  This accounts for why finding an include site alone does not establish
  that its build fails. [bpftool includes](/home/sasha/linux-
  cve/tools/bpf/bpftool/jit_disasm.c:18) · [perf include
  order](/home/sasha/linux-cve/tools/perf/util/libbfd.c:6) · [perf debug
  header](/home/sasha/linux-cve/tools/perf/util/debug.h:6)

### Phase 6 — Local-tree applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, at
  `1a0388846138`. The top-level Makefile agrees. The worktree header,
  `HEAD` header, and candidate parent all have blob ID
  `70f331e23ed3d0785201dc5a357301a4e0fc38c1`. The buggy input is an
  exact match. [Kernel version](/home/sasha/linux-cve/Makefile:2)
- **6.2 Record:** `git apply --check` passed for the actual upstream
  diff. No context adjustment, dependency, or manual backport is
  required. All build products and the test copy of the patched header
  were placed under `/tmp`.
- **6.3 Record:** Path-limited history and inspection of the local
  header found no equivalent fix. The unmodified target’s compile
  failure confirms the omission still matters in this checkout.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** for runtime criticality. The changed
  file is a shared host-tools header consumed by BPF tooling, perf, and
  objtool. The verified impact is the ability to build a shipped tool.
  [BPF tool target](/home/sasha/linux-cve/tools/bpf/Makefile:72)
- **7.2 Record:** A path-limited 20-commit log across the affected tools
  showed active maintenance, including recent perf include fixes
  `a0e83689c1f11` and `d37c6484852cc`. The compatibility header itself
  has had only its creation commit in the local history.

### Phase 8 — Impact and risk

- **8.1 Record:** The verified affected population is builders of
  `tools/bpf/bpf_jit_disasm` using binutils headers that leave the
  varargs macros undeclared. I verified one such environment using the
  archived Debian `2.25-5+deb8u1` development headers and matching
  libraries. [Debian binutils
  archive](https://archive.debian.org/debian/pool/main/b/binutils/)
- **8.2 Record:** The trigger was an ordinary Makefile build using GCC
  16.2 and those dependencies. It failed with the target’s normal
  warning flags. Replacing only the compatibility header made the build
  succeed. `readelf -d` confirmed the executable linked to
  `libopcodes-2.25-system.so` and `libbfd-2.25-system.so`.
- **8.3 Record:** **MEDIUM**, a complete build failure for the affected
  tool and configuration. The observed failure occurs during
  compilation. The reported musl/perf configuration was not
  independently reproduced.
- **8.4 Record:** The benefit is restoring a demonstrated failing build.
  The risk is very low given the single standard include, clean
  application, and byte-identical output in the passing configuration.
  The broader prevalence of the failing toolchain combination is
  unknown.

### Phase 9 — Stable rules and decision

- **9.1 Record:** Evidence for backporting includes the reproduced
  failure, successful compile and link after the fix, exact local source
  match, maintainer acknowledgement, and identical output on the newer
  toolchain. The limiting consideration is the narrow verified
  population. The musl-specific outcome, affected-user count, and wider
  stable-list history remain unverified.
- **9.2 Record:** The six requested criteria pass against the local
  stable rules. [Local stable-kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The include supplies the missing
macros. Before-and-after builds verified the fix. |
| Real bug affecting users | PASS | A shipped Makefile target failed to
compile against released binutils headers. |
| Important issue | PASS | The affected tool cannot be built. The rules
explicitly accept build errors. |
| Small and contained | PASS | One line added to one tools header. |
| No new feature or API | PASS | Only an include directive changes. |
| Applies to the local tree | PASS | Exact preimage match, clean apply
check, and successful patched build. |

- **9.3 Record:** The applicable exception is a **build fix**.
- **9.4 Record:** The demonstrated build failure and the successful one-
  line repair justify taking this commit in v7.3.6 as written.

**YES**

 tools/include/tools/dis-asm-compat.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/include/tools/dis-asm-compat.h b/tools/include/tools/dis-asm-compat.h
index 70f331e23ed3d..1e0586d8451b0 100644
--- a/tools/include/tools/dis-asm-compat.h
+++ b/tools/include/tools/dis-asm-compat.h
@@ -2,6 +2,7 @@
 #ifndef _TOOLS_DIS_ASM_COMPAT_H
 #define _TOOLS_DIS_ASM_COMPAT_H
 
+#include <stdarg.h>
 #include <stdio.h>
 #include <dis-asm.h>
 
-- 
2.53.0

