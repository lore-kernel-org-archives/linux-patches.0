Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874930;
	b=Ugm/cr5HhcIMOVhIPlwKNfiZcuILFgWjDR2OyWwpCkWDNEZ+BW1Iv4HxKv8m/+1e56pG
	 UDAAmaCIut8udKXDOQUETnN/Nqeh5619oJGTo+uxjsxrgjYTUtpePDvz+RR1uAn4l2LCY
	 VGTTP8aqF5GQDxVXxLWD2Hf2eti3TVsiCoQVwQCPt/YLIBcP2XGzA5M7IeLYLq9IgJJGi
	 sHHBlSf9m2F2yTNfML6B2bnauRG1ywVJsy7nyAzDUs6Iwz5dEzvh+jgqi61RPkXe5Lw26
	 kXOt83VZKbr1Kleaofk6bcLa2kL/o2IdW0xjC37FfPRYJXswjKva8so7SeHemBOiQng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874930;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Ykrc+wQ1Afs8w6Y2M49bHdQ4sA06pXrkcbtcrEcCyzg=;
	b=aecY/SZG7MDFCSj3XRP3cM5zXGc7Bp2gM+VBOYH50Mqi8HHTf3kXoHDjq0Ryo1HEZ1JB
	 Ynx6eQ1x/8/hKnMkTaA11J87Bvxg8SutCtBqvwZI+2ie2KmCygQSTn9FoL/dUtp4aDt7C
	 WSr052CHWDTkcFAg1p85CIz/vCPg7YSBXOBNj+jDniMZPSd6PUk0uOtukufJHn9SI+O6w
	 P5LHnyu/HZ1NcjEa4IRzGhuCt+9LUxrlwlU9vI5mQwn38AUQ5ePQoFd/iZXK+YLMM1WKN
	 FAWSQT61gOCXtgFPYSsRkTcSxqFkeQx+o7R3wMmzX88KT4i1yRTBUl3WOe6cKOn7hyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nljFUen9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE1F60730CA;
	Mon, 21 Dec 2026 17:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nljFUen9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 056D21F000DA;
	Mon, 21 Dec 2026 17:42:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874930;
	bh=Ykrc+wQ1Afs8w6Y2M49bHdQ4sA06pXrkcbtcrEcCyzg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nljFUen9ZTXmw/dviPM2AZvG3Ta4hMR1FJQol+v9hY/bRu7sLAKMdLbCskm4Qjbg6
	 pONh/OOBmXEYBfcjac0/dbS71WxX1eZic7v3wu3EGBFNnI9rIX8Wt3l/2zSOBvHAF9
	 zxXWZiHy83YVugy7dix0VekxbCsl8pmsq2p1GEYv5TEPW9Fq97Dolrv3cYvykozCcE
	 SZUGu0jN/Z6ZKWBXrdo+esPsiEm5uxG3WbemdXr3OmNv2giR2a6ORAe1UbQb0U/AL3
	 Ulk6hJAeMPyfVZmAK0W7XGd0C99YtJQTcxrx+T9rucyocMqmxYeS1b/eXWVTbLBOwn
	 61AxPbXCkY88A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: luyuantao <luyuantao@kylinos.cn>,
	Javier Martinez Canillas <javierm@redhat.com>,
	Jocelyn Falempe <jfalempe@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] drm/panic: Fix the loop that causes kmsg to not display correctly
Date: Mon, 21 Dec 2026 12:04:19 -0500
Message-ID: <20261221171316.1184659-944-sashal@kernel.org>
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

From: luyuantao <luyuantao@kylinos.cn>

[ Upstream commit b537d87d2632c9a72afa08755b2de89a5b3ab70f ]

When kmsg_buf completes drawing the screen and yoffset is less than 0,
kmsg_dump_get_buffer continues to obtain the buffer. This potential loop
may cause panic_flush not to be executed immediately or even not to be
executed at all, resulting in a garbled screen display instead of normal
logs

So, the loop should be exited immediately after drawing kmsg_buf

Signed-off-by: luyuantao <luyuantao@kylinos.cn>
Acked-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Jocelyn Falempe <jfalempe@redhat.com>
Link: https://patch.msgid.link/20260126100732.365-1-luyuantao01@163.com
Signed-off-by: Jocelyn Falempe <jfalempe@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I'm recommending YES for 7.3.6. The commit is upstream as b537d87d2632c
(in v7.4-rc). It is a one-line, risk-free fix: once the kmsg panic
screen is full, the kernel keeps walking the rest of the log buffer for
nothing, and that walk delays the screen flush. A later fix to the same
loop is already in this tree, and this one applies cleanly.

## Phase 1: Commit message

**Step 1.1. Record:** The subsystem is `drm/panic`. The verb is "Fix".
The claimed intent is to stop the kmsg panic-screen loop once the screen
is full, so the panic flush runs promptly.

