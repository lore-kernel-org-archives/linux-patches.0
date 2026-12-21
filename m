Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874965;
	b=bLZsYzskWS4nMjGermfkjHvK45uBFrZWfjUeBngZncUKqq0RtB+GBD82ZPyG3ivVMET3
	 0rfTAQfqVy+KexpP6rRA4ANhZal8PscBfm73eSogMMYz4pi5GbVY6fzsD33+vN3uxC2nG
	 nOk+fjhx6kqkk7xvNRjHe35mNi+52YL1JmT/Y53rOPpvEGbI2Wi2U6BexssNdxIs+SO1g
	 TMeWFrH/Tn6MMKtLoDy5F9mcrG7xZFcvtZIVL2Do88q63q+nsoheLAvF1HbkDOcPNPIbf
	 VCqUwBngL083kAQrz0uS6huuQA7mmJjdzjaoiS+5mN8nepqSjMZhHcJxfQyZzDm1GHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874965;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=1ER2divek8n83e6H+RHq+MuWdgh2KDo8RXmZ6p7iuVI=;
	b=tHBaQYcuavLLLtv8Ddc5MQWOUR2LSK2WPiz0+9fkqo4FaWr9tZTilMlPr2y77qYJOSAc
	 PwYy1IyuOFsOkzFQdEEA9sMSrPSGpNAYylsL7Q1YAsDJxK5ZREVCS2glVSuwlTzP5PwJj
	 l2vsx6C1ktOBupHTbCDyQJbR3eO7YxkwkOgYJOzOYQJCQcCj4pLQsajVhxiuJsOYr1HCE
	 uIf80uzX14WeIVsmsERP9bRFv9yq4/iSff3Gf9rghQMfenVAC5iehGugvRKoX/RkNN3Hp
	 aIUT2yIcAVoGSKBeNeJMBufELVH/yDGsu4eliKmrVxINSui8MC2F+G8fXFLjG6CCSQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsI4F6kZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80268616910A;
	Mon, 21 Dec 2026 17:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsI4F6kZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65BDA1F000DD;
	Mon, 21 Dec 2026 17:42:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874965;
	bh=1ER2divek8n83e6H+RHq+MuWdgh2KDo8RXmZ6p7iuVI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hsI4F6kZmeqJi392RmNWPfF90ah7+0Pr3PzfDLWzDKUoZa9WG+dBBDoujIB5hyEfj
	 mTwXv3wEbzeco0nzB0CBLxl0sIVdw9/DIzWSoYFYkfWmfV9DYOX+ympr25IJj3YncK
	 X5pMsVlAC77aehRBUPJYRrJz/jVjWle7uPV5jhvJp72SZS4D4c1Fa0fdMLDErwvbx6
	 4hXzPcBiYdWrybO2y1uAu15t9HBefFpyxThUXhuvY0LRo1AUYrxrPOSYnHHVC8N72t
	 q1BZUAkK5skDbipYOZ6Er1Ix2CRROeQZAVuYLguOvjFbFdu2UB5ACYd77TKMJoaCDs
	 jfWy0l5N+MmWg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Benjamin Marzinski <bmarzins@redhat.com>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	agk@redhat.com,
	snitzer@kernel.org,
	dm-devel@redhat.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] dm-mpath: check values in hst_status while holding spinlock
Date: Mon, 21 Dec 2026 12:04:39 -0500
Message-ID: <20261221171316.1184659-964-sashal@kernel.org>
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

From: Benjamin Marzinski <bmarzins@redhat.com>

[ Upstream commit 17383c7b81b9fa0736bae1db21fed200eff3c6e3 ]

To keep the values of pi->historical_service_time,
pi->outstanding, and pi->stale_after consistent, get them while
holding a spin_lock in hst_status(), like all other accesses do.

Signed-off-by: Benjamin Marzinski <bmarzins@redhat.com>
Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `17383c7b81b9` to the checked-out **v7.3.6** tree. An
administrator querying a busy multipath device can receive a service-
time estimate, outstanding I/O count, and staleness deadline from
different moments. The fix takes the same per-path lock that protects
the writers. I verified that a three-way merge brings across exactly
three lines and that the resulting selector compiles. Neither earlier
patch in the series is required.

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `dm-mpath` and the verb is “check.”
  The stated intent is to read three related path statistics while
  holding their spinlock.
