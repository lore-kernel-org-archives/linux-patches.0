Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873352;
	b=y1Zl616+Ifr85uLZ34cIaF3OAxqNiqO3fWOW4NDWFqCu1jZC6KZGbDXGG40AbBCuG5FN
	 0OLHUPyKKX4YTicUYLOKZm0+h2tEJfYo0uUSz3too8ddtvMFbGbVSlvNOJWGKPaknqpQa
	 D+z3T6pvRgXXF9SP+oUnNm2+vtMq6BJ4Dyl42+JB7qxRrD8AAvktmLSikhIqUYkjExxvY
	 mafpJss58ISERE01LFvKLB4hOJ67L2U47IGAUmagCJbJPYRc7PcPPXyWlMVOpxw7dJnjs
	 FBsDsonAxfL1IxOPJZjPraYEGZ2qsnVeXePnmyxuBvbwoh+nGCA0r5Gt5p2zb050GGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873352;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=J1hgLS+jPr9j8PxVA5OVdbIHK32hcBKOg09HoNK5z+g=;
	b=ivSJWKQPlEkVXzAP/yA7VeRMAmbpk9TAexno7o3OQjLV+xObonmfFrNeHMx4YIz+Kz4Z
	 PS/3DXNwHrqdgqGAXioRAQ5t+KhuSeddTxDKvm8BINC4bsOpucV0qdktJQQgnWNQmKlE4
	 KVc6hEzAOLbmrL6IxIYysGZzGuwXzTG8CPIlOowP6of6miRt57mmvBdhCW9VRMrccfU6e
	 WQ8zZud+zmztPCjb1XY59r/4ifyPpU0p6o6C0gNwbY3W/C/L2Haj3SDWwmGJtZ2ygRWVg
	 EIhdcZHvSW6/nJuNwmh5rV/rNTQQaO3jOexwOXaIcLsOqOVyp3nF4ctwr/ztlPKe37A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1rB4BEg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0786606AB16;
	Mon, 21 Dec 2026 17:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1rB4BEg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D66821F00AEC;
	Mon, 21 Dec 2026 17:15:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873351;
	bh=J1hgLS+jPr9j8PxVA5OVdbIHK32hcBKOg09HoNK5z+g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l1rB4BEg4nmwJJ2/XAKbhxzl1uMkf8hgU0+7AaXD1Lp5Yp/yYPedBqvoR5m0tE0f6
	 ecktDdNTmRuFHi6+YAyi9NXfgRvVoIbRXpSjGFLcoa7czxJvgLCc9IB8nYc75LFVSp
	 IHZ0SY5kjlcLE3bqi693JXXaaTFJHcDN89T879zswM4NbxdzbSruOIaT5vk0Vh9DCR
	 qL72whiYvjDT/aL0AAEet9S0zddCR8HTZ5Gb77vBp67yamfuDxHLyDMkOXoyW3IN1y
	 b9kVVLMpFZqXcDQHs51JidOR4GiIzFXZBmO+FeLHkBzGSswcIh9kM6rUf6N6Meehxm
	 /rNPY4eD85UHA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Kaushlendra Kumar <kaushlendra.kumar@intel.com>,
	Len Brown <len.brown@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	lenb@kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] tools/power turbostat: Fix PMT mmap size and bounds check
Date: Mon, 21 Dec 2026 11:50:00 -0500
Message-ID: <20261221171316.1184659-85-sashal@kernel.org>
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

[ Upstream commit cfdb43387f3e6144bc374165ebf6deecb0324470 ]

Remove assert(offset == 0), to allow non-zero PMT offsets.

Fix the pmt_mmio_open() mapping to round-up (offset + size).

Fix the offset bounds check to disallow running past the end of the region.

[lenb: commit message re-write]
Signed-off-by: Kaushlendra Kumar <kaushlendra.kumar@intel.com>
Signed-off-by: Len Brown <len.brown@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `cfdb43387f3e` to the checked-out Linux v7.3.6 tree.** Its
`turbostat` can abort on a valid Intel Platform Monitoring Technology
(PMT) region that starts partway through a page. It also accepts counter
positions with too few bytes left for a complete sample. Both defects
are present locally. The patch applies cleanly, the patched tool builds,
and file-backed tests verified both the mapping length and the counter
boundary. Physical PMT hardware was unavailable for testing.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `tools/power turbostat`. Action `Fix`. The
  stated intent is to correct the PMT mapping size and counter bounds
  check. [Upstream commit](https://kernel.googlesource.com/pub/scm/linux
  /kernel/git/wbg/counter/+/cfdb43387f3e6144bc374165ebf6deecb0324470)