**Step 1.2. Record:**
- Acked-by: Javier Martinez Canillas (Red Hat, DRM developer).
- Reviewed-by: Jocelyn Falempe (author of drm_panic).
- Link: patch.msgid.link/20260126100732.365-1-luyuantao01@163.com.
- Signed-off-by: the author, then Jocelyn Falempe, who committed it.
- There is no Fixes:, Reported-by:, Tested-by: or Cc: stable tag.

**Step 1.3. Record:** Once `yoffset < 0` (screen full), the outer loop
keeps calling `kmsg_dump_get_buffer()`. The commit says this can stop
`panic_flush` from running promptly, or at all, which leaves a garbled
screen instead of the log. No stack trace and no version information are
given.

**Step 1.4. Record:** This is an explicit fix, not one disguised as a
cleanup. The bug is an unbounded amount of useless work in the panic
path.

## Phase 2: Diff analysis

**Step 2.1. Record:** One file, `drivers/gpu/drm/drm_panic.c`, changes
by +2/-1, all in `draw_panic_screen_kmsg()`. It is a surgical change.

**Step 2.2. Record:**
- **Before:** the outer `while (kmsg_dump_get_buffer(...))` runs until
  the whole log buffer has been read, back to `clear_seq`. Once `yoffset
  < 0`, the inner loop (`while (start > kmsg_buf && yoffset >= 0)`)
  draws nothing, so every later iteration is wasted.
- **After:** the outer loop checks `yoffset >= 0` before fetching the
  next chunk. Drawing output is identical; only the wasted fetches are
  skipped.

**Step 2.3. Record:** This is a logic/termination bug that costs a lot
of time. `kmsg_dump_get_buffer()` calls `find_first_fitting_seq()`
(kernel/printk/printk.c:1539). That function walks every record from
`cur_seq` to `next_seq` twice on each call, and each call moves back by
only about one buffer's worth of records. Reading the whole buffer is
therefore O(n²/k), where n is the number of log records and k the
records per buffer. It runs on every kmsg panic screen once the log is
longer than one screen, which is almost always the case after a panic.
With a large `log_buf_len` this becomes a very long stall in panic
context, before the flush and before the reboot timer starts.

**Step 2.4. Record:** The fix is obviously correct. When `yoffset < 0`,
the inner loop is already a no-op, so skipping the fetch cannot change
what is drawn. I see no regression risk.

## Phase 3: Git history

**Step 3.1. Record:** `git blame` puts the loop in 54034bebb22fd4
("drm/panic: Add a kmsg panic screen"), merged for v6.11. That code is
in this tree.

**Step 3.2. Record:** The commit has no Fixes: tag. The effective origin
is 54034bebb22f, which is present here.

**Step 3.3. Record:**
- The commit is standalone.
- Upstream order is b537d87d2632c ("Fix the loop…") followed by
  1ba6405638439 ("Fix kmsg screen hang on a long log line", Cc: stable).
- This tree already carries 1ba64… as 5a9230cfe7b5d. That fix enlarged
  `kmsg_buf` to a static 2048 bytes and added `if (!kmsg_len) break;`.
- So 7.3.6 has the later fix to this loop but not the earlier one.

**Step 3.4. Record:** The author has no other drm commits; this is a
one-off contribution. It was reviewed and committed by Jocelyn Falempe,
who wrote drm_panic.

**Step 3.5. Record:** It has no dependencies. `git apply --check`
against HEAD succeeds ("Hunk #1 succeeded at 573 (offset 3 lines)").

## Phase 4: Mailing list

**Step 4.1. Record:** `b4 dig -a` found two revisions on 2026-01-26:
- In v1 the author fixed the loop differently. Jocelyn agreed: "You're
  right, the loop should stop when the screen is filled". She asked for
  the `while (yoffset >= 0 && kmsg_dump_get_buffer(...))` form.
- v2 uses that form and is what was committed.
- No NAKs. Jocelyn said she would push it to drm-misc-next, so it was
  routed as a normal change rather than as a fix.

**Step 4.2. Record:** It was reviewed by the drm_panic author (Reviewed-
by) and acked by Javier Martinez Canillas. It went to dri-devel.

**Step 4.3. Record:** There is no separate bug report and no reporter.

**Step 4.4. Record:** It is a single patch, not part of a series.

**Step 4.5. Record:** A `lei` search of mail addressed to stable for
this subject found nothing.

## Phase 5: Code semantics

**Step 5.1. Record:** The only function modified is
`draw_panic_screen_kmsg()`.

**Step 5.2. Record:** It is called only from the panic-screen dispatch
(`drm_panic.c:892`) when `panic_screen` is `kmsg`. That dispatch runs
from the drm_panic kmsg dumper during `panic()`.

**Step 5.3. Record:** The key callees are `kmsg_dump_get_buffer()` and
`find_first_fitting_seq()`, both O(n) per call over the remaining
records, plus `draw_line_with_wrap()`.

**Step 5.4. Record:** The path is reached on any panic or oops-to-panic
when the kmsg screen is selected. That screen is opt-in: the Kconfig
default is "user", and it can be changed with `drm.panic_screen=kmsg` or
through sysfs.

