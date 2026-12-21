Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874635;
	b=00+qqWdpGLnBVWlOHypemXYtNioO4wfqsSkgEXSiIG5JEcW4KzmtEB8hufD7TdgL26TU
	 MOJeWAHtU5FvsftqGDwtwwx6Lt/G9gKnkSFPxxzExoyQfud0mLQf+CkbnsYE0h1WopYLf
	 F0/s6a00gCSqTYRrNeY4gBMeFy/ppa4ssU/cUUvxIMfPj633sWecA17EnOf9FZ7NWVsq7
	 cLRGBFBI+esMX2uyoZR0ToHRz+B5cV6LDv4nKmdD8zs1vKqSymFPkLiXqFSTlQ+eFCBxB
	 u17OpZVmRgq9nTLND/WzG8V5A8nuUmFmXJ4QR6YTDyGhG7e1cKMlMjR67+bGPB4vcjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874635;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=n+g69q3qWAT0Pch1c+fHth+OG6tsKOIz3oCcBiU5dXc=;
	b=bYT43P9JxYFIMcVRMNA7m1fS7Xl5bfYIs4xJVYxHLpfUwJA3QPDUzKSw67B3yXTwKYys
	 DF8OBZptadhrwq/5qZbWrQZ/2b0kpX1fCT53wDRbr1eHO+0WuDlyueMfVLQh+dPPZ2HUH
	 Lo1lrEPV0KRi1fen61FOHub9NmgxJOLO25AJ6R6+8noPe9NShSaBxu4LunsQFTqrZsHNm
	 jsRp/n1s2UKduqpaQwqeYZMbHbMyDaS/1qhJuebZK6n6Ex8qWosFa6haWMbApdbNahCeq
	 k0Zl+mgkChW1Uy5iTr6HKrR/M1tA63gIdbJz/Q/OCX4suCQ7qwQ8q01o/qKwM4Ew/lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IEfpWv0z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111BE607146B;
	Mon, 21 Dec 2026 17:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IEfpWv0z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C47CA1F000D9;
	Mon, 21 Dec 2026 17:37:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874634;
	bh=n+g69q3qWAT0Pch1c+fHth+OG6tsKOIz3oCcBiU5dXc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IEfpWv0z/BnAbRgYakuga7qimZdDbgmHBFQkZPT66urEduDOiU0q5m9vslunYSuuq
	 XFZIYtFx550kPnRg0hQSGIvHT9j4ubdjPgV8xRUGq2mFOzIv4gIDrwCz/WoKwPRvjR
	 5JXYB46ac7megGERI+sIVXgXji0SyhjrfvK5yMWP5thDJCQ+kSMeCaMNYJFBw9NlUd
	 dXbR4BC+gJCNRfbaw3YGNitjW5mTjv+9KMAafzOqmjkKn0xxwFbOAenLauvSGtqdn2
	 WgxmTjMsGb7+L4L2RQW8fopdEkJnxgcLy2bqUuaLEZzEIA7EKwMNCWTONWTbhH1x1C
	 WtzuKWP1zbQbA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>,
	Thomas Gleixner <tglx@kernel.org>,
	John Stultz <jstultz@google.com>,
	Sasha Levin <sashal@kernel.org>,
	tglx@linutronix.de,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] timekeeping: Use READ_ONCE/WRITE_ONCE() for ktime_sec to prevent tearing
Date: Mon, 21 Dec 2026 12:01:31 -0500
Message-ID: <20261221171316.1184659-776-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Thomas Weißschuh <thomas.weissschuh@linutronix.de>

[ Upstream commit bc5b66c300b87544e6861b8dff8c45958603cba5 ]

The timekeeper update path uses a bulk memcpy() to synchronize the
timekeeper structure, which is not guaranteed to be atomic. This allows for
torn reads in ktime_get_seconds() which bypasses the sequence counter
protection for performance.

To prevent reading a torn ktime_sec value, enforce atomic-like
access by using WRITE_ONCE() for the critical field before the bulk
memcpy() in timekeeping_update_from_shadow(). Correspondingly, use
READ_ONCE() in ktime_get_seconds() to ensure a fresh, consistent load
from memory.