- **1.2 Record:** The complete trailer list is `Signed-off-by:
  Kaushlendra Kumar <kaushlendra.kumar@intel.com>` and `Signed-off-by:
  Len Brown <len.brown@intel.com>`. The body credits Len Brown with
  rewriting the message. It contains no `Fixes`, `Reported-by`, `Tested-
  by`, `Reviewed-by`, `Acked-by`, `Link`, or stable `Cc` trailer.
- **1.3 Record:** The author identifies three problems. The assertion
  requires a zero region offset, the mapping length omits that offset,
  and counter validation permits a read past the region end. The message
  gives no affected release, hardware model, crash trace, or
  reproduction report.
- **1.4 Record:** This is an explicit correctness fix. The local driver
  and counter reader independently confirm the two boundaries described
  in the message.

### Phase 2 — Diff and correctness

- **2.1 Record:** One file changes,
  `tools/power/x86/turbostat/turbostat.c`, with **2 insertions and 4
  deletions** across `pmt_mmio_open()` and `pmt_add_counter()`.
- **2.2 Record:** The first hunk removes `assert(offset == 0)` and
  changes the read-only mapping length from page-rounded `size` to page-
  rounded `offset + size`. The second hunk changes counter registration
  from checking the starting byte to requiring eight bytes remaining.
  Both changes run during setup. [Local mapping code](/home/sasha/linux-
  cve/tools/power/x86/turbostat/turbostat.c:10221) · [Local bounds
  check](/home/sasha/linux-
  cve/tools/power/x86/turbostat/turbostat.c:10400)
- **2.3 Record:** The two offsets have different meanings. The **region
  offset** locates telemetry within the first mapped page. The **counter
  offset** locates a sample within that telemetry. The driver exports
  `offset_in_page(entry->base_addr)` and permits a mapping through the
  page containing the region end. Turbostat already adds both offsets to
  the mapped address. Its documented PMT sample is 64 bits, and the
  x86-64 reader dereferences an eight-byte `unsigned long` before
  masking the requested bits. [PMT driver](/home/sasha/linux-
  cve/drivers/platform/x86/intel/pmt/class.c:110) · [Pointer
  calculation](/home/sasha/linux-
  cve/tools/power/x86/turbostat/turbostat.c:10291) · [Counter
  reader](/home/sasha/linux-
  cve/tools/power/x86/turbostat/turbostat.c:5200) ·
  [Manual](/home/sasha/linux-
  cve/tools/power/x86/turbostat/turbostat.8:82)
- **2.4 Record:** The new predicate accepts the last complete sample,
  where `size - offset == 8`. Short-circuit evaluation rejects `offset >
  size` before the unsigned subtraction. Page rounding matches the
  driver, and the existing optional and required error paths handle
  rejected counters. Regression risk is low.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the assertion and starting-byte check
  to `f0e4ed752fda`, which introduced PMT counters. The original mapping
  expression also omitted the region offset. Release-tag ancestry and
  source inspection place the introduction in **v6.11**. The current
  rounding expression comes from `2f60f03934a5`.
- **3.2 Record:** The candidate has no `Fixes` trailer to follow. I
  inspected both commits identified by blame and verified that both are
  ancestors of local `HEAD`. `2f60f03934a5` corrected the page-rounding
  arithmetic while continuing to round only `size`.
- **3.3 Record:** Recent local changes include PMT file-descriptor
  handling (`11741cc90f91`), Clearwater Forest CPU iteration
  (`5e940dd96bef`), and parsing (`f6719930b2f5`). The adjacent upstream
  commit `3d6fc92be1fe` fixes bit shifts in `pmt_gen_value_mask()`. It
  addresses a separate operation.
- **3.4 Record:** Kumar is a returning turbostat contributor who
  previously corrected PMT telemetry sorting in `cafb47be3f38`. Local
  `MAINTAINERS` identifies Brown, the second signatory, as the turbostat
  maintainer. [Maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:27879)
