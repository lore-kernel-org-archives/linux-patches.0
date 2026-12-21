Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874131;
	b=Q7bITYyN7MtUEL9VBR9s/hiZAt+u8KUILOfR6thpmfUrbVfqhoRECNdoEH3kmPOv6HP3
	 HiMXeUmBu3WjYJp/1i/MZmheaXLBb5zwmgphqkqaAIvnGDJgELG3ZDFIaZheE9u+SSRp9
	 gmgpRd9no+J5+5daZhmveQqv87QLwl8ynxaX09IP402Q9bI+4Bp3z1Jn7nMwP5okMirom
	 UhLm0GTV6F0A6pXLhkcfNrIgiOmIEEfSYJVamLUbA8vnTKC1IKJixIgFUd0er6PlYRy/3
	 GeYZWhPZSnJKYK1eZCmCPu5jTmJSyZ6sduEeN988KMPOa9RyGzjYXhbVYY3XzWQiMow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874131;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=QfrMCm7XwyTU8qabrBV5GY/sclUnczJeG3HzOIVh4MA=;
	b=CHDSDR7jI9pqUFSqB1zi9326YOyHHCYb0ClurqWtG2qCG8Ls0Cfr3yRl3+ca0P00ufwD
	 dxGrhAUVVMIt8BlkQBmBaAHoVgqp0G86/VSqd+WKhNy6F6A8bXvUbbhV8ksvuHVEMdyoq
	 7mE03ossqwGkU822jUD+Q/CljSh7aFszA2jlrF0DnQ3qbUDHJAEmFObELuU5KMLW4Sxr3
	 BUTgyb//VFWFUz9HcrtyzAMqZk/I7okHirwNBZXzP/VrDaDUQrlcrSlgz1qxh41jZFDK6
	 rO+/4n/MSdjzs+3zEK75n+oelOmEf2RXaFU3+oGLNinsyru5PrK/H/BwHwuN3mLvv0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqNjTlfa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810CE606D417;
	Mon, 21 Dec 2026 17:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqNjTlfa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B06E1F008B4;
	Mon, 21 Dec 2026 17:28:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874131;
	bh=QfrMCm7XwyTU8qabrBV5GY/sclUnczJeG3HzOIVh4MA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NqNjTlfaJe9wXLhXu6wXCqYKOI8/Sh3ErQBjZPsC94yvyKspiLmex7JfMA+B6CA7l
	 IXDm+WSR5xqxHn2Vsp0w/IYN4dPX4+6RsqYsW98XO4gY72TJ5UbJ4IWGT+bcJXZRJ1
	 6pdM2VF37dk1NpsQE6kE0YukxGNgeahAfxiJ9lHtQQWhH7FivbCkPwRrBhTPRGTek7
	 juuz7rtKF+7l80lCY+WXa28HLVcmkOdgzjPxiywz5L8KmgReoZwuxHLvgrpnic8JYx
	 J8aVqq62oQfKb1X2/SE5f6bQvYpfnx9j61mroMnOcOSZ5YVcqPpI4a/heWzj7yHlc/
	 2qY2ZQ7ABCIUQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Eva Kurchatova <eva.kurchatova@virtuozzo.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	daniel@iogearbox.net,
	andrii@kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] samples/bpf: Build the BPF programs with -fms-extensions
Date: Mon, 21 Dec 2026 11:56:50 -0500
Message-ID: <20261221171316.1184659-495-sashal@kernel.org>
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

From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>

[ Upstream commit 12aa64bbce1247d24f410843e2b71dbc8316e3e7 ]

