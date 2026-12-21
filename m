Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873648;
	b=SYY4G45gl798JLhj+s2ArqD6kOO3uKyr1fDLDVSPGF7wOWhcrOdH2+En7anqdbtW8Kah
	 NZoxT1vIoKyNQFqfqim1YxsvDbZUju2Oin1RkXCvoVpMBqiNW03KAl3/7oKx+iptfjh7W
	 CesGtXr6wxAVB7gWXqIRh/zm3OdIjyZQpiwukUY5kflFSjTvP1BnLux+4YSnhsyaVBMnb
	 27W96GSB/y03u+vj+J1pwWyFNld9xiRHQj1NNLCmsaa8XwvSKV7VuTWI4CSnWCd99X6aE
	 BuZ2GIOYY3ROfUOUuDBKPl0ad1ysCuqnNqAUGaP5CQQnl/0e+Rn0AMWCvJIFgM+W46Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873648;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=mbmy82hhz0W4kyat0ihdrIfL8PWVynkc71W/IwPI49g=;
	b=rmXoSmDkWTzd2+Y+H1o+o+m+rUV71Yv1USYZ3mWHLrGer2M/eEJOe8BGMCg7MB+HK9OL
	 aPrY3rC2fZ5YEk3/nLm8FKusVRc7ZEqdwRNbWJhHPUXDEMJvZc+QeoUtlpSbxQ/98g2H6
	 FrfqVi87V80KlCxSvFx+vtdpE18XTeTQfXNN77Mh9vjnAXaRQFRZu9qihCzq5DdkqsVx7
	 AP28Q3/PS95Gv7EB9ucNYYqJGpw00f9TC6o81nTqq4OyoSDa4MVWECx8UGKChVb2Zpt7L
	 x5ALB0a188zea4aQnE18MdapevLirRfsIGWgrQL3ngxt0M0Ngyl+GzPG52i5TA/PWMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FaTcBUwR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D602607B8E1;
	Mon, 21 Dec 2026 17:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FaTcBUwR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CCD01F000DB;
	Mon, 21 Dec 2026 17:20:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873648;
	bh=mbmy82hhz0W4kyat0ihdrIfL8PWVynkc71W/IwPI49g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FaTcBUwR/o3NxdURPIszVYUsYnMRQPWye38cn1htFN2HAtcYL8WN/k43WWBg9TP/U
	 x/PCFAgaZfdpH35Id4xtflBDENOtXGC2/9G5CygRVY1MEPhIJyzs8VbVmYU66rCDXI
	 ZSu3h7jiWoDqyiyv1UqWwwcWQzdxgsg6YLfY3h6NzkRRYrTS/FzXpFYvUjSDzdS5yj
	 fvOECG+kBwPFZKa1FvmyEwvo282xe9ZUYeg5aoCVE7fAntJhdHYWFjj0a1g8b7DyQN
	 xd1Sp5CvbMMA9Sx137XHtHTjiMRMTZQounDx5ItvX6nPjFtKTKEd3CoYjIZesP3hYf
	 I5IEOU/snPvYg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] selftests: forwarding: use KHDR_INCLUDES in CFLAGS
Date: Mon, 21 Dec 2026 11:52:40 -0500
Message-ID: <20261221171316.1184659-245-sashal@kernel.org>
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

From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>

[ Upstream commit f1f4394a8bb466f05acd143057fbe2c5f6ed67a4 ]

KHDR_INCLUDES is typically used to include headers from the kernel
source directory instead of only relying on the ones from the host: they
can be missing or outdated.

The kselftest doc recommends assigning KHDR_INCLUDES to CFLAGS in a
target Makefile. lib.mk will set KHDR_INCLUDES to "-isystem
$(top_srcdir)/usr/include" if the user didn't set it, e.g. if the kernel
was built in a different build directory.

Other net targets have KHDR_INCLUDES added to their CFLAGS.

