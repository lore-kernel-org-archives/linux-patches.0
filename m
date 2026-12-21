Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874595;
	b=1YihLz2HoykNSN1G+BcuM/ZF8Ks2FjfvL83BxQveUMewElYzxLSe80HkU5ZEUGmprVfz
	 ijPJY2OOlAQL+QtH8AYRYa3CvbdCjvFALnvyEPINGkxUfBbS262rungNij2Jiq8RNDd+8
	 +5HBpe6O7Dzh7ZTmcFxoCTOhs5LObPVuA6wHJe/DoN83+BDkS+7AVCOiPmrgnEC2vaWvZ
	 Jl3cy275i5f14UUdyI9+jL4awJa+sc7kU55D8XEDs4tnS5BByf5THcBfm8QsUz5xjJxxo
	 NSE0sX+y9AA0gCxvxFCsMpIomEOzbyJuc07UEkECWxS6qSZgBz3IjiVivNbPgwiXyBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874595;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ulBjJCFALRxQNbZNFoZUVJXzsMSZhwfn0ewp3sem8pk=;
	b=3jeW1JIvdUkiFnwlTu4EKj4UfWXEWPhvUZ/q9gG9bUbHB4tG06lacUVr/osDJiaO53PV
	 wk3IE7B8PIokH8Ms29GjbRyP/3y0A7QAYRdySQ0uC688V+xFuI9UUBaTQuNCA62exN8IH
	 9tU9nnYsSBYiT4BCp6lBLhB2gCftK38ZDoDBHqJPBiPYiBCuPPOHfh8H4/lEJ8PgiSuLT
	 YsMKoi0CtT2Lx7W5ag2GCwEItbDwapDK1DEGC5ZWrR/CEodIWAm9KuD3wAVoAeW80QMMm
	 cWF/4dlUwoXJz/oWXJFNUj5NSX82x8FDTWSCNs4lM9JJ3OBzuTo8O3fDxZFmGFkmeug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ea/9vXKi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DC46080635;
	Mon, 21 Dec 2026 17:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ea/9vXKi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1B561F000D9;
	Mon, 21 Dec 2026 17:36:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874595;
	bh=ulBjJCFALRxQNbZNFoZUVJXzsMSZhwfn0ewp3sem8pk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ea/9vXKi7q5sgDgGXlSva3jR9/YLRJnJuvdOi49c88zbbuW90Gyg8r62ifL4bkV9U
	 4EFFs4aMyOYCjz2mIdz0gwGjPg9yw6EEckM9vQ6yKma4xOS9uJe9BIfuVvHS2s5fdr
	 rjllVKFW7rRCcZAm3kzT+Xj2rDaj6h0cDO4qUL6Yc2ro1IsU5X1IHxKYMWhDY1icmn
	 NAsy0WhgEhaWjAU6RSA78vx79RhCoeIKgd8Pmo2OH1zlewU6gV+CcQhCWfjHf/8nvw
	 jbM1YBhZd0gY2QB5yC19eT6XLpPqEt5JcHKt9udHGAirNsrnTVzqMiyd3cnvf8fgLF
	 0s8zmvV078gcQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Tianyi Chen <hi@tychen.cc>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] memblock tests: use physical addresses for region removal
Date: Mon, 21 Dec 2026 12:01:10 -0500
Message-ID: <20261221171316.1184659-755-sashal@kernel.org>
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

From: Tianyi Chen <hi@tychen.cc>

[ Upstream commit 9357596afac61154e7f54048c0add9f1293b9eba ]

With BUILD=32, phys_addr_t remains 64-bit while pointers are 32-bit.
Casting the address near PHYS_ADDR_MAX to void * truncates it before
memblock_free() converts it back with __pa(). The reserved region is
therefore left unchanged and memblock_free_near_max_check() fails.

Use memblock_phys_free() for all synthetic physical ranges in the basic
API tests. This also removes the integer-to-pointer cast warnings from
the other removal checks. Retain the checks that freeing past
PHYS_ADDR_MAX clips the removed region.