- **1.2 Record:** The complete trailers are `Signed-off-by: Benjamin
  Marzinski <bmarzins@redhat.com>` and `Signed-off-by: Mikulas Patocka
  <mpatocka@redhat.com>`. There are no other trailers.
- **1.3 Record:** The author identifies inconsistent status values and
  attributes them to an unlocked read. The message gives no affected
  version, user report, reproducer, sanitizer finding, or crash trace.
- **1.4 Record:** The cover letter calls the series minor cleanups. This
  patch fixes a data race: I/O completion updates all three fields
  inside one critical section, while the existing status reader can
  observe that update partway through. [Original
  submission](https://lore.kernel.org/dm-
  devel/20261008202809.1976567-4-bmarzins@redhat.com/) · [Local
  completion handler](/home/sasha/linux-cve/drivers/md/dm-ps-historical-
  service-time.c:492)

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/md/dm-ps-historical-service-
  time.c`, gains three lines and loses none. Both hunks are in
  `hst_status()`.
- **2.2 Record:** The first hunk declares `unsigned long flags`. The
  second wraps the existing per-path `STATUSTYPE_INFO` formatting call
  in `spin_lock_irqsave()` and `spin_unlock_irqrestore()`. The format
  string and field order stay identical.
- **2.3 Record:** `hst_start_io()` increments `outstanding` under
  `pi->lock`. `hst_end_io()` holds that lock while decrementing
  `outstanding`, updating `historical_service_time`, and deriving
  `stale_after` from the new estimate. Acquiring `pi->lock` makes the
  three values a coherent snapshot for that path. [Status
  reader](/home/sasha/linux-cve/drivers/md/dm-ps-historical-service-
  time.c:237) · [I/O writers](/home/sasha/linux-cve/drivers/md/dm-ps-
  historical-service-time.c:461)
- **2.4 Record:** `multipath_status()` already holds `m->lock` with IRQs
  disabled. The new inner lock saves and restores that state. Its body
  performs bounded integer formatting into a kernel buffer. I found no
  reverse acquisition of `m->lock` under `pi->lock` in the inspected
  paths. The regression risk is brief contention with I/O accounting on
  the queried path. [Outer lock](/home/sasha/linux-cve/drivers/md/dm-
  mpath.c:1802) · [Formatting macro](/home/sasha/linux-
  cve/include/linux/device-mapper.h:673)

### Phase 3 — Git history

- **3.1 Record:** `git blame` attributes the unlocked reads to
  `2613eab11996`, which introduced the Historical Service Time selector.
  Ancestry checks place it in v5.8-rc1 and v5.8, outside v5.7, and in
  the local `HEAD`.
- **3.2 Record:** There is no `Fixes:` trailer to follow. Inspection of
  the blamed introduction independently confirmed that the original
  status reader lacked the lock.
- **3.3 Record:** Upstream, `fe9d8c26ab25` simplified weight setup and
  `eba776a4d9e4` changed repeat-count handling immediately before this
  fix. The second commit changed an adjacent line in the table-status
  branch, which explains the patch-context mismatch.
- **3.4 Record:** Both Marzinski and Patocka are listed device-mapper
  maintainers. The file-limited author history confirms Marzinski wrote
  the other two patches and has contributed other DM locking fixes.
  [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:7506)
- **3.5 Record:** The fix has no functional prerequisite. The local tree
  already has `pi->lock`, its initialization, and both protected
  writers. Applying the locking change alone preserved the local repeat-
  count behavior.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the submission by patch ID. It was
  v1, patch 3/3, posted October 8, 2026. The only reply in the recovered
  thread was Patocka accepting all three patches. It contained no
  objection, revision request, test result, or stable nomination.
  [Series thread](https://lore.kernel.org/dm-
  devel/20261008202809.1976567-1-bmarzins@redhat.com/T/) · [Maintainer
  reply](https://lore.kernel.org/dm-
  devel/9ade9725-7a00-3702-6e3e-4afebef9f836@redhat.com/)
- **4.2 Record:** `b4 dig -w` identified Marzinski, Patocka, Mike
  Snitzer, Alasdair Kergon, and `dm-devel@lists.linux.dev`. Patocka’s
  reply establishes his acceptance. The recipient list alone establishes
  no individual review by the others.
- **4.3 Record:** Neither the commit nor the recovered thread links a
  bug report. The number of affected users is unverified.
- **4.4 Record:** The cover letter and both sibling patches confirm that
  weight calculation and table repeat-count reporting are separate
  changes. Neither supplies synchronization used by patch 3.
- **4.5 Record:** The stable archive mirror returned no matches for the
  subject phrase or for the combination of `historical_service_time` and
  `stale_after`. I found no stable-specific nomination or objection in
  those searches.

### Phase 5 — Code semantics

- **5.1 Record:** `hst_status()` is the sole modified function. It is
  registered as `hst_ps.status`. [Callback
  registration](/home/sasha/linux-cve/drivers/md/dm-ps-historical-
  service-time.c:523)
- **5.2 Record:** `multipath_status()` calls the selector for the
  priority group and for each path. The changed branch runs for a non-
  null path in INFO mode. The competing writers run through both
  request-based and bio-based multipath mapping and completion.
  Successful completion can reach the writer without acquiring the
  status reader’s `m->lock`. [Per-path status call](/home/sasha/linux-
  cve/drivers/md/dm-mpath.c:1884) · [Request and bio
  completion](/home/sasha/linux-cve/drivers/md/dm-mpath.c:1646)
- **5.3 Record:** Inside the new critical section, `DMEMIT` calls
  `scnprintf()` if buffer space remains. The status ioctl copies the
  result to userspace later. [Formatting](/home/sasha/linux-
  cve/include/linux/device-mapper.h:673) · [Userspace
  copy](/home/sasha/linux-cve/drivers/md/dm-ioctl.c:2233)
- **5.4 Record:** `DM_TABLE_STATUS` reaches `table_status()` →
  `retrieve_status()` → `multipath_status()` → `hst_status()`.
  `DM_DEV_WAIT` can also return target status after an event. The
  control ioctl requires `CAP_SYS_ADMIN`. [Status
  dispatch](/home/sasha/linux-cve/drivers/md/dm-ioctl.c:1392) ·
  [Capability check](/home/sasha/linux-cve/drivers/md/dm-ioctl.c:2179)
- **5.5 Record:** The closest comparison is in the same driver.
  `hst_fill_compare()` already takes `pi->lock` to read these exact
  three fields for path selection. The sibling queue-length and service-
  time selectors use atomic reads for their live counters. [HST
  comparison reader](/home/sasha/linux-cve/drivers/md/dm-ps-historical-
  service-time.c:345)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The unlocked status read is present at lines 252–253.
  The local build configuration disables `CONFIG_DM_MULTIPATH`, so the
  defect applies to kernels built from this tree with the HST selector
  enabled. [Local read](/home/sasha/linux-cve/drivers/md/dm-ps-
  historical-service-time.c:252) · [HST
  configuration](/home/sasha/linux-cve/drivers/md/Kconfig:496)
- **6.2 Record:** Default `git apply --check` rejected the second hunk
  because the local table branch emits `"0 "` where the upstream context
  prints `pi->repeat_count`. A two-line-context diff passed. A three-way
  file merge independently produced exactly the intended three
  additions, and the merged x86-64 selector object compiled against this
  checkout.
- **6.3 Record:** The direct source inspection and file-limited history
  found no equivalent local fix. The status read still lacks the
  writers’ lock.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT.** This is device-mapper multipath,
  specifically the optional Historical Service Time path selector. The
  affected interface reports block-path statistics.
  [Kconfig](/home/sasha/linux-cve/drivers/md/Kconfig:496)
- **7.2 Record:** The local DM history includes recent locking, crash,
  and I/O fixes. The HST file’s most recent local changes were
  allocation conversions. Blame shows the affected read dates to the
  selector’s introduction.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is administrators and
  monitoring software reading status for a multipath device configured
  with `historical-service-time`.
- **8.2 Record:** A status query must overlap I/O accounting on the same
  path. This is reachable during normal operation with active I/O. The
  query requires `CAP_SYS_ADMIN`. No field evidence establishes how
  often an inconsistent result is observed.
- **8.3 Record:** **MEDIUM for status correctness.** A query can combine
  a new outstanding count with an older service-time estimate or
  deadline. The fields are also `u64`, for which the kernel documents a
  tearing hazard on 32-bit architectures. I did not observe a torn read.
  The demonstrated consequence is inaccurate telemetry. Path selection
  already uses its own locked snapshot. [Field
  declarations](/home/sasha/linux-cve/drivers/md/dm-ps-historical-
  service-time.c:54) · [Kernel note on tearing](/home/sasha/linux-
  cve/include/linux/u64_stats_sync.h:6)
- **8.4 Record:** **Modest benefit, low regression risk.** The patch
  fixes the existing status interface during ordinary I/O. Its cost is
  holding one existing per-path lock while formatting three numbers
  during a query. That trade-off favors backporting.

### Phase 9 — Synthesis

- **9.1 Record:** The evidence for inclusion is the verified
  reader/writer race, the userspace-visible result, and a three-line fix
  that merges and compiles independently. The limiting factors are
  diagnostic-only impact and the extra lock hold during formatting.
  Production incidence, live-kernel stress behavior, and contention cost
  remain unmeasured.
- **9.2 Record:**

  | Stable criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Matches the writers’ locking.
  The object compiled, and a focused callback test passed with
  instrumented locking. |
  | Fixes a real user-visible bug | PASS | The status ioctl exposes
  three values that can be sampled across one completion update. |
  | Fixes an important issue | PASS | The existing interface can give a
  misleading account of an active storage path. Severity is limited to
  reporting correctness. |
  | Small and contained | PASS | Three additions in one function. |
  | No new feature or API | PASS | The existing status fields, order,
  and format are preserved. |
  | Applies to this checkout | PASS | Verified three-way merge and
  object build. The default textual diff has one context mismatch. |

- **9.3 Record:** No exception category applies. The ordinary bug-fix
  criterion covers the change. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7)
- **9.4 Record:** Backport the locking commit on its own to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the checkout using `git describe HEAD`, `git rev-parse
HEAD`, and the Makefile. Located the candidate with a file-limited
upstream search after local `master` returned no match. `git show`
verified the message and trailers. Initial sandbox starts failed because
`/tmp` had exhausted its inodes. The checkout checks succeeded on retry.
|
| 2 | Compared the candidate blobs and inspected the commit diff,
`DMEMIT`, numeric `scnprintf()` path, and lock scopes. Confirmed three
additions and one affected status branch. |
| 3 | Ran line-limited blame, inspected the introducing commit and both
series predecessors, checked release and `HEAD` ancestry, searched file
and author histories, and consulted `MAINTAINERS`. |
| 4 | Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m` and read all five
recovered messages. Direct lore web fetches failed. The archive mirror
independently found the dm-devel submission and returned no stable
matches for the two searches. |
| 5 | Semcode was unavailable. `git grep`, `rg`, and direct source reads
verified callback registration, ioctl dispatch and privilege, both I/O
modes, formatter behavior, and sibling selectors. |
| 6 | Ran default and reduced-context apply checks, merged the three
file versions in a temporary directory, compared the result with `HEAD`,
and built the merged selector object with Kbuild. The tracked file
remained untouched. |
| 7 | Checked HST’s Kconfig and Makefile entries, the local `.config`,
and the 20 most recent path-limited DM changes. |
| 8 | Ran the merged `hst_status()` in a userspace harness with an
instrumented mutex standing in for the spinlock. A reader overlapping a
held writer lock returned the complete updated tuple. Bounded INFO
output, TABLE, IMA, no-path output, and lock-state restoration checks
passed. Live kernel, lockdep, and 32-bit runtime behavior remain
unverified. |
| 9 | Checked the six requested criteria against the local stable rules
and the evidence above. The decision relies on the verified status race
and tested backport, without assuming a crash, data loss, or security
impact. |

**YES**

 drivers/md/dm-ps-historical-service-time.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/md/dm-ps-historical-service-time.c b/drivers/md/dm-ps-historical-service-time.c
index c4755112287a7..8dc832cef8da9 100644
--- a/drivers/md/dm-ps-historical-service-time.c
+++ b/drivers/md/dm-ps-historical-service-time.c
@@ -239,6 +239,7 @@ static int hst_status(struct path_selector *ps, struct dm_path *path,
 {
 	unsigned int sz = 0;
 	struct path_info *pi;
+	unsigned long flags;
 
 	if (!path) {
 		struct selector *s = ps->context;
@@ -249,8 +250,10 @@ static int hst_status(struct path_selector *ps, struct dm_path *path,
 
 		switch (type) {
 		case STATUSTYPE_INFO:
+			spin_lock_irqsave(&pi->lock, flags);
 			DMEMIT("%llu %llu %llu ", pi->historical_service_time,
 			       pi->outstanding, pi->stale_after);
+			spin_unlock_irqrestore(&pi->lock, flags);
 			break;
 		case STATUSTYPE_TABLE:
 			DMEMIT("0 ");
-- 
2.53.0