Link: https://docs.kernel.org/dev-tools/kselftest.html#contributing-new-tests-details
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Reviewed-by: Ilya Maximets <i.maximets@ovn.org>
Link: https://patch.msgid.link/20260904-net-sft-nf-khdr_includes-v1-2-92455af428e9@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `f1f4394a8bb4` to the checked-out **Linux v7.3.6** tree. I
reproduced a build failure in its `ipmr` forwarding selftest. With older
multicast-routing headers in the compiler’s system search path, the
unpatched build failed on undefined `MRT_FLUSH` and `MRT6_FLUSH`. The
exact candidate patch built the same source successfully. GCC’s header
trace confirmed that it selected the kernel tree’s exported headers.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `selftests: forwarding`. Action `use`. The intent is
to pass the configured kernel-header include path to the forwarding
selftest compiler. |
| 1.2 | The committed trailers, in order, are `Link` to the kselftest
documentation, `Signed-off-by: Matthieu Baerts (NGI0)
<matttbe@kernel.org>`, `Reviewed-by: Ilya Maximets
<i.maximets@ovn.org>`, `Link` to the patch submission, and `Signed-off-
by: Jakub Kicinski <kuba@kernel.org>`. There are no other committed
trailers. [Documentation](https://docs.kernel.org/dev-
tools/kselftest.html#contributing-new-tests-details) ·
[Submission](https://patch.msgid.link/20260904-net-sft-nf-
khdr_includes-v1-2-92455af428e9@kernel.org) |
| 1.3 | The author identifies missing or outdated host headers as the
problem. The target omits `KHDR_INCLUDES` from `CFLAGS`, so setting the
header directory in the selftest build system does not pass it to GCC.
The message gives no compiler diagnostic or affected version. |
| 1.4 | The subject reads like Makefile consistency work. The before-
and-after build establishes that it fixes a compilation failure. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, one hunk, two insertions, zero deletions. The
additions are `CFLAGS += $(KHDR_INCLUDES)` and a blank line. No function
changes. [Forwarding Makefile](/home/sasha/linux-
cve/tools/testing/selftests/net/forwarding/Makefile:1) |
| 2.2 | Before the patch, the normal `ipmr.c` compile command omitted
the configured kernel-header directory. Afterward, it included
`-isystem` with that directory. The change affects compilation of the
generated test executable. |
| 2.3 | Build-system correctness. `ipmr.c` uses IPv4 and IPv6 multicast-
routing definitions that older host headers can lack. Both sets of
definitions were missing in the controlled failing build. [IPv4
use](/home/sasha/linux-
cve/tools/testing/selftests/net/forwarding/ipmr.c:66) · [IPv6
use](/home/sasha/linux-
cve/tools/testing/selftests/net/forwarding/ipmr.c:96) |
| 2.4 | The fix is surgical. `+=` preserves the target’s other flags and
uses the existing selftest header-selection mechanism. Both the default
path and an explicitly configured path worked in testing. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes the `TEST_GEN_PROGS := ipmr` entry to
`05068eaa67b2`, which introduced the C test without the include flag.
Its first mainline release was v7.1, verified by ancestry across the
release boundary. [Target declaration](/home/sasha/linux-
cve/tools/testing/selftests/net/forwarding/Makefile:136) |
| 3.2 | The committed message has no `Fixes` trailer. The **posted v1**
did name `05068eaa67b2`. Inspecting that commit confirmed the Makefile
omission, and `git merge-base --is-ancestor` confirmed it is in local
`HEAD`. Subsequent commit `e02bf5e7aa4a` extended the test to IPv6.
[Posted patch](https://lore.kernel.org/all/20260904-net-sft-nf-
khdr_includes-v1-2-92455af428e9@kernel.org/) |
| 3.3 | The latest local change to the forwarding Makefile is the
addition of `ipmr`. The IPv6 extension changed `ipmr.c`. The candidate
was patch 2/2, and patch 1/2 changed only the netfilter Makefile. |
| 3.4 | Baerts is listed as an MPTCP maintainer. His local networking-
selftest history includes MPTCP, OpenVPN, and Open vSwitch changes. He
also authored the companion netfilter header fix.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:19210) |
| 3.5 | The required `KHDR_INCLUDES` support exists locally in `lib.mk`.
The forwarding patch applied and built independently of the netfilter
patch. [Shared header selection](/home/sasha/linux-
cve/tools/testing/selftests/lib.mk:77) |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the submission by patch ID. Its revision search
found v1 only. Maximets supplied his review on patch 2/2. The thread
contained no forwarding objection or reviewer request for stable.
Kicinski attributed a CI interruption to a separate Rust build picking
up the wrong worktree. [Review](https://lore.kernel.org/all/4c350065-
7efa-4301-b287-95c1c554d427@ovn.org/) · [CI explanation](https://lore.ke
rnel.org/all/20260904115127.1c316a33@kernel.org/) |
| 4.2 | `b4 dig -w` confirmed recipients included networking maintainer
Jakub Kicinski, kselftest maintainer Shuah Khan, reviewer Ilya Maximets,
`netdev`, and `linux-kselftest`. Maximets is listed as an Open vSwitch
maintainer. [Submission](https://lore.kernel.org/all/20260904-net-sft-
nf-khdr_includes-v1-2-92455af428e9@kernel.org/) |
| 4.3 | Maximets’s original report specifically concerned **netfilter**.
He needed `USERCFLAGS` to pick up a UAPI change. Baerts identified the
same omission in forwarding. The report establishes one netfilter
reporter. The forwarding failure is independently verified by the local
build below. [Original report](https://lore.kernel.org/all/275ba183-
49fd-45b1-881d-0f362b4c74c0@ovn.org/) · [Author’s follow-up](https://lor
e.kernel.org/all/d456834a-3b3b-4c6b-9c36-d71f7faf5d2d@kernel.org/) |
| 4.4 | The two patches update separate Makefiles. The cover letter
identifies CI and developers validating stable kernels as intended
beneficiaries. [Series cover
letter](https://lore.kernel.org/all/20260904-net-sft-nf-
khdr_includes-v1-0-92455af428e9@kernel.org/) |
| 4.5 | Stable-archive searches for the exact subject and for `ipmr`
with `KHDR_INCLUDES` returned no matches. A control query for the local
kernel release returned results. No stable-specific objection or
nomination surfaced in those searches. |