Commit 835a50753579 ("selftests/bpf: Add -fms-extensions to bpf build
flags") gave the selftests the flag because the kernel is built with
it, and the generated vmlinux.h carries anonymous members declared by
tag:

  struct slab {
  	...
  	struct freelist_counters;
  };

samples/bpf did not get it. clang without the flag reads such a line as
a declaration that declares nothing, one warning per line for every
sample that includes vmlinux.h:

  ./vmlinux.h:34528:3: warning: declaration does not declare anything
  [-Wmissing-declarations]

and lays the struct out without the member, so the BTF of the object
describes a struct the kernel does not have, and a program that touches
the member does not build at all.

Add the flag, and -Wno-microsoft-anon-tag with it, the way the
selftests do.

Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20260925154937.3677406-1-eva.kurchatova@virtuozzo.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport commit `12aa64bbce12` to the checked-out Linux v7.3.6 tree.**
With a header generated from this checkout’s own `struct slab`, the
existing sample flags produced BTF that described a 64-byte kernel
structure as 48 bytes. They also caused Clang to reject access to its
`freelist` member. The proposed one-line change corrected both results
and passed `git apply --check` without adjustment.

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `samples/bpf` is the subsystem and “Build” is the
action. The stated intent is to compile BPF samples with the C dialect
their generated kernel header requires. |
| 1.2 Tags | `Signed-off-by: Eva Kurchatova
<eva.kurchatova@virtuozzo.com>` and `Signed-off-by: Alexei Starovoitov
<ast@kernel.org>`. The sole other trailer is the `Link` to the [original
submission](https://patch.msgid.link/20260925154937.3677406-1-
eva.kurchatova@virtuozzo.com). |
| 1.3 Body | The author reports that Clang warns about a tagged
anonymous member in `vmlinux.h`, omits it from the enclosing structure,
and rejects code that accesses the member. The body cites selftests
commit `835a50753579` as precedent and names no affected release. |
| 1.4 Hidden fix | The build-oriented subject understates the effect.
Suppressing a warning alone would leave the layout wrong. The dialect
flag restores the member, as the compiler and BTF tests below verified.
|

## Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `samples/bpf/Makefile`, **+1/−0**. One hunk
changes the `$(obj)/%.bpf.o` pattern rule. No C function changes. |
| 2.2 Before and after | The normal `.bpf.c` compilation invokes `clang
-g -O2 --target=bpf`. The patch adds `-fms-extensions -Wno-microsoft-
anon-tag` to that invocation. This rule compiles the BPF object side of
the samples. [Sample build rule](/home/sasha/linux-
cve/samples/bpf/Makefile:342) |
| 2.3 Mechanism | Without the extension, Clang treats `struct
freelist_counters;` inside `struct slab` as a declaration that
contributes no member. `-fms-extensions` restores anonymous embedding.
Testing that flag alone produced the correct layout and a `-Wmicrosoft-
anon-tag` diagnostic. The second flag suppressed that specific
diagnostic. |
| 2.4 Quality | Both flags serve a verified purpose. Their scope is one
compiler invocation, and the local BPF selftests use the same pair. All
13 affected sample objects compiled with the change. [Selftest
flags](/home/sasha/linux-cve/tools/testing/selftests/bpf/Makefile:472) |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `3f19956010d2` introduced the sample rule in the v5.15
development cycle. `3993ca9d6495` introduced the specific anonymous
`freelist_counters` member in the v6.19 development cycle. Both are
ancestors of local `HEAD`. The second commit establishes when the
demonstrated slab case became relevant. |
| 3.2 Fixes target | There is no `Fixes` trailer. I inspected the body’s
cited commit, `835a50753579`. It added these two flags to the selftests
alone and is an ancestor of this checkout. |
| 3.3 File history | The local Makefile history includes `548762f05d19`
for LoongArch compilation and `94f53edc64e1` for `VMLINUX_BTF` path
selection. The local file still has the original flag omission. Its
entire contents match the candidate’s upstream parent. |
| 3.4 Author | The path-limited author search through the candidate
found this submission and no other Eva Kurchatova commit in the BPF
paths searched. Alexei Starovoitov, who signed off and committed it, is
a listed maintainer for `samples/bpf/`. [BPF
maintainers](/home/sasha/linux-cve/MAINTAINERS:4950) |
| 3.5 Dependencies | The added line references no new variable, helper,
generated file, or API. The selftests change provides precedent. The
candidate applied and built independently. |

## Phase 4 — Mailing list and reports

| Step | Record: |
|---|---|
| 4.1 Original discussion | `b4 dig` matched the submission by exact
patch ID. `-a` found one revision, v1. Both the saved thread and the
directly fetched lore thread contained only the submission. Neither
contained a reviewer objection, requested change, or stable nomination.
[Original thread](https://lore.kernel.org/bpf/20260925154937.3677406-1-
eva.kurchatova@virtuozzo.com/) |
| 4.2 Recipients | `b4 dig -w` confirmed that the recipients included
BPF maintainers Alexei Starovoitov, Daniel Borkmann, Andrii Nakryiko,
Eduard Zingerman, and Kumar Kartikeya Dwivedi, along with the BPF, LLVM,
and Linux kernel lists. The commit records Alexei’s sign-off and
contains no `Reviewed-by` or `Tested-by` trailer. |
| 4.3 Bug report | The linked submission contains the compiler
diagnostic. A lore search for the diagnostic, `freelist_counters`, and
`samples/bpf` returned the submission itself. I found no independent
reporter or verified count of affected users. |
| 4.4 Series | The original subject was `[PATCH bpf-next]`, unnumbered.
Revision and author searches found a standalone patch. |
| 4.5 Stable discussion | **Unverified.** The stable archive’s direct
search returned HTTP 403, including on retry. Stable-list-filtered
mailbox queries returned HTTP 404, and a separate web search found no
result. I gave this no weight in the verdict. |

## Phase 5 — Build-path analysis

| Step | Record: |
|---|---|
| 5.1 Changed functions | None. The changed executable logic is the
`.bpf.o` make recipe. |
| 5.2 Callers | The checkout contains 13 `samples/bpf/*.bpf.c` files.
They include `vmlinux.h` directly or, for `xdp_sample.bpf.c`, through
`xdp_sample.bpf.h`. The build reached the affected rule for all 13. |
| 5.3 Callees | The prerequisite rule runs `bpftool btf dump ... format
c` or copies a supplied `VMLINUX_H`. Clang then compiles the sample
against that header. The XDP skeleton rules subsequently consume the
compiled objects. [Header generation and object
rules](/home/sasha/linux-cve/samples/bpf/Makefile:313) |
| 5.4 Reachability | The documented user entry point is `make
M=samples/bpf`. An ordinary user can reach the fault by compiling a
sample. I ran the builds as UID 1000 without loading a BPF program.
[Build instructions](/home/sasha/linux-cve/samples/bpf/README.rst:59) |
| 5.5 Sibling patterns | The selftests already pass both flags. The
local kernel build also selects an anonymous-member dialect through
`CONFIG_CC_MS_EXTENSIONS`. The separate legacy sample `%.o` recipe has
its own compiler pipeline. [Kernel dialect selection](/home/sasha/linux-
cve/Makefile:814) |

## Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138e`. The sample rule omits both flags and `mm/slab.h`
contains the tagged anonymous member. I compiled a reference object
against this checkout and generated a BTF header from it to test that
exact declaration. [Local slab definition](/home/sasha/linux-
cve/mm/slab.h:124) |
| 6.2 Backport difficulty | **Clean apply.** The local Makefile and the
upstream parent both have blob ID `95a4fa1f1e447`. `git apply --check`
passed on the actual candidate diff. |
| 6.3 Equivalent fix | The local selftest Makefile has the fix for its
own builds. Inspection of the sample command, its file history, and an
unmodified sample build confirmed that those flags do not reach this
rule. |

## Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. It affects the
optional BPF sample build. The modified file contains no running-kernel
BPF or allocator code. |
| 7.2 Activity | The latest 20 local `samples/bpf` history entries show
intermittent maintenance, including compilation fixes, removals, and
cleanups. The sample recipe predates the slab declaration that exposes
the defect. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | People compiling BPF samples against a generated
kernel header containing tagged anonymous members. |
| 8.2 Trigger | Including the header is enough to produce the warnings.
Accessing a field supplied by the discarded member produces a hard
compilation error. Both conditions were demonstrated with Clang 21.1.8
targeting BPF. |
| 8.3 Severity | **MEDIUM, build correctness.** All 13 shipped sample
objects built before and after. Using the host’s full BTF as input, they
produced 117 `-Wmissing-declarations` warnings before and zero after.
None of those objects emitted `struct slab`. A separate test against the
**v7.3.6 checkout’s own definition** verified the incorrect BTF and the
hard member-access failure. |
| 8.4 Risk versus benefit | **Low regression risk, concrete benefit.**
One recipe gains the flag pair already used by selftests. All affected
objects built, the measured layout matched the kernel reference, and
member access compiled. Cross-architecture and other compiler-version
testing remain unverified. |

The local reference test distinguishes the compiler bug from the
warnings observed in the shipped samples. Offsets below are in bytes.

| v7.3.6 reference test | `sizeof(struct slab)` | `__page_type` offset |
`slab->freelist` |
|---|---:|---:|---|
| Kernel reference BTF | 64 | 48 | Member present |
| BPF compilation with existing flags | 48 | 32 | Compile error |
| BPF compilation with candidate flags | 64 | 48 | Compiles |

## Phase 9 — Stable rules and decision

**9.1 Record:** The case for backporting rests on a measured type-layout
error, a verified compilation failure, successful builds of all affected
sample objects, and an exact preimage match. The limiting evidence is
that the shipped samples compiled before the patch and did not directly
exercise the slab member. Independent user impact, broader toolchain
coverage, and stable-list discussion remain unverified.

**9.2 Record:** The local stable rules explicitly recognize build
errors. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:17)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The corrected BTF matches the
kernel reference, member access compiles, and all 13 sample objects
build. |
| Fixes a real user-facing bug | PASS | An ordinary build emitted the
reported warnings, and the checkout-derived header reproduced the
compiler error. |
| Important issue | PASS | Silently incorrect type metadata and a hard
build failure meet the build-fix criterion. |
| Small and contained | PASS | One added line in one Makefile recipe. |
| No new feature or API | PASS | Only compiler options for existing
targets change. |
| Applies to the local tree | PASS | Identical parent blob and
successful `git apply --check`. |