Assisted-by: LLM
Signed-off-by: Tianyi Chen <hi@tychen.cc>
Link: https://patch.msgid.link/20260923023126.1910311-2-hi@tychen.cc
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport commit `9357596afac6` to the checked-out v7.3.6 tree.** I
reproduced the failure with `BUILD=32`. The original simulator aborted
in `memblock_free_near_max_check()` at the region-size assertion. With
this commit alone, the boundary check passed and the runner completed
all 181 checks. The patch applies cleanly and changes only test code.

### Phase 1. Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `memblock tests`, action `use`. The patch
passes synthetic physical addresses directly to the physical-address
removal API. |
| 1.2 Tags | `Assisted-by: LLM` · `Signed-off-by: Tianyi Chen
<hi@tychen.cc>` · `Link:
https://patch.msgid.link/20260923023126.1910311-2-hi@tychen.cc` ·
`Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>`. These are
all the committed trailers. The posted patch also identified the
introducing commit in a `Fixes:` trailer. [Original submission](https://
patch.msgid.link/20260923023126.1910311-2-hi@tychen.cc) |
| 1.3 Body | With `BUILD=32`, the simulator has 32-bit pointers and
64-bit `phys_addr_t`. Casting the start of a range near `PHYS_ADDR_MAX`
to `void *` loses its upper bits. The free then misses the reservation,
leaving 2 MiB where the test expects 1 MiB. The message specifies the
build configuration and gives no affected release. |
| 1.4 Hidden fix | The neutral subject understates a reproducible
assertion failure. The other seven call-site changes also remove
compiler warnings. |

### Phase 2. Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `tools/testing/memblock/tests/basic_api.c`,
with 10 insertions and 10 deletions. Eight test calls change. The
remaining two edits rename the near-maximum test and update its caller.
|
| 2.2 Before and after | Each `memblock_free_*_check()` for `simple`,
`absent`, `overlap_top`, `overlap_bottom`, `within`, `only_region`,
`near_max`, and `overlap_two` passed its physical base through `void *`.
Each now passes the same base and size to `memblock_phys_free()`. The
`near_max` function becomes `memblock_phys_free_near_max_check()`, and
`memblock_free_checks()` calls the new name. Every reservation and
assertion is preserved. |
| 2.3 Mechanism | This is address-width truncation in the test. The
pointer wrapper uses `__pa(ptr)`, which the simulator defines as a cast
to `unsigned long`. It cannot recover the discarded bits. Passing
`phys_addr_t` directly lets `memblock_cap_size()` clip the request at
`PHYS_ADDR_MAX` and remove the upper 1 MiB of the reservation. [Test
case](/home/sasha/linux-
cve/tools/testing/memblock/tests/basic_api.c:2006) · [Pointer
conversion](/home/sasha/linux-cve/tools/include/linux/mm.h:19) · [Size
clipping](/home/sasha/linux-cve/mm/memblock.c:190) |
| 2.4 Quality | The replacement matches the type of the test input and
preserves the boundary assertions. Regression risk is low. One coverage
trade-off is that these eight checks now exercise the physical API
directly and bypass the pointer wrapper. |

### Phase 3. Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `dd45dc071101` introduced the first five casts in v5.18.
`21a233f68afe` introduced the other three, including the failing
boundary check, in v6.1. Both commits are ancestors of local `HEAD`. |
| 3.2 Introducing commit | The committed message has no `Fixes:`
trailer. The mailed patch names `21a233f68afe`. Its diff confirms it
added the near-maximum reservation, the pointer cast, and the size
assertion together. |
| 3.3 File history | Later changes added tests and changed empty-region
accounting. The local file still matches the candidate’s parent byte for
byte. This was patch 1 of 4. |
| 3.4 Author | Tianyi Chen also authored the related dummy-memory
conversion fix and low-address allocation tests in upstream history. The
local `MAINTAINERS` entry names Mike Rapoport as memblock maintainer.
[Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:17030) |
| 3.5 Prerequisites | `memblock_phys_free(phys_addr_t, phys_addr_t)`
exists in this checkout. The standalone build and run confirmed that
none of the three sibling patches is required for this fix. [Local
declaration](/home/sasha/linux-cve/include/linux/memblock.h:131) |

