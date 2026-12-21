Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875003;
	b=Rzx9F4F6JO1y02Wlabr7kBEQfxbAxzwfT9r4qekah7T3hYydHKQcfLy4x+1g7msNoC8e
	 n4bg8TiIIWfno6lfe5mtuoY6zUbLrO6IaU77Wb/XuI4Hmphi17Nt+jwuRaKNFEybqk4af
	 RM3gc6UEh61RskxnXAL9aoGv8pbxbwpUdm3qkBalZToc4Qn4qGPu8gHkGheyxrfpJevnp
	 41xIqQqmy9TofyVrB8WpdLbDHHSAbc3yJPvo4PemLLXOwpToyxzf3MVGU+4n0Ue01b7h4
	 9PNGOTE/UiF81tS+FaUjRdEWYpCfDKpxHTcCFqjOUV1cv00G9/mo/CBl040vn0EPosg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875003;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=17rhRU4xNNfzMdE30kmyICNLpu1qlfzjHkcp02O70No=;
	b=zy6KTkyBlfBVZunYctnl9gj4yUW/SnY3+PB8hpJgv1Dxe1HypkfXDfWJsdEvkj7Jzfzd
	 P1h57YWYlM+RLFmRsDN1B3kWZvUnrVVJXGuGXY4OtOQW2r0jOrujVVE2EK6fOmjFpZ7W6
	 n0MKmsOltIb0HEbVAlemidYSDbUoNwcfXETGardKvsLoHX/A7oHu81/mv0OMS8IeDfQJo
	 GYv4/YqZbbSlbBIV796bUJAkQ1NPfiiKUgqdJHg60ULzWf8fnWFsNeEEC8AxXeXW9f8RG
	 RuAbQfG/2qDa6ZmB1/+BebeeRoEWMOnV2mseriY0gMXKbkc3FTQwQO6GlUOYVUvhwWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mL50SFYX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 129F260C70F6;
	Mon, 21 Dec 2026 17:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mL50SFYX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A11E1F008B4;
	Mon, 21 Dec 2026 17:43:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875002;
	bh=17rhRU4xNNfzMdE30kmyICNLpu1qlfzjHkcp02O70No=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mL50SFYX9Oi27w6GOcbG9U40qJEzP0HzPu6VquAPkyGsFH6g3Fo81cmjpXvP3L+z9
	 KuZ9eaEl0SrZwtFJO8D/IAgfcK/Ze3zH9nPWTx/OxpBol5rIPL+7t/PLQgjcdPi/zq
	 VjH800vlaaz10+VHxQv14k1y/k5oRO1DgnD4mWWrEYCS0PbRgG/WCRjz03Fn6HiQ/n
	 zGMP75b9vL4cx6PUpHQEphtHh5+PFDLpnLk2Lt3a7ENbLmgk3pWdRKjcRWLO2FBh/g
	 mQV+5RDhLaqOhCScNnGUj1WBmJVmPZJMIRhaRBjokNPqP2pUlhql4Ph58sWW7UCnCm
	 ixAiBlEMWRnUA==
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
Subject: [PATCH AUTOSEL 7.3-6.12] selftests: netfilter: use KHDR_INCLUDES in CFLAGS
Date: Mon, 21 Dec 2026 12:05:01 -0500
Message-ID: <20261221171316.1184659-986-sashal@kernel.org>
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

[ Upstream commit 9a5d20a88afb5dbb27bbe9003216f06fbdfd1e38 ]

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
Link: https://patch.msgid.link/20260904-net-sft-nf-khdr_includes-v1-1-92455af428e9@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `9a5d20a88afb` to the checked-out Linux v7.3.6 tree.** I
reproduced a build failure in this tree’s `conntrack_dump_flush`
selftest helper. With older Debian UAPI headers on the compiler’s search
path, the unpatched build failed on an undeclared `__NR_pidfd_open`,
even though the exported v7.3.6 headers defined it. The candidate made
the compiler use those headers, and all seven netfilter helpers built.
The patch applies cleanly and changes one Makefile assignment.