The same was done for xtime_sec and ktime_get_real_seconds() in commit
d7fc133bf91f ("timekeeping: Use READ_ONCE/WRITE_ONCE() for xtime_sec to
prevent tearing").

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Acked-by: John Stultz <jstultz@google.com>
Link: https://patch.msgid.link/20260903-timekeeping-ktime_sec-v1-1-b33017536aa9@linutronix.de
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Backport analysis: "timekeeping: Use READ_ONCE/WRITE_ONCE() for
ktime_sec to prevent tearing" (upstream bc5b66c300b87) for v7.3.6

My verdict is YES, but the benefit is small. This is a two-line, zero-
risk fix for a lockless data race. No real-world tearing has been
reported. The same fix for `xtime_sec` (d7fc133bf91f) came from a syzbot
KCSAN report. It is already in v7.3, so this commit makes the two fields
consistent.

## Phase 1: Commit message

- **Step 1.1 Record:** Subsystem is `timekeeping:` (kernel/time). The
  verb is "Use … to prevent tearing", a race/data-integrity fix. Intent:
  stop torn reads of `ktime_sec` in `ktime_get_seconds()`.
- **Step 1.2 Record:** Tags:
  - Signed-off-by: Thomas Weißschuh (author, linutronix)
  - Signed-off-by: Thomas Gleixner (timers maintainer)
  - Acked-by: John Stultz (timekeeping maintainer)
  - Link: patch.msgid.link/20260903-timekeeping-ktime_sec-v1-1-…
  - No Reported-by, Tested-by, Fixes: or Cc: stable.
- **Step 1.3 Record:** `timekeeping_update_from_shadow()` publishes the
  shadow timekeeper with a bulk `memcpy()` inside the seqcount write
  section. `ktime_get_seconds()` reads `ktime_sec` with no seqcount.
  Because `memcpy()` is not guaranteed to store each word atomically, a
  concurrent reader can see a torn value. The commit points to
  d7fc133bf91f, which fixed the same thing for `xtime_sec`. No affected
  versions are given; the reader dates from 2014.
- **Step 1.4 Record:** This is a data-race fix written as an annotation.
  It applies the same pattern as the earlier, syzbot-reported sibling to
  the one remaining lockless seconds reader.

## Phase 2: Diff

- **Step 2.1 Record:** One file, `kernel/time/timekeeping.c`, +3/−1 (one
  comment line, one `WRITE_ONCE`, one `READ_ONCE`). Functions touched:
  `timekeeping_update_from_shadow()` and `ktime_get_seconds()`. A small,
  surgical change.
- **Step 2.2 Record:**
  - **Hunk 1:** Before, `ktime_sec` reached `tk_core` only through
    `memcpy`. Now `WRITE_ONCE(tkd->timekeeper.ktime_sec, tk->ktime_sec)`
    runs first. The later `memcpy` then rewrites the same bytes, so even
    a byte-wise copy can't expose a mixed value.
  - **Hunk 2:** The plain `return tk->ktime_sec` becomes `READ_ONCE()`,
    a single marked load.
- **Step 2.3 Record:** Category (b), a data race fixed with
  `READ_ONCE`/`WRITE_ONCE`. The broken part is the lockless reader
  racing a non-atomic `memcpy` writer. The fix stores the new value
  atomically before the bulk copy.
- **Step 2.4 Record:** The fix is obviously correct and identical in
  shape to the `xtime_sec` lines just above it. Regression risk is
  essentially none: one extra aligned store per timekeeper update, and
  the reader still returns the same value.

## Phase 3: Git history

- **Step 3.1 Record:** `git blame` puts the `ktime_get_seconds()` body
  in 9e3680b1750b9a (Heena Sirwani, 2014). The `WRITE_ONCE(xtime_sec)`
  line and comment come from d7fc133bf91f; the `memcpy` line from
  147ba943024e56 (2024). The racy reader has been in place since about
  v3.19.
- **Step 3.2 Record:** There is no Fixes: tag. The referenced sibling
  d7fc133bf91f is in this tree: `git merge-base --is-ancestor` confirms
  it is in v7.3-rc1 and v7.3.
- **Step 3.3 Record:** Since v7.3, the tree has two later timekeeping
  changes (ab32bad9df6f6, 427810d79c66a). Neither touches these hunks.
  This is a standalone single patch.
- **Step 3.4 Record:** The author is a regular timekeeping and vDSO
  contributor at linutronix. It was applied by tglx and acked by John
  Stultz, both maintainers.
- **Step 3.5 Record:** The only dependency is the context from
  d7fc133bf91f, which is present. `git apply --check` of the upstream
  diff succeeds on v7.3.6.

## Phase 4: Mailing list

- **Step 4.1 Record:** `b4 dig -a` finds only v1 (2026-09-03) plus the
  tip-bot2 "timers/core" commit notice (2026-09-29). The full thread,
  fetched with `lei`, has 3 messages: the patch, John Stultz's Acked-by,
  and the tip-bot notice. There are no objections or NAKs and no stable
  discussion. It went to timers/core, not timers/urgent, so the
  maintainers didn't treat it as urgent.
- **Step 4.2 Record:** Cc list: tglx, Stephen Boyd, John Stultz (the
  timekeeping maintainers) and linux-kernel.
- **Step 4.3 Record:** There is no bug report for `ktime_sec`. The
  sibling's report (syzbot+72789cd1697965e714ca) is "KCSAN: data-race in
  ktime_get_real_seconds / timekeeping_update_from_shadow". It was a
  304-byte memcpy write reached from `clock_adjtime`, with "value
  changed: 0x77359b00 -> 0x77359c00". `ktime_sec` sits in the same
  memcpy and has the same exposure.
- **Step 4.4 Record:** Not part of a series.
- **Step 4.5 Record:** Neither this commit nor d7fc133bf91f appears in
  ~/stable-queue, so the sibling has not gone to older stable trees.
  That matters less for 7.3.y, which already has it from mainline.

## Phase 5: Code semantics

- **Step 5.1 Record:** Functions: `timekeeping_update_from_shadow()` and
  `ktime_get_seconds()`.
- **Step 5.2 Record:** `ktime_get_seconds()` is called from 34 files,
  including btrfs transaction aging, nfsd (`nfs4state` bloom-filter swap
  timing, export stats), ocfs2 orphan scan, ubifs, cgroup cpuset-v1 and
  networking.
- **Step 5.3 Record:** The writer runs on every timekeeper update: tick,
  settimeofday, adjtimex, and clock_adjtime (as in the syzbot trace).
- **Step 5.4 Record:** The race is reachable all the time (tick vs. any
  reader), and an unprivileged user can trigger readers. Whether a torn
  value actually shows up depends on how the arch's memcpy stores an
  aligned word.
- **Step 5.5 Record:** The only other lockless seconds reader,
  `xtime_sec`, was already fixed the same way. Only `um` uses the
  generic byte-wise `lib/string.c` memcpy; other arches use their own
  word or wide copies.

## Phase 6: This tree (v7.3.6)

- **Step 6.1 Record:** `git describe` reports v7.3.6. The buggy code is
  here: line 1173 is `return tk->ktime_sec;` and lines 866–867 are
  `WRITE_ONCE(xtime_sec)` then `memcpy`.
- **Step 6.2 Record:** The patch applies cleanly (checked).
- **Step 6.3 Record:** No equivalent `ktime_sec` fix is present.

## Phase 7: Subsystem

- **Step 7.1 Record:** kernel/time timekeeping is CORE and affects all
  users.
- **Step 7.2 Record:** It is actively developed (aux clocks, NTP rework
  in the 7.x cycle). This particular reader is mature and unchanged
  since 2014.

## Phase 8: Impact and risk

- **Step 8.1 Record:** Universal; every arch and config.
- **Step 8.2 Record:**
  - The concurrent race happens constantly and needs no privilege.
  - A visible tear needs memcpy to split the aligned `unsigned long`
    store while the value carries across a byte or word boundary.
  - That is architecturally allowed (e.g. x86 `rep movsb` with FSRM) but
    very unlikely in practice.
  - KCSAN will flag it, as it did for `xtime_sec`.
- **Step 8.3 Record:**
  - If a tear happens, `ktime_get_seconds()` briefly returns a wrong
    monotonic second count. It could jump back or forward by 256 seconds
    or more.
  - That could misfire timeouts in btrfs, nfsd or ocfs2.
  - Severity: MEDIUM if hit, but the probability is low. Without the
    fix, KCSAN reports it as a data race.
- **Step 8.4 Record:** Benefit is low to medium (closes a real data race
  in a core API and matches the sibling already in 7.3). Risk is very
  low (3 lines, annotation only, no behaviour change on the normal
  path). The ratio favours backporting.

## Phase 9: Synthesis

**Step 9.1 Record:**
- **For:**
  - It fixes a real lockless data race of the same class syzbot/KCSAN
    reported for `xtime_sec`.
  - Core timekeeping API with many callers.
  - Trivial and obviously correct; acked by the maintainers.
  - Applies cleanly, and its context fix is already in 7.3.
- **Against:**
  - No report for `ktime_sec` itself.
  - Practical tearing on mainstream arches is unlikely.
  - Maintainers queued it as non-urgent (timers/core) without Cc:
    stable.
  - The sibling wasn't backported to older trees.
- **Unresolved:** Whether syzbot has a separate `ktime_get_seconds`
  KCSAN report; I found none.

**Step 9.2 Record:**
1. Obviously correct: PASS. It mirrors the existing `xtime_sec` lines.
2. Real bug: PASS. A KCSAN-class data race in which a torn read is
   architecturally possible.
3. Important issue: PASS, marginally. A torn monotonic time could
   misfire timeouts.
4. Small: PASS. +3/−1 in one file.
5. No new features: PASS.
6. Applies to this tree: PASS. `git apply --check` succeeds.

**Step 9.3 Record:** No exception category applies.

**Step 9.4 Record:** Borderline but positive. The risk is essentially
nil, it closes a real data race in a core time API, and it completes the
pairing with the sibling fix already shipped in 7.3.

## Verification

- [Phase 1] Read the commit message and tags: Acked-by John Stultz, SoB
  tglx; no Reported-by, Fixes: or Cc: stable.
- [Phase 2] Diff: one `WRITE_ONCE` before the `memcpy` in
  `timekeeping_update_from_shadow()`, one `READ_ONCE` in
  `ktime_get_seconds()`, one comment line.
- [Phase 3] `git describe` / Makefile: tree is v7.3.6.
- [Phase 3] `git blame`: reader from 9e3680b1750b9a (2014);
  `WRITE_ONCE(xtime_sec)` from d7fc133bf91f; `memcpy` from
  147ba943024e56.
- [Phase 3] `git merge-base --is-ancestor d7fc133bf91f7 v7.3-rc1`: true,
  so the sibling is in this tree.
- [Phase 3] `git log v7.3..HEAD -- kernel/time/timekeeping.c`: only
  ab32bad9df6f6 and 427810d79c66a, neither touching these hunks.
- [Phase 3] Located the upstream commit as bc5b66c300b87 on
  origin/master; `git describe --contains` gives pm-7.4-rc1-2~8^2~5, so
  it was merged for 7.4-rc1.
- [Phase 3/6] `git apply --check` of the upstream diff on v7.3.6:
  applies cleanly.
- [Phase 4] `b4 dig -c bc5b66c300b87 -a`: v1 only, plus the tip-bot2
  timers/core notice.
- [Phase 4] `lei` fetch of the thread: 3 messages; John Stultz's Ack; no
  objections; no stable discussion.
- [Phase 4] `lei` fetch of the syzbot+72789cd1697965e714ca report: KCSAN
  data-race between `ktime_get_real_seconds` and
  `timekeeping_update_from_shadow`, 304-byte memcpy write from
  `clock_adjtime`, value changed.
- [Phase 4] Grepped ~/stable-queue and ~/stable-ai for d7fc133bf91f: no
  hits, so the sibling was not queued for older stable trees.
- [Phase 5] `git grep "ktime_get_seconds()"`: 34 files, including btrfs,
  nfsd, ocfs2, ubifs and cpuset-v1.
- [Phase 5] `include/linux/timekeeper_internal.h`: `ktime_sec` is
  `unsigned long`, `xtime_sec` is `u64`.
- [Phase 5] Generic byte-wise memcpy in lib/string.c is used only by
  `um`; other arches define `__HAVE_ARCH_MEMCPY`.
- UNVERIFIED: whether any production system has actually seen a torn
  `ktime_sec`. No report found; the commit came from code inspection by
  analogy. This did not drive the decision.
- UNVERIFIED: whether syzbot has an open KCSAN report specifically for
  `ktime_get_seconds`. None found.

**YES**

 kernel/time/timekeeping.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index bd0602103241d..be72cfd2b1ca0 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -862,8 +862,10 @@ static void timekeeping_update_from_shadow(struct tk_data *tkd, unsigned int act
 	 *
 	 * Write xtime_sec first so that even if the memcpy() tears the store
 	 * data integrity is provided for ktime_get_real_seconds().
+	 * The same goes for ktime_sec and ktime_get_seconds().
 	 */
 	WRITE_ONCE(tkd->timekeeper.xtime_sec, tk->xtime_sec);
+	WRITE_ONCE(tkd->timekeeper.ktime_sec, tk->ktime_sec);
 	memcpy(&tkd->timekeeper, tk, sizeof(*tk));
 	write_seqcount_end(&tkd->seq);
 }
@@ -1170,7 +1172,7 @@ time64_t ktime_get_seconds(void)
 	struct timekeeper *tk = &tk_core.timekeeper;
 
 	WARN_ON(timekeeping_suspended);
-	return tk->ktime_sec;
+	return READ_ONCE(tk->ktime_sec);
 }
 EXPORT_SYMBOL_GPL(ktime_get_seconds);
 
-- 
2.53.0

