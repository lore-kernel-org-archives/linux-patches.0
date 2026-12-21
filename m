Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874753;
	b=vQUZS8XjowAJAd1Q8i7BfvHFfHgoDv1DloJjOz/JcSKfCD0cAvWxKUJhHqq/C6QjFxzt
	 cXzFJCoCtzaG+zsd7xsGtSxfZ1Jrm3FwajFmphiRBvQwtQeGMCOW5DeX1BfGJAk28Aa+3
	 JbT2YOZTphy27CjsdU8BU3U/Yci5e0woiSZMe3YsTxvqOf03ztTZldGCJurlRudsRf/Xc
	 Nww7T+pecl7pEseYZVO1xDv2jbQhQFFTnQdUK1MuVEvlt8A7xQilJn7SxXKpw1prJux2k
	 I91ZPNWTDsOeSdDB776JxOJMDhhepVdYmGAIf0ghghxrBbFAP5xcjPxdpyOseiqSsRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874753;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=LZ8yEmb6QiMw2X8uvUrebZkCm1Q/xxdQ6AwBCg3SKxw=;
	b=CaUh1v5MY1fisMYmfrVeYzALaqBQJ9wTFBFPdCnHi8L706ICIdX2ar9SWi44x8twClPJ
	 gLRcwQTJ5Boc1Z7jMCV5MZOW2H9D37828cvU7hen93yO3FJPac4uYsfOzXCxCUyhURYRl
	 Wk/tv85cm6pJiheZgnO71xuIpc619tCdaXNzuu8Gn9J4/ByQh4jvaYwCQkIQqdrnVaa+m
	 3wsKqUR/cRrRsIEwaOwEPjdyx2k+9pZwlV0e7wEllnYff4hu0CF/OPGsM5ziw46x8tusw
	 Laz+8/k68GPv4pR63DXcTSmRNyOIUUTvrAdLOdNxQ0ArOTiJfCKzVu/G7u494DTOibw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvQuvYQ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED05460B8330;
	Mon, 21 Dec 2026 17:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvQuvYQ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A33991F000D9;
	Mon, 21 Dec 2026 17:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874752;
	bh=LZ8yEmb6QiMw2X8uvUrebZkCm1Q/xxdQ6AwBCg3SKxw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YvQuvYQ5F2I50rtsv+pL3f/GWmmIxSlw2bBX8VCReqANUBSBxYBT2blo9gn2sWBqH
	 lDH4FSUb6sqfHGFRJoGcjTPTXhXnGLUlnc/Trs1GN5zMuh5dYwuRFTLH7pq/NKAOAk
	 crD6/nKZESAWeBGUH9nyqF4VMVQpDMZH5ocWz71nLJju5Knnt7vzjrPOBPnXQEyLTf
	 tCzxHsuvExpg24qB9Rh7DGiL0fkBAcepNGe7xqNfXkB6hVYm2uRUVWpMcipvZrw9P/
	 B0MY9pbjl1s7EPGWmbDz9MspkhKlII9Vw1ERQdo00IfrgVffhgo36l9FsXiSSPA0IM
	 pwL+wj9BNYwpQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Kaushlendra Kumar <kaushlendra.kumar@intel.com>,
	Len Brown <len.brown@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	lenb@kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] tools/power turbostat: Fix undefined behavior in pmt_gen_value_mask()
Date: Mon, 21 Dec 2026 12:02:36 -0500
Message-ID: <20261221171316.1184659-841-sashal@kernel.org>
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

From: Kaushlendra Kumar <kaushlendra.kumar@intel.com>

[ Upstream commit 3d6fc92be1feb6436932979e4652174467e7a42a ]

The function uses plain int literal '1' for bit shifting, which causes
undefined behavior when msb >= 31. This is because shifting a 32-bit int
by 32 or more bits is undefined behavior in C. Fix by using 1ULL
(unsigned long long) instead of 1 to ensure 64-bit arithmetic on all
platforms.