- **3.5 Record:** No missing prerequisite was found. The local tree has
  the rounding helper, stored region offset, pointer adjustment, and
  counter error paths. I applied and tested this candidate alone,
  without the adjacent mask fix.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` could not retrieve the original submission.
  Direct lore searches were inaccessible, and searches of a lore mirror
  and Patchwork did not identify an individual patch thread. I did
  verify Brown’s October 31 pull request, which explicitly lists this
  commit and the separate mask fix. The archived reply confirms the
  mainline merge. [Maintainer’s pull
  thread](https://yhbt.net/lore/linux-pm/CAJvTdKk8oCKTDyzyyaruaTRQoNLeKn
  ZJofiN6va3=fm9VRmGNQ@mail.gmail.com/)
- **4.2 Record:** `b4 dig -w` could not verify the original recipients.
  Brown sent the later pull request to Linus Torvalds and copied `linux-
  pm` and `linux-kernel`. Individual patch reviewers remain unverified.
- **4.3 Record:** There is no linked bug report or named reporter. The
  archive searches did not establish a field failure, affected-machine
  count, or reporter-assigned severity.
- **4.4 Record:** `b4 dig -a` could not establish revision history. The
  pull request lists mapping/bounds and mask computation as distinct
  commits. The isolated local build and tests establish that this fix
  works independently.
- **4.5 Record:** An exact-subject search of the stable archive mirror
  found no matching discussion. I could not verify a stable nomination,
  objection, or NAK.

### Phase 5 — Call paths

- **5.1 Record:** The only modified functions are `pmt_mmio_open()` and
  `pmt_add_counter()`.
- **5.2 Record:** `pmt_add_guid()` calls `pmt_mmio_open()` on a cache
  miss. `pmt_add_counter()` has three direct call sites: two in
  `pmt_init()` for the built-in `Die%c6` and `CPU%c1e` counters, and one
  in `parse_add_command_pmt()` for a user-specified counter. [Built-in
  callers](/home/sasha/linux-
  cve/tools/power/x86/turbostat/turbostat.c:10447) · [Command-line
  caller](/home/sasha/linux-
  cve/tools/power/x86/turbostat/turbostat.c:11286)
- **5.3 Record:** `pmt_mmio_open()` reads the GUID, size, and offset
  from sysfs, opens `telem` read-only, calls `mmap()`, and stores the
  base and region offset. After validation, `pmt_add_counter()` obtains
  the sample pointer through `pmt_get_counter_pointer()` and stores it
  through `pmt_counter_add_domain()`.
- **5.4 Record:** Startup and reinitialization reach `pmt_init()`. The
  existing `--add pmt` option reaches the same registration code through
  the command-line parser. During sampling, `get_counters()` calls
  `pmt_read_counter()` for thread, core, and package counters. The
  affected operations execute in the turbostat process.
- **5.5 Record:** A scoped search found one PMT mapping-length
  calculation and one matching counter-range check in turbostat. The
  kernel telemetry reader also checks the full requested sample width
  against the endpoint size. [Kernel telemetry
  reader](/home/sasha/linux-
  cve/drivers/platform/x86/intel/pmt/telemetry.c:307)

### Phase 6 — Applicability to the checkout

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, at
  `1a0388846138`. The local source contains all three old expressions:
  the zero-offset assertion at line 10221, size-only rounding at line
  10227, and starting-byte check at line 10400.
- **6.2 Record:** `git apply --check --verbose` accepted both hunks with
  line offsets of −48 and −47. Applying the same diff to an isolated
  copy of the local source and building it with the turbostat Makefile
  succeeded. No backport adjustment was needed.
- **6.3 Record:** The earlier rounding fix is present. Direct inspection
  confirms that it leaves both defects addressed by this candidate in
  place. The checkout’s turbostat files were clean after verification.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** in system-wide impact. The changed file
  builds the x86 userspace power-monitoring utility. The affected
  functionality is Intel PMT counter collection.
- **7.2 Record:** The last 20 local turbostat changes show active
  maintenance, including PMT, counter setup, CPU enumeration, and error
  handling. The affected checks nevertheless date to the original PMT
  support.

### Phase 8 — User impact and risk

- **8.1 Record:** The affected population is users running this tree’s
  turbostat against matching Intel PMT telemetry, through either built-
  in or manually configured counters.
- **8.2 Record:** The assertion is deterministic when a matching region
  reports a nonzero in-page offset. It occurs before opening `telem`, so
  a caller able to read the sysfs metadata can reach it. Sampling
  additionally requires access to the telemetry file, which the driver
  creates with mode `0440`. The bounds defect applies when a counter
  begins inside the region with fewer than eight bytes remaining.
  Hardware prevalence is unverified. [Driver
  permissions](/home/sasha/linux-
  cve/drivers/platform/x86/intel/pmt/class.c:416)
- **8.3 Record:** **MEDIUM severity.** A valid region layout can
  terminate the monitoring process, and an accepted partial sample can
  read beyond the declared telemetry data. The evidence establishes a
  userspace monitoring failure. A kernel crash, privilege escalation, or
  system-wide data loss was not verified.
- **8.4 Record:** **High benefit for affected users, low regression
  risk.** In the patched build, a 4,096-byte region mapped one page at
  region offset zero and two pages at region offset eight. Both returned
  the expected value from their last complete sample. The patched code
  rejected every tested partial-tail position, a four-byte region, and
  an oversized counter offset.

### Phase 9 — Decision

- **9.1 Record:** Evidence for backporting includes the local defects,
  the driver’s mapping contract, two reachable user paths, maintainer
  sign-off, clean application, and passing boundary tests. The limits
  are the narrow hardware population, file-backed testing, and
  unavailable individual review history. The technical case does not
  depend on an unverified field report.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Mapping arithmetic matches the
driver. The patched build passed mapping, sampling, and rejection tests.
|
| Fixes a real user bug | PASS | A valid sysfs offset reaches an
assertion, and the old bounds check admits an incomplete sample. |
| Important issue | PASS | Loss of the monitoring process on valid input
and out-of-region sampling are material tool failures. |
| Small and contained | PASS | One userspace source file, two functions,
+2/−4 lines. |
| No new feature or API | PASS | The existing counter interface gains
correct handling of its documented region and sample widths. |
| Applies to this tree | PASS | Both hunks applied directly to v7.3.6
and the tool built successfully. |

- **9.3 Record:** No exception category is needed. This qualifies as an
  ordinary user-visible correctness fix.
- **9.4 Record:** Backport the standalone commit to this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the local Makefile, resolved `HEAD`, and used path-limited
history to locate the upstream commit. `git show` verified its subject,
full message, authorship, and trailers. |
| 2 | Read the diff, numstat, parent source, driver mapping
implementation, sysfs ABI, telemetry size decoding, and turbostat
manual. They establish the two offset meanings, full sample width, and
scope. |
| 3 | Ran line-limited blame, inspected the introducing and rounding
commits, checked release and `HEAD` ancestry, and searched file and
author history. Inspected the adjacent mask fix and local maintainer
entry. |
| 4 | Ran `b4 dig`, `-a`, and `-w`, retried the lookup, and searched
lore, its mirror, and Patchwork by subject, author, and patch identity.
Read the maintainer’s pull thread and merge reply. Original review,
revisions, field reports, and stable-specific feedback remain
unverified. |
| 5 | Used scoped source searches and function-body reads to trace
command-line registration, built-in registration, pointer construction,
sampling, and the analogous kernel-side width check. |
| 6 | Inspected the exact lines at `HEAD`, checked file history and
local differences, dry-ran the patch, applied it in a temporary copy,
built turbostat, and ran `--version` successfully. |
| 7 | Inspected the utility Makefile, `MAINTAINERS`, and the last 20
commits under the turbostat directory to establish subsystem scope and
activity. |
| 8 | Checked sysfs permissions and assertion ordering. Ran a file-
backed x86-64 fixture against the patched functions, measured the
mappings, read a known final sample, and checked rejection in optional
and required modes. Required mode exited with status 1 and its bounds
diagnostic. `/sys/class/intel_pmt` was absent, so physical-device
behavior and field frequency remain unverified. |
| 9 | Compared the findings with the checked-out stable rules. The
recommendation rests on the local userspace failure, the driver
contract, and the tested patch. |

**YES**

 tools/power/x86/turbostat/turbostat.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/tools/power/x86/turbostat/turbostat.c b/tools/power/x86/turbostat/turbostat.c
index 54a3ea5abe5fe..91b85d9ef9ccf 100644
--- a/tools/power/x86/turbostat/turbostat.c
+++ b/tools/power/x86/turbostat/turbostat.c
@@ -10218,13 +10218,11 @@ struct pmt_mmio *pmt_mmio_open(unsigned int target_guid)
 			break;
 		}
 
-		assert(offset == 0);
-
 		fd_pmt = openat(fd_telem_dir, "telem", O_RDONLY);
 		if (fd_pmt == -1)
 			goto loop_cleanup_and_break;
 
-		mmap_size = ROUND_UP_TO_PAGE_SIZE(size);
+		mmap_size = ROUND_UP_TO_PAGE_SIZE(offset + size);
 		mmio = mmap(0, mmap_size, PROT_READ, MAP_SHARED, fd_pmt, 0);
 		if (mmio != MAP_FAILED) {
 			if (debug)
@@ -10397,7 +10395,7 @@ int pmt_add_counter(unsigned int guid, unsigned int seq, const char *name, enum
 		return 1;
 	}
 
-	if (offset >= mmio->size) {
+	if (offset > mmio->size || mmio->size - offset < 8) {
 		if (mode != PMT_OPEN_TRY) {
 			fprintf(stderr, "%s: offset %u outside of PMT MMIO size %u\n", __func__, offset, mmio->size);
 			exit(1);
-- 
2.53.0