### Phase 5 — Build path and reachability

| Step | Record: |
|---|---|
| 5.1 | No C function is modified. The affected build target is `ipmr`,
the sole entry in forwarding’s `TEST_GEN_PROGS`. |
| 5.2 | The selftests Makefile lists `net/forwarding` and invokes its
submake. A developer can also invoke the directory Makefile directly.
[Parent target](/home/sasha/linux-
cve/tools/testing/selftests/Makefile:89) · [Submake](/home/sasha/linux-
cve/tools/testing/selftests/Makefile:232) |
| 5.3 | Forwarding includes `../../lib.mk`. Its `all` target depends on
the generated programs, and its C pattern rule invokes `$(LINK.c)`. The
compiler traces confirm the resulting flags. [Build
dependency](/home/sasha/linux-cve/tools/testing/selftests/lib.mk:100) ·
[Compile rule](/home/sasha/linux-cve/tools/testing/selftests/lib.mk:223)
|
| 5.4 | The path is selftest build → forwarding submake → `ipmr.c` →
compiler header lookup. It is reachable by an ordinary build user. The
failure occurs before the test runs. |
| 5.5 | The local `net`, `net/mptcp`, and `net/openvswitch` Makefiles
already include `$(KHDR_INCLUDES)` in `CFLAGS`. [Networking
example](/home/sasha/linux-cve/tools/testing/selftests/net/Makefile:5) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe --exact-match HEAD` and `make -s kernelversion`
identified **v7.3.6**, commit `1a0388846138`. This checkout contains
both `ipmr.c` and the Makefile omission. |
| 6.2 | The local Makefile and the candidate’s parent have the identical
blob `bbaf4d937dd8b`. `git apply --check` passed. No backport adjustment
is required. |
| 6.3 | File history and the current compiler command show that no
equivalent fix is effective here. The unpatched native build read both
multicast-routing headers from `/usr/include/linux`. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** for production impact. The changed file builds
userspace networking selftests. Its direct consumers are people and CI
systems building forwarding tests. |
| 7.2 | The last 20 directory commits show active work, including
multicast and bridge tests, an IPv6 selftest fix, and the IPv6 extension
to `ipmr`. The individual Makefile has had no change since `ipmr` was
added. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is builders of `net/forwarding` whose
default headers lack definitions needed by `ipmr`, or who need to select
headers from a separate kernel build directory. |
| 8.2 | A normal unprivileged build triggered the failure when given
older multicast-routing headers. This host’s native headers were
sufficiently recent for the unpatched build to succeed. The frequency
across build environments is unverified. |
| 8.3 | **MEDIUM** severity. Compilation fails and the builder loses the
`ipmr` test executable. The observed failure is confined to the selftest
build. |
| 8.4 | The benefit is concrete for affected builders. Regression risk
is low because the patch adds one existing include-path variable to one
test Makefile. The successful builds with both supported path selections
favor backporting. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the reproduced failure,
successful patched builds, exact preimage match, and lack of a
prerequisite patch. The limiting factors are the narrow build-only
impact and the successful baseline on a host with suitable headers. The
number of affected forwarding users is unknown, and runtime packet
forwarding was not tested.

**9.2 Record:** Applying the requested criteria to v7.3.6 gives the
following results. The local stable rules explicitly include build
errors. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15)

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | GCC traced the intended
headers and linked `ipmr` with both path selections. |
| 2. Real bug affecting users | PASS | An unprivileged build of the
local test failed with genuine older UAPI headers. |
| 3. Important issue | PASS | The error prevents compilation of the
forwarding test executable in the affected environment. |
| 4. Small and contained | PASS | One Makefile, one functional line and
one blank line. |
| 5. No new features or APIs | PASS | Only compiler include-path
selection changes. |
| 6. Applies to the local tree | PASS | Identical preimage and clean
application check. |

**9.3 Record:** The applicable exception is a **build fix**.

**9.4 Record:** The verified build failure and low-risk, standalone
correction justify backporting to this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Exact-subject, path-limited history lookup located `f1f4394a8bb4`.
`git show` verified the subject, body, author, and complete committed
trailers. |
| 2 | `git show --patch --stat` and `git diff-tree --numstat` verified
the sole hunk and `+2/−0` count. Read the referenced definitions in
`ipmr.c` and the local UAPI headers. |
| 3 | Blamed the Makefile insertion area, the generated-target
declaration, and the C include lines. Inspected the introducing commit,
checked ancestry against release tags and `HEAD`, and examined path-
limited file and author histories, the companion patch, and
`MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the 10-message patch
thread and used `b4 mbox` to retrieve the linked report’s 13-message
thread. Direct lore page fetches failed, but the mailbox retrievals and
public-inbox searches succeeded. Checked the linked documentation and
used a positive control for the stable-archive search. |
| 5 | Semcode was unavailable. Used `git grep` and read the parent,
target, shared, and sibling Makefiles. GCC’s `-H` output verified which
headers the build actually opened. |
| 6 | Checked the release with Git and Make, compared the two blob IDs,
searched local file history for an equivalent fix, and ran `git apply
--check`. The tracked forwarding files remained clean. |
| 7 | Read the last 20 forwarding-directory commits and the Makefile-
specific history to distinguish subsystem activity from changes to this
build rule. |
| 8 | Built as UID 1000. **Native, unpatched:** succeeded using host
headers. **Older headers, unpatched:** exported the two multicast-
routing headers from the v4.19 tag and supplied them through
`C_INCLUDE_PATH`; compilation failed on both flush definitions. **Same
setup, patched:** the exact candidate Makefile selected the checkout’s
exported headers and linked successfully. **Explicit `KHDR_INCLUDES`:**
the patched build selected a separate header directory and also linked
successfully. The v4.19 headers served only as build input. |
| 9 | Checked the six criteria against the local stable rules, patch
scope, application check, and build results. Fleet prevalence and
runtime behavior remain unverified and do not drive the decision. |

**YES**

 tools/testing/selftests/net/forwarding/Makefile | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testing/selftests/net/forwarding/Makefile b/tools/testing/selftests/net/forwarding/Makefile
index bbaf4d937dd8b..1bdfd141c0fb3 100644
--- a/tools/testing/selftests/net/forwarding/Makefile
+++ b/tools/testing/selftests/net/forwarding/Makefile
@@ -1,5 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0+ OR MIT
 
+CFLAGS += $(KHDR_INCLUDES)
+
 TEST_PROGS := \
 	bridge_activity_notify.sh \
 	bridge_fdb_learning_limit.sh \
-- 
2.53.0