**9.3 Record:** The applicable exception is a **build fix**.

**9.4 Record:** Backport the upstream change unchanged to this checkout.

## Verification

- **Phase 1.** Located `12aa64bbce12` by a path-limited subject search
  and read `git show --format=fuller`. The subject, message, author,
  sign-offs, and link matched the supplied candidate.
- **Phase 2.** Inspected the upstream patch, local sample recipe,
  selftest flags, and kernel dialect selection. Tested the original
  flags, the extension alone, and the candidate pair to distinguish
  layout correction from warning suppression.
- **Phase 3.** Ran line-limited blame on the sample Makefile,
  `mm/slab.h`, and the selftest Makefile. Inspected the introducing and
  cited commits. Bounded release-tag ancestry checks established the
  introduction cycles, and `git merge-base --is-ancestor` confirmed
  local presence. Path-limited file, subject, and author searches
  supplied the history above.
- **Phase 4.** Ran `b4 dig`, `-a`, `-w`, and `-m`. Read the saved
  mailbox and the separately fetched compressed lore thread. Both
  contained one message. Author and diagnostic queries found the
  original patch. The stable-list searches had the access limitations
  recorded in step 4.5.
- **Phase 5.** Enumerated the tracked `.bpf.c` files, traced their
  includes, and read the documented build entry point, header-generation
  rule, Clang invocation, and skeleton dependencies. Source searches
  found no direct use of the slab type or its freelist in those
  programs.