### Phase 4. Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched v2 by patch ID. The
linked v1 changed only the boundary check. Rapoport asked about Clang
without NUMA and requested cleanup of the GCC 32-bit warnings. Tianyi
confirmed the Clang result and expanded v2 to all eight synthetic
ranges. Rapoport acknowledged applying v2 to his upstream tree. The
retrieved discussion contains no NAK or stable nomination. [v1 review](h
ttps://lore.kernel.org/r/179007180279.508753.4595268983388589280.b4-
review@b4) · [v2
thread](https://lore.kernel.org/r/20260923023126.1910311-1-hi@tychen.cc)
|
| 4.2 Review participants | `b4 dig -w` identified Tianyi Chen, Mike
Rapoport, `linux-mm@kvack.org`, and `linux-kernel@vger.kernel.org`.
Rapoport participated directly in review. |
| 4.3 Bug report and testing | The author described the failure in the
submission. The v2 cover letter reports GCC 13.3 and Clang 18.1 testing
with ASan, UBSan, and `-Werror` across seven configurations. Those
results cover the **whole series**. The local results below isolate this
commit. An independent reporter count is unverified. [Author’s test resu
lts](https://lore.kernel.org/r/20260923023126.1910311-1-hi@tychen.cc) |
| 4.4 Series | Patches 2–4 address sign extension in dummy-memory
registration, conversion in `virt_to_phys()`, and a GCC warning about
`end_rgn`. They address distinct issues. [Series cover
letter](https://lore.kernel.org/r/20260923023126.1910311-1-hi@tychen.cc)
|
| 4.5 Stable discussion | I found no stable-specific discussion in the
retrieved messages. Direct stable-archive queries returned errors, so a
separate stable discussion remains unverified and carries no weight in
the verdict. |

### Phase 5. Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The eight leaf checks and `memblock_free_checks()` are
the nine functions modified. |
| 5.2 Callers | Each leaf has one caller, `memblock_free_checks()`. The
runner reaches it through `main()` → `memblock_basic_checks()` →
`memblock_free_checks()`. [Runner](/home/sasha/linux-
cve/tools/testing/memblock/main.c:9) · [Dispatch](/home/sasha/linux-
cve/tools/testing/memblock/tests/basic_api.c:2105) |
| 5.3 Callees | The tests reset the region tables, reserve synthetic
ranges, free a range, and check the resulting entries. The relevant
allocator path is `memblock_phys_free()` → `memblock_remove_range()` →
`memblock_isolate_range()` → `memblock_cap_size()`. [Physical free
implementation](/home/sasha/linux-cve/mm/memblock.c:988) |
| 5.4 Reachability | Running the userspace simulator executes the
boundary check during its normal basic API tests. The failure aborts
that process before it can finish subsequent tests. |
| 5.5 Similar patterns | The sibling `memblock_remove_*` tests already
pass physical bases directly, including their own near-maximum test. The
eight changed calls account for every `memblock_free((void *)...)` in
`basic_api.c`. [Sibling boundary check](/home/sasha/linux-
cve/tools/testing/memblock/tests/basic_api.c:1602) |

### Phase 6. Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected checkout | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The Makefile enables 64-bit physical addresses and adds
`-m32` for `BUILD=32`. The defective call is present at line 2029.
[Build flags](/home/sasha/linux-cve/tools/testing/memblock/Makefile:5) ·
[Defective call](/home/sasha/linux-
cve/tools/testing/memblock/tests/basic_api.c:2029) |
| 6.2 Backport difficulty | Clean application. The local and upstream-
parent file blobs are both `01e836fba4888`, and `git apply --check`
succeeded. No adjustment is required. |
| 6.3 Equivalent fix | The local code still performs the cast, and the
unmodified v7.3.6 executable reproduced the exact assertion failure. |

### Phase 7. Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL for runtime impact.** The changed file
belongs to the userspace test suite for the core early-boot allocator.
The patch changes no production allocator code. [Simulator
documentation](/home/sasha/linux-cve/tools/testing/memblock/README:7) |
| 7.2 Activity | The last 20 local commits touching the simulator
include build maintenance, new checks, and `9588076ae43d`, a fix for
stale NUMA reservation tests. The affected casts survived those changes.
|

### Phase 8. Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Developers and CI jobs running the memblock simulator
with 32-bit pointers and 64-bit physical addresses. |
| 8.2 Trigger | An ordinary, unprivileged run of the `BUILD=32`
executable reaches the failing check. It requires no special hardware,
memory pressure, or timing window. |
| 8.3 Severity | **MEDIUM for validation.** The original runner exited
134 on `rgn->size == total_size`. With only the patch applied, check 37
passed. The patched 32-bit and native runners each passed all 181 checks
with both `-v` and `-m -v`. |
| 8.4 Risk and benefit | The benefit is restoring a complete run in a
supported test configuration and removing eight misleading cast
warnings. The change has low regression risk because it preserves the
test inputs and expected results and uses an existing API. |

### Phase 9. Stable decision

**9.1 Record:** The exact failure reproduces locally, the patch alone
corrects it, all assertions remain intact, and the diff applies cleanly.
The limiting factors are the test-only impact and reduced direct
coverage of the pointer wrapper. Separate stable-list discussion and the
number of affected users remain unverified.

**9.2 Record:** Applying the requested criteria and the [local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:10):

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Preserves the physical address
width. Verified by before-and-after execution. |
| Fixes a real bug affecting users | PASS | The supported 32-bit
simulator aborts on unmodified v7.3.6. |
| Important issue | PASS | The false failure prevents the remainder of
the validation suite from running. Its severity is confined to testing.
|
| Small and contained | PASS | One test file, +10/−10, 94 diff lines
including headers and normal context. |
| No new feature or API | PASS | Uses the existing
`memblock_phys_free()` interface. |
| Applies to this tree | PASS | Identical preimage, clean apply check,
successful standalone build and execution. |

**9.3 Record:** The compiler-warning aspect fits the build-fix
exception. The reproduced assertion failure gives a separate reason to
backport.

**9.4 Record:** Include the commit in v7.3.6 on its own technical merit.
It restores the boundary test and lets the rest of the suite run,
without requiring the rest of the upstream series.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the commit object from `origin/master` and compared its
subject, body, author, and trailers with the supplied message and the
mailed patch. |
| 2 | Compared the preimage and postimage blobs, inspected every changed
line, and counted the diff. Confirmed eight API substitutions, a private
function rename, and its caller update. |
| 3 | Blamed all ten changed lines, inspected `21a233f68afe`, checked
ancestry against release tags and `HEAD`, and read path-limited file and
author histories. These establish the introduction releases, surviving
calls, and related work. |
| 4 | Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`, then fetched v1 with
`b4 mbox -c`. Read both cover letters, the reviewer exchange, the four
patch descriptions, and the maintainer reply. Direct web and stable-
scoped archive requests failed. The broader archive search returned the
relevant LKML threads. |
| 5 | Traced definitions and callers with source searches. Read the
simulator types, `__pa()`, assertion macro, test dispatch, allocator
clipping logic, and sibling removal checks. |
| 6 | Checked `git describe HEAD`, Makefile version and compiler flags,
file-blob identity, path-limited history, and `git apply --check`. All
applicability checks succeeded. |
| 7 | Read `MAINTAINERS`, the simulator README, and the last 20 local
commits touching `tools/testing/memblock/`. |
| 8 | Built isolated local copies with GCC 16.2 and the default
ASan/UBSan flags. Initial builds encountered missing development files,
resolved by extracting dependencies into the temporary workspace.
Confirmed both `BUILD=32` binaries were i386 ELF executables. The
baseline aborted at line 2032. The patched build removed all eight
`basic_api.c` cast warnings and passed both runs, as did the patched
native build. |
| 9 | Checked the local stable rules and upstream ancestry. Removed the
temporary review files and verified the reviewed checkout paths were
clean. |

**YES**

 tools/testing/memblock/tests/basic_api.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/tools/testing/memblock/tests/basic_api.c b/tools/testing/memblock/tests/basic_api.c
index 01e836fba4888..47bcdcc115a50 100644
--- a/tools/testing/memblock/tests/basic_api.c
+++ b/tools/testing/memblock/tests/basic_api.c
@@ -1730,7 +1730,7 @@ static int memblock_free_simple_check(void)
 	reset_memblock_regions();
 	memblock_reserve(r1.base, r1.size);
 	memblock_reserve(r2.base, r2.size);
-	memblock_free((void *)r1.base, r1.size);
+	memblock_phys_free(r1.base, r1.size);
 
 	ASSERT_EQ(rgn->base, r2.base);
 	ASSERT_EQ(rgn->size, r2.size);
@@ -1778,7 +1778,7 @@ static int memblock_free_absent_check(void)
 
 	reset_memblock_regions();
 	memblock_reserve(r1.base, r1.size);
-	memblock_free((void *)r2.base, r2.size);
+	memblock_phys_free(r2.base, r2.size);
 
 	ASSERT_EQ(rgn->base, r1.base);
 	ASSERT_EQ(rgn->size, r1.size);
@@ -1832,7 +1832,7 @@ static int memblock_free_overlap_top_check(void)
 
 	reset_memblock_regions();
 	memblock_reserve(r1.base, r1.size);
-	memblock_free((void *)r2.base, r2.size);
+	memblock_phys_free(r2.base, r2.size);
 
 	ASSERT_EQ(rgn->base, r2.base + r2.size);
 	ASSERT_EQ(rgn->size, total_size);
@@ -1881,7 +1881,7 @@ static int memblock_free_overlap_bottom_check(void)
 
 	reset_memblock_regions();
 	memblock_reserve(r1.base, r1.size);
-	memblock_free((void *)r2.base, r2.size);
+	memblock_phys_free(r2.base, r2.size);
 
 	ASSERT_EQ(rgn->base, r1.base);
 	ASSERT_EQ(rgn->size, total_size);
@@ -1938,7 +1938,7 @@ static int memblock_free_within_check(void)
 
 	reset_memblock_regions();
 	memblock_reserve(r1.base, r1.size);
-	memblock_free((void *)r2.base, r2.size);
+	memblock_phys_free(r2.base, r2.size);
 
 	ASSERT_EQ(rgn1->base, r1.base);
 	ASSERT_EQ(rgn1->size, r1_size);
@@ -1976,7 +1976,7 @@ static int memblock_free_only_region_check(void)
 
 	reset_memblock_regions();
 	memblock_reserve(r1.base, r1.size);
-	memblock_free((void *)r1.base, r1.size);
+	memblock_phys_free(r1.base, r1.size);
 
 	ASSERT_EQ(rgn->base, 0);
 	ASSERT_EQ(rgn->size, 0);
@@ -2003,7 +2003,7 @@ static int memblock_free_only_region_check(void)
  * Expect the total size of reserved memory to be updated and the counter to
  * not be updated.
  */
-static int memblock_free_near_max_check(void)
+static int memblock_phys_free_near_max_check(void)
 {
 	struct memblock_region *rgn;
 	phys_addr_t total_size;
@@ -2026,7 +2026,7 @@ static int memblock_free_near_max_check(void)
 
 	reset_memblock_regions();
 	memblock_reserve(r1.base, r1.size);
-	memblock_free((void *)r2.base, r2.size);
+	memblock_phys_free(r2.base, r2.size);
 
 	ASSERT_EQ(rgn->base, r1.base);
 	ASSERT_EQ(rgn->size, total_size);
@@ -2086,7 +2086,7 @@ static int memblock_free_overlap_two_check(void)
 	reset_memblock_regions();
 	memblock_reserve(r1.base, r1.size);
 	memblock_reserve(r2.base, r2.size);
-	memblock_free((void *)r3.base, r3.size);
+	memblock_phys_free(r3.base, r3.size);
 
 	ASSERT_EQ(rgn1->base, r1.base);
 	ASSERT_EQ(rgn1->size, new_r1_size);
@@ -2114,7 +2114,7 @@ static int memblock_free_checks(void)
 	memblock_free_overlap_bottom_check();
 	memblock_free_within_check();
 	memblock_free_only_region_check();
-	memblock_free_near_max_check();
+	memblock_phys_free_near_max_check();
 	memblock_free_overlap_two_check();
 
 	prefix_pop();
-- 
2.53.0