Signed-off-by: Kaushlendra Kumar <kaushlendra.kumar@intel.com>
Signed-off-by: Len Brown <len.brown@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `3d6fc92be1fe` to the checked-out v7.3.6 tree.** Its
turbostat can silently report zero for a nonzero PMT counter. I
reproduced this using the bit range Intel specifies for Meteor Lake’s
`VPU_MEMORY_BW`. With file-backed telemetry containing `0x9abcdef0` in
that field, the local code read `0` and the patched code read
`0x9abcdef0`. The patch applies cleanly, and the patched 64-bit build
produced the correct mask for all 2,080 valid bit ranges. [Intel’s
counter definition](https://github.com/intel/Intel-PMT/blob/6359a3503e67
d30947745b0349805a5e0602ef7e/xml/MTL/0/mtl_aggregator.xml#L17-L27)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `tools/power turbostat`, action `Fix`. The
  stated intent is to eliminate undefined behavior in
  `pmt_gen_value_mask()`. [Upstream commit](https://kernel.googlesource.
  com/pub/scm/linux/kernel/git/wbg/counter/+/3d6fc92be1feb6436932979e465
  2174467e7a42a)
- **1.2 Record:** The complete trailer list is `Signed-off-by:
  Kaushlendra Kumar <kaushlendra.kumar@intel.com>` and `Signed-off-by:
  Len Brown <len.brown@intel.com>`. There are no `Fixes`, `Reported-by`,
  `Tested-by`, `Reviewed-by`, `Acked-by`, `Link`, or `Cc` trailers.
- **1.3 Record:** The author identifies the 32-bit signed left operand
  as the cause and proposes `1ULL` for both shifts. The message supplies
  no observed counter value, crash trace, reproducer, or affected
  release. Local testing established the incorrect reading.
- **1.4 Record:** This is an explicit arithmetic bug fix. Testing also
  identified a boundary the message omits: with `msb == 30`, UBSan
  diagnoses `1 << 31` and signed overflow in the subsequent subtraction.

### Phase 2 — Diff

- **2.1 Record:** One file, one hunk, one function, `+2/−2`. Both edited
  lines are in `pmt_gen_value_mask()`. [Local helper and
  reader](/home/sasha/linux-
  cve/tools/power/x86/turbostat/turbostat.c:5186)
- **2.2 Record:** On the normal sampling path, the first expression
  constructs a mask through `msb` and the second clears bits below
  `lsb`. Both now shift `1ULL`. The existing `msb == 63` branch supplies
  an all-ones mask and avoids shifting by 64.
- **2.3 Record:** This is an integer-width correctness bug. For example,
  a field ending at bit 31 makes the old upper-mask expression shift a
  32-bit `int` by 32. A field starting at bit 32 independently triggers
  the same problem in the lower-mask expression.
- **2.4 Record:** Registration enforces `lsb <= msb < 64`, so every
  shift the patch evaluates is within the width of its unsigned operand.
  Regression risk is very low. One pre-existing limitation remains
  relevant: the mask, return type, and sampled word use `unsigned long`,
  so a 32-bit `unsigned long` still cannot carry a full 64-bit field.
  [Registration checks](/home/sasha/linux-
  cve/tools/power/x86/turbostat/turbostat.c:10370)

### Phase 3 — Git history

- **3.1 Record:** Patryk Wlazlyn introduced both signed shifts in
  `f0e4ed752fda` (“Add early support for PMT counters”). Blame
  attributes the current spelling to `866d2d36b81d`, which only changed
  spacing on those lines. Ancestry checks place the introduction after
  v6.10 and by v6.11-rc1. The introducing commit is an ancestor of local
  `HEAD`.
- **3.2 Record:** There is no `Fixes` target to follow. Inspection of
  the original helper independently established the origin.
- **3.3 Record:** Nearby history includes an unmapped-domain fix
  (`34537ddd208d`), a PMT file-descriptor fix (`11741cc90f91`), and a
  CWF counter-index fix (`5e940dd96bef`). The candidate works with the
  helper already in this checkout.
- **3.4 Record:** Kumar is a repeat turbostat contributor, including the
  PMT telemetry sorting fix `cafb47be3f38`. The listed turbostat
  maintainer is Len Brown, who committed and signed this change.
  [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:27879)
- **3.5 Record:** No prerequisite was identified. Kumar’s adjacent
  `cfdb43387f3e` changes PMT mapping and offset validation. The
  candidate is its parent, and the mask fix built and passed its tests
  independently.

### Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig` could not retrieve the original submission.
  The accessible archive contains Brown’s October 31 pull request, which
  lists the mask fix, followed by a tracker-bot reply. Individual
  revisions, review feedback, and objections remain unverified.
  [Archived pull thread](https://yhbt.net/lore/linux-pm/CAJvTdKk8oCKTDyz
  yyaruaTRQoNLeKnZJofiN6va3=fm9VRmGNQ@mail.gmail.com/T/)
- **4.2 Record:** `b4 dig -w` could not verify the original recipients.
  The pull request went to Linus Torvalds and copied `linux-pm` and
  `linux-kernel`. Brown’s maintainer sign-off is verified separately in
  Git.
- **4.3 Record:** The commit identifies no reporter or linked bug. I
  could not verify an independent hardware report or a count of affected
  users.
- **4.4 Record:** The pull request lists the mask and mapping fixes
  separately. `b4 dig -a` could not establish a submission series or
  revision count. The standalone build and tests establish technical
  independence.
- **4.5 Record:** The stable archive mirror returned no results for
  `pmt_gen_value_mask`. I found no verified stable-specific nomination,
  objection, or rationale. This did not drive the verdict.

### Phase 5 — Code semantics

- **5.1 Record:** `pmt_gen_value_mask()` is the sole modified function.
- **5.2 Record:** Its sole direct caller is `pmt_read_counter()`.
  `get_counters()` calls that reader for thread, core, and package PMT
  counters during userspace sampling. [Sampling code](/home/sasha/linux-
  cve/tools/power/x86/turbostat/turbostat.c:5284)
- **5.3 Record:** The mask helper calls no functions. Its caller reads
  the mapped word and returns `(value & value_mask) >> lsb`. An
  incorrect mask therefore changes the counter value before formatting.
  [Counter reader](/home/sasha/linux-
  cve/tools/power/x86/turbostat/turbostat.c:5200)
- **5.4 Record:** The documented `--add pmt` option accepts `lsb` and
  `msb`. Its parser registers the field through `pmt_add_counter()`.
  Periodic sampling reaches the reader through `turbostat_loop()` →
  `for_all_cpus(get_counters, …)` → `pmt_read_counter()`. Raw PMT output
  prints the sampled value. [Option documentation](/home/sasha/linux-
  cve/tools/power/x86/turbostat/turbostat.8:62) · [Sampling
  loop](/home/sasha/linux-
  cve/tools/power/x86/turbostat/turbostat.c:6882) · [Raw
  output](/home/sasha/linux-
  cve/tools/power/x86/turbostat/turbostat.c:3544)
- **5.5 Record:** A scoped search found these two signed mask
  expressions only in this helper. The two built-in PMT definitions,
  `Die%c6` and `CPU%c1e`, both use `[63:0]`, which already produced the
  correct full-width mask on the tested build. Custom fields expose the
  bug. [Built-in definitions](/home/sasha/linux-
  cve/tools/power/x86/turbostat/turbostat.c:1915)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. Both defective expressions are present at local lines
  5193 and 5195. [Local source](/home/sasha/linux-
  cve/tools/power/x86/turbostat/turbostat.c:5193)
- **6.2 Record:** The upstream patch passed both working-tree and index
  application checks. Its single hunk matched with a four-line offset
  and required no edits.
- **6.3 Record:** Local source inspection, scoped history, and the
  failing unpatched test establish that this checkout has no effective
  equivalent fix.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** in kernel-wide scope. The change is
  confined to the x86 turbostat userspace utility. Its affected function
  decodes Intel Platform Monitoring Technology telemetry.
- **7.2 Record:** The latest 20 local turbostat commits show active
  maintenance, including PMT parsing, error handling, and counter-index
  fixes. Blame establishes that these particular shifts survived from
  the original implementation.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users sampling PMT fields
  with susceptible bit ranges. Intel specifies `[31:0]` for Meteor
  Lake’s `VPU_MEMORY_BW`, providing a concrete hardware-defined field.
- **8.2 Record:** Sampling such a field is sufficient. The failure
  reproduced without a race. Live use requires access to a PMT telemetry
  mapping. The driver creates the binary attribute with mode `0440`, so
  access by an arbitrary unprivileged user cannot be assumed. [PMT
  attribute permissions](/home/sasha/linux-
  cve/drivers/platform/x86/intel/pmt/class.c:418)
- **8.3 Record:** **MEDIUM** severity. The observed failure is silent
  loss of measurement accuracy. On the tested build, both a nonzero
  `[31:0]` field and a nonzero `[47:32]` field read as zero. The
  evidence establishes a userspace reporting defect.
- **8.4 Record:** Benefit is high for affected measurements. Regression
  risk is very low given the two literal substitutions, existing range
  checks, exhaustive mask test, and clean build.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes a reproduced wrong
  reading for a hardware-defined field, UBSan diagnostics at both edited
  expressions, correct patched results across every valid range, and
  clean application. The main limits are the narrower affected
  population and the pre-existing 32-bit storage limitation. Physical-
  hardware confirmation and individual patch-review history remain
  unverified.
- **9.2 Record:** The six stable criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:7)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Both full builds succeeded.
  All 2,080 patched masks and sample extractions matched the reference,
  including under UBSan. |
  | Real user-visible bug | PASS | The documented counter path returned
  zero for a nonzero field. |
  | Important issue | PASS | Silent wrong readings defeat the monitoring
  function for affected counters. |
  | Small and contained | PASS | Two lines replaced in one userspace
  helper. |
  | No new feature or API | PASS | The existing field definition and
  function signature are preserved. |
  | Applies to the local tree | PASS | The upstream hunk applies
  directly to v7.3.6. |