**Step 5.5. Record:** The inner loop already has the same `yoffset >= 0`
guard; the fix applies it to the outer loop as well.

## Phase 6: This tree (v7.3.6)

**Step 6.1. Record:** The buggy loop exists in this tree at
`drivers/gpu/drm/drm_panic.c:576` and has been there since v6.11.

**Step 6.2. Record:** The patch applies cleanly with a 3-line offset.

**Step 6.3. Record:** b537d87d2632c is not an ancestor of HEAD. The
related long-log-line fix (5a9230cfe7b5d) is present, does not conflict,
and stays correct with this change.

## Phase 7: Subsystem

**Step 7.1. Record:** The code is the DRM panic handler, the graphical
panic output. Its criticality is IMPORTANT for users who enable the kmsg
screen.

**Step 7.2. Record:** The subsystem is actively developed and has had a
steady stream of fixes in 7.3.y.

## Phase 8: Impact and risk

**Step 8.1. Record:** Users affected are those with `DRM_PANIC` and the
kmsg panic screen enabled.

**Step 8.2. Record:** The trigger is every kmsg panic screen once the
log is longer than one screen, which is essentially always. The cost
grows quadratically with log buffer size. Users cannot trigger it
without first causing a panic.

**Step 8.3. Record:** The failure mode is a long stall in panic context
with IRQs off. That delays or stops the flush (the screen stays garbled
or blank) and delays later dumpers and the reboot. Severity is MEDIUM-
HIGH for panic-path reliability.

**Step 8.4. Record:** The benefit is moderate. The risk is close to
zero: one condition, with drawing output unchanged.

## Phase 9: Synthesis

**For backporting:**
- It is a real defect, confirmed by reading printk's O(n) per-call cost.
- It affects every kmsg panic screen.
- It is a trivially correct one-liner, reviewed by the subsystem author.
- It applies cleanly.
- The sibling fix to the same loop (1ba64…) is already in this tree.

**Against backporting:**
- The kmsg screen is opt-in.
- There is no reported user crash.
- The maintainer routed it to drm-misc-next rather than to fixes.

**Unresolved:** I did not measure the real-world stall time.

**Stable rules checklist:**

1. Obviously correct: PASS.
2. Fixes a real bug: PASS.
3. Important: PASS (panic output may never be flushed).
4. Small: PASS (+2/-1).
5. No new feature: PASS.
6. Applies: PASS.

**Exception categories:** none apply.

## Verification
- [Phase 1] Read the full upstream commit b537d87d2632c and its tags
  (Acked-by Javier, Reviewed-by Jocelyn, no Fixes:).
- [Phase 2] Read `kmsg_dump_get_buffer()` and `find_first_fitting_seq()`
  in kernel/printk/printk.c. Each call walks all remaining records
  twice, which confirms the quadratic waste after the screen fills.
- [Phase 3] `git blame`: the loop comes from 54034bebb22fd4, which `git
  describe --contains` places in the drm-next-2024-07-18 merge (v6.11).
- [Phase 3] `git show 5a9230cfe7b5d`: the long-log-line fix is already
  in 7.3.6, and upstream it comes after b537.
- [Phase 3] `git merge-base --is-ancestor`: b537 is not in HEAD. `git
  describe --contains` gives next-20261020, so it went into v7.4-rc.
- [Phase 4] `b4 dig -a` found v1 and v2. The thread mbox shows Jocelyn
  asking for the v2 form, her Reviewed-by, and her plan to apply it to
  drm-misc-next. No NAKs.
- [Phase 4] `lei` search of mail addressed to stable found no prior
  discussion.
- [Phase 5] Kconfig default for `DRM_PANIC_SCREEN` is "user", so the
  kmsg screen is opt-in. The only caller is `drm_panic.c:892`.
- [Phase 6] `git apply --check` succeeds on 7.3.6 (offset 3 lines).
- UNVERIFIED: how long the stall actually is on real systems with large
  `log_buf_len`.

**YES**

 drivers/gpu/drm/drm_panic.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_panic.c b/drivers/gpu/drm/drm_panic.c
index 1dca0b05e9240..d8afb63c2eeab 100644
--- a/drivers/gpu/drm/drm_panic.c
+++ b/drivers/gpu/drm/drm_panic.c
@@ -573,7 +573,8 @@ static void draw_panic_screen_kmsg(struct drm_scanout_buffer *sb)
 	drm_panic_fill(sb, &r_screen, bg_color);
 
 	kmsg_dump_rewind(&iter);
-	while (kmsg_dump_get_buffer(&iter, false, kmsg_buf, sizeof(kmsg_buf), &kmsg_len)) {
+	while (yoffset >= 0 && kmsg_dump_get_buffer(&iter, false, kmsg_buf,
+	       sizeof(kmsg_buf), &kmsg_len)) {
 		char *start;
 		char *end;
 
-- 
2.53.0