## Verification

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `git show` identified the subsystem as `selftests:
netfilter`, the action as `use`, and the intent as passing
`KHDR_INCLUDES` to the compiler through `CFLAGS`. |
| 1.2 Tags | `Signed-off-by: Matthieu Baerts (NGI0)
<matttbe@kernel.org>` · `Reviewed-by: Ilya Maximets
<i.maximets@ovn.org>` · `Signed-off-by: Jakub Kicinski
<kuba@kernel.org>`. The two `Link` trailers point to the [kselftest
documentation](https://docs.kernel.org/dev-
tools/kselftest.html#contributing-new-tests-details) and the [patch
submission](https://patch.msgid.link/20260904-net-sft-nf-
khdr_includes-v1-1-92455af428e9@kernel.org). No other trailers appear in
the commit. |
| 1.3 Body | The author describes reliance on potentially missing or
outdated host headers. The body identifies the include-path mechanism
and its default. It gives no compiler diagnostic, crash report, or
affected release. |
| 1.4 Hidden fix | The neutral verb understates a build bug. The
original reporter confirmed that the netfilter build ignored his UAPI
changes until he supplied `USERCFLAGS` manually. [Original report](https
://lore.kernel.org/275ba183-49fd-45b1-881d-0f362b4c74c0@ovn.org/) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `git show --numstat --patch` showed one file, one
hunk, **+2/−0**. The additions are `CFLAGS += $(KHDR_INCLUDES)` and a
blank line. No function changed. [Netfilter Makefile](/home/sasha/linux-
cve/tools/testing/selftests/net/netfilter/Makefile:3) |
| 2.2 Before and after | Before the patch, none of the seven compiler
commands passed the selected UAPI directory. Afterward, all seven passed
it with `-isystem`. The existing target-specific libmnl flags still
appeared on the commands that needed them. |
| 2.3 Mechanism | The parent selftest Makefile exports `KHDR_INCLUDES`
for the source or output tree. For a direct build, `lib.mk` supplies a
default. Netfilter omitted the assignment that connects either value to
the C compiler. [Parent Makefile](/home/sasha/linux-
cve/tools/testing/selftests/Makefile:209) · [Default in
lib.mk](/home/sasha/linux-cve/tools/testing/selftests/lib.mk:77) |
| 2.4 Quality | The change follows the documented kselftest convention
and preserves the other compiler flags. GCC dependency files confirmed
that the selected headers were actually read. The diff touches only
userspace selftest compilation. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | `git blame -L 1,9` attributed the present
Makefile opening to `3f189349e52a`, the move into `net/`, first released
in v6.10. Inspecting the old path traced the underlying omission to
`a64d558d8cf9`, which added the first compiled netfilter helper without
a kernel-header include path. Ancestry checks placed that commit in v5.6
and outside v5.5. |
| 3.2 `Fixes` history | The committed message has no `Fixes` trailer.
The posted v1 named the directory move. I checked that commit, its
predecessor Makefile, and the reviewer’s proposed first-helper commit.
Both historical commits are ancestors of local `HEAD`. The move carried
the omission forward. |
| 3.3 File history | The path-limited 20-entry log showed test additions
and `f07f91a36090`, which reformatted the Makefile. The log from the
directory move through `HEAD` showed no intervening correction to header
selection. |
| 3.4 Author | The author-filtered networking-selftests log showed
Baerts contributing to MPTCP, OpenVPN and Open vSwitch selftests.
`MAINTAINERS` lists him as an MPTCP maintainer and lists Pablo Neira
Ayuso and Florian Westphal for Netfilter. |
| 3.5 Prerequisites | `git show` and `git merge-base --is-ancestor`
confirmed that `a52540522c95`, which made the `lib.mk` default available
to direct builds, is in this checkout. The candidate uses that existing
facility and builds independently of its series companion. |

### Phase 4 — Mailing lists and external research

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig -c 9a5d20a88afb` matched the
submission by patch ID. `-a` found v1 only, and `-m` retrieved the
discussion. Maximets confirmed the change solved his local build problem
and supplied `Reviewed-by`. His objection concerned the historical
`Fixes` target. Kicinski separately attributed a CI interruption to a
Rust build mixing source trees. [Patch review](https://lore.kernel.org/5
d871ca2-1db4-47b8-bd48-34b3fa42961e@ovn.org/) · [CI
discussion](https://lore.kernel.org/20260904115127.1c316a33@kernel.org/)
|
| 4.2 Recipients | `b4 dig -w` confirmed that the original recipients
included Neira Ayuso, Westphal, Phil Sutter, Kicinski, Shuah Khan and
Maximets, plus `netfilter-devel`, `netdev` and `linux-kselftest`.
Maximets is the reviewer credited on the commit. |
| 4.3 Bug report | `b4 mbox` retrieved the cover letter’s linked report.
Maximets specifically identified **netfilter** as the target that
ignored his modified UAPI headers. That establishes one affected
developer. My separate reproduction used unmodified v7.3.6 test sources.
[Reporter’s account](https://lore.kernel.org/275ba183-49fd-45b1-881d-
0f362b4c74c0@ovn.org/) |
| 4.4 Series | This was patch 1/2. `git show f1f4394a8bb4` confirmed
that patch 2 changes only `net/forwarding/Makefile`. The netfilter build
passed with patch 1 alone. [Series cover
letter](https://lore.kernel.org/20260904-net-sft-nf-
khdr_includes-v1-0-92455af428e9@kernel.org/) |
| 4.5 Stable discussion | The author explicitly discussed the benefit to
CI using stable selftests. I found no reviewer request for stable and no
technical objection to backporting in the retrieved thread. Direct
archive web requests failed, but `b4` retrieved both threads. A stable-
list exact-subject search returned no match, and a broader search
returned unrelated release messages. [Author’s stable discussion](https:
//lore.kernel.org/3ce5323e-18a5-41d0-860b-588b79074589@kernel.org/) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The hunk changes a Make variable. There are no
modified C functions. I traced the build rules with `git grep` and
direct source inspection. |
| 5.2 Callers | The parent `all` target recurses into `net/netfilter`.
Its local Makefile lists seven helpers in `TEST_GEN_FILES`, all of which
use the common C build rule. [Parent recursion](/home/sasha/linux-
cve/tools/testing/selftests/Makefile:227) · [Helper
list](/home/sasha/linux-
cve/tools/testing/selftests/net/netfilter/Makefile:48) |
| 5.3 Callees | The common rule invokes `$(LINK.c)`. For the failing
helper, `conntrack_dump_flush.c` includes `kselftest_harness.h`, which
includes `<linux/unistd.h>` and uses `__NR_pidfd_open`. The compiler
dependency file identified the actual `asm/unistd_64.h` selected.
[Compile rule](/home/sasha/linux-cve/tools/testing/selftests/lib.mk:223)
· [Helper include](/home/sasha/linux-
cve/tools/testing/selftests/net/netfilter/conntrack_dump_flush.c:13) ·
[Failing use](/home/sasha/linux-
cve/tools/testing/selftests/kselftest_harness.h:987) |
| 5.4 Reachability | An ordinary unprivileged `make -C
tools/testing/selftests TARGETS=net/netfilter` build reached the
affected rule. The compiler failure occurred before any selftest ran. |
| 5.5 Similar patterns | `git grep` confirmed that the sibling `net`,
`net/mptcp` and `net/openvswitch` Makefiles already consume
`KHDR_INCLUDES` in `CFLAGS`. [Net Makefile](/home/sasha/linux-
cve/tools/testing/selftests/net/Makefile:5) · [MPTCP
Makefile](/home/sasha/linux-
cve/tools/testing/selftests/net/mptcp/Makefile:5) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Tree and code | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. The top-level Makefile independently reported 7.3.6. The
local netfilter Makefile blob is `f88dd4ef8d264`, exactly the
candidate’s preimage. |
| 6.2 Application | `git apply --check --index` succeeded on the
upstream diff. No context adjustment or prerequisite backport is needed.
Verification builds used a temporary source copy, and the checkout’s
Makefile remained unchanged. |
| 6.3 Equivalent fixes | Path-limited history searches found no
equivalent local fix. The baseline compiler commands and dependency
files independently confirmed the omission on `HEAD`. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Subsystem | **PERIPHERAL** in runtime impact. `MAINTAINERS`
assigns this directory to Netfilter. The only changed file builds the
userspace test helpers. [Netfilter ownership](/home/sasha/linux-
cve/MAINTAINERS:18837) |
| 7.2 Activity | The local 20-entry subsystem log showed active
maintenance, including `736fb8632217` changing `conntrack_dump_flush`
and `1c7e736601bf` fixing a zone subtest. |

### Phase 8 — Impact and risk

I exported fresh x86 UAPI headers from a temporary copy of `HEAD` and
verified that its generated `linux/version.h` reported **7.3.6**. I
supplied the missing libmnl development files from a Debian package
whose SHA-256 matched the package index. For the older-header
comparison, I used Debian’s `linux-libc-dev` **4.19.249-2** as the
compiler’s fallback UAPI. Each comparison used the same sources,
dependencies and build flags on both sides of the patch.

| Build condition | Unpatched v7.3.6 | With candidate |
|---|---|---|
| Direct netfilter build, current host headers available | 7/7 built.
`audit_logread` used `/usr/include/linux/audit.h`. | 7/7 built.
`audit_logread` used the source tree’s exported `linux/audit.h`. |
| Parent selftest build with `O=`, older fallback UAPI, v7.3.6 headers
available in the output tree | 6/7 built. `conntrack_dump_flush` failed
on undeclared `__NR_pidfd_open`. | 7/7 built. All seven compiler
commands included the output tree’s UAPI directory. |

| Step | Record: |
|---|---|
| 8.1 Population | Developers, packagers and CI systems building the
netfilter selftests are affected. |
| 8.2 Trigger | The omission occurs on ordinary builds. Its visible
effect depends on how the host headers differ from the selected kernel
headers. I verified it as an unprivileged user, without a timing or
kernel configuration dependency. |
| 8.3 Severity | **MEDIUM** for test infrastructure. The verified
failure prevents a regression-test helper from being built. The reporter
also demonstrated that a build can silently miss the UAPI change under
test. |
| 8.4 Risk and benefit | **Very low backport risk, demonstrated build
benefit.** The change is confined to header selection for seven test
helpers. Both tested build layouts passed with the patch, including the
layout that failed before it. |

### Phase 9 — Synthesis and stable rules

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** reproduced compiler failure, reporter-
confirmed fix, correct header selection in dependency files, exact
preimage match and successful builds. **Limits:** compatible host
headers can mask the defect. Runtime selftests and non-x86 builds were
not exercised, and the number of affected installations is unverified. |
| 9.2 Rules | The six checks below use the local stable rules, which
explicitly list build errors among qualifying problems. [Stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8) |
| 9.3 Exception | **Build fix.** The candidate restores an existing
selftest build using the kernel’s documented header-selection mechanism.
|
| 9.4 Decision | Backport the upstream hunk unchanged to this checkout.
The failed-before, passed-after build establishes its value
independently of the series history. |

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Compiler dependencies show the
intended headers. The reporter confirmed the fix, and both local patched
builds passed. |
| Fixes a real user problem | PASS | A developer reported ignored UAPI
changes. The local build also reproduced a missing declaration. |
| Important issue | PASS | The build-fix exception applies to a
demonstrated failure that prevents building `conntrack_dump_flush`. |
| Small and contained | PASS | One Makefile, one assignment and one
blank line. |
| No new feature or API | PASS | Reuses `KHDR_INCLUDES` and the existing
compile rule. |
| Applies to the local tree | PASS | Exact preimage, clean apply check,
successful v7.3.6 builds. |

**YES**

 tools/testing/selftests/net/netfilter/Makefile | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testing/selftests/net/netfilter/Makefile b/tools/testing/selftests/net/netfilter/Makefile
index f88dd4ef8d264..df3c20c90f5d8 100644
--- a/tools/testing/selftests/net/netfilter/Makefile
+++ b/tools/testing/selftests/net/netfilter/Makefile
@@ -2,6 +2,8 @@
 
 top_srcdir = ../../../../..
 
+CFLAGS += $(KHDR_INCLUDES)
+
 HOSTPKG_CONFIG := pkg-config
 MNL_CFLAGS := $(shell $(HOSTPKG_CONFIG) --cflags libmnl 2>/dev/null)
 MNL_LDLIBS := $(shell $(HOSTPKG_CONFIG) --libs libmnl 2>/dev/null || echo -lmnl)
-- 
2.53.0