- **9.3 Record:** No exception category is needed. This qualifies as an
  ordinary user-visible correctness fix.
- **9.4 Record:** The demonstrated measurement error and verified
  correction justify backporting this commit to v7.3.6 as written.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject on `origin/master`, verified it is in
upstream ancestry, and read the full commit body, identity fields, and
trailers. |
| 2 | Checked `git show --numstat --patch`, the local helper, its
caller, and registration bounds. A freestanding `gcc -m32` compile of
the patched helper confirmed truncation of the existing all-ones
assignment when `unsigned long` is 32 bits. |
| 3 | Ran line-limited blame, inspected the introducing and formatting
commits, checked release and local ancestry with `git merge-base --is-
ancestor`, and searched path-limited file, function, and author history.
Inspected the adjacent mapping fix and the maintainer entry. |
| 4 | Ran `b4 dig -c`, retried the lookup, and ran `-a` and `-w`. Direct
lore requests returned HTTP 403. Searched the archive mirror, Patchwork,
and the web. Retrieved the pull message and thread from the mirror.
Patchwork returned no matching patch. Original submission and revision
history remain **unverified**. |
| 5 | Used scoped `git grep` and source reads to trace parsing,
registration, sampling, and formatting, check the two built-in ranges,
and search for duplicate mask expressions. |
| 6 | Checked the Makefile version, `HEAD`, local diff and status, path-
limited history, and `git apply --check` against both worktree and
index. Applied the patch to a temporary copy for testing. |
| 7 | Read the turbostat Makefile and `MAINTAINERS` entry and inspected
the latest 20 commits under `tools/power/x86/turbostat`. |
| 8 | Verified Intel’s XML field definition and the local driver’s
access mode. Built both full turbostat binaries with GCC 16.2 on x86-64.
Exercised the actual PMT option parser, mapping, mask helper, and reader
against file-backed telemetry. For the sample `0x123456789abcdef0`, the
unpatched build produced 1,583 incorrect masks and 1,487 incorrect
extractions across 2,080 ranges. The patched build produced zero of
either. UBSan diagnosed both original shift sites and emitted no
diagnostics in the patched sweep. `/sys/class/intel_pmt` was absent, so
live hardware readings remain **unverified**. |
| 9 | Compared the verified scope, user-visible result, tests, and
applicability against the checked-out stable rules. |

**YES**

 tools/power/x86/turbostat/turbostat.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/power/x86/turbostat/turbostat.c b/tools/power/x86/turbostat/turbostat.c
index 7e6e84d3d9c63..54a3ea5abe5fe 100644
--- a/tools/power/x86/turbostat/turbostat.c
+++ b/tools/power/x86/turbostat/turbostat.c
@@ -5190,9 +5190,9 @@ unsigned long pmt_gen_value_mask(unsigned int lsb, unsigned int msb)
 	if (msb == 63)
 		mask = 0xffffffffffffffff;
 	else
-		mask = ((1 << (msb + 1)) - 1);
+		mask = ((1ULL << (msb + 1)) - 1);
 
-	mask -= (1 << lsb) - 1;
+	mask -= (1ULL << lsb) - 1;
 
 	return mask;
 }
-- 
2.53.0