- **Phase 6.** Checked the kernel version and `HEAD`, compared Makefile
  blob IDs, inspected the local declaration, and ran `git apply
  --check`. The working-tree Makefile and slab header remained
  unchanged.
- **Phase 7.** Read the `BPF [GENERAL]` entry in `MAINTAINERS` and the
  latest 20 path-limited `samples/bpf` history entries.
- **Phase 8.** Built all 13 object targets through Kbuild in temporary
  copies of the checkout’s samples, using the running host’s full BTF.
  Both builds exited successfully. Separately compiled the checkout’s
  own `mm/slab.h` into a reference object, encoded its BTF with
  `pahole`, generated its C header with `bpftool`, and compared Clang’s
  emitted BTF and member-access diagnostics. The two tests used distinct
  BTF inputs as identified above. [Original build log](/tmp/bpf-cflags-
  review.iZnaev0u/before-build.log) · [Patched build log](/tmp/bpf-
  cflags-review.iZnaev0u/after-build.log)
- **Phase 9.** Checked the measured results and patch scope against the
  local stable rules, including their explicit build-error criterion.
  All verification commands finished before the decision.

**YES**

 samples/bpf/Makefile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/samples/bpf/Makefile b/samples/bpf/Makefile
index 95a4fa1f1e447..c28e65046986d 100644
--- a/samples/bpf/Makefile
+++ b/samples/bpf/Makefile
@@ -342,6 +342,7 @@ $(obj)/xdp_router_ipv4.bpf.o: $(obj)/xdp_sample.bpf.o
 $(obj)/%.bpf.o: $(src)/%.bpf.c $(obj)/vmlinux.h $(src)/xdp_sample.bpf.h $(src)/xdp_sample_shared.h
 	@echo "  CLANG-BPF " $@
 	$(Q)$(CLANG) -g -O2 --target=bpf -D__TARGET_ARCH_$(SRCARCH) \
+		-fms-extensions -Wno-microsoft-anon-tag \
 		-Wno-compare-distinct-pointer-types -I$(srctree)/include \
 		-I$(srctree)/samples/bpf -I$(srctree)/tools/include \
 		-I$(LIBBPF_INCLUDE) $(CLANG_SYS_INCLUDES) \
-- 
2.53.0

