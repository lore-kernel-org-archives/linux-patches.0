Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873276;
	b=Evj1FYOzYzxUH7SYKHpRe87Q3rGCTH73eClg8T2GuYh3do/jozMBFJHP/5cOP1wAQsmh
	 p2eZ8Ab12AmTNet4A6llVv9/FPxYZLEzyvRNKOu3rOI5FbeO4C7tt0nZPR94HiXrHLMx+
	 gEGxTaNznC0BKag38uq6vanITQSbjta5DIYmUZ9zWYPSGo+Kdnudbu/kNxaHxP2O2ZQ2h
	 H7VUzPnCOuWkjngvgtXLy7nooBNWjmdZmh14RqJiqJABwmXckVx/wHUthY7QKaloTd6XC
	 q4ohFJ4AZIxdi7ont6TQudbwH6SECNYfB+na7NDOd+zNOM/jrWpHWmdL4K6zyx0jImw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873276;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=sO22s4bN5D3jEvpTtuzPd2kNXIjZxxWAc2F7I+CFJu4=;
	b=XpShWstRV2YOJ4rY/UfTfyYsQIsVp/Tx7iphbzRidyQFj6gGaBTwPAaDS34PnLgk2JMP
	 0pVKX/GUDHQMs31EUqHXjcwHTC1TBqtlKLUt3lGeJQdG3C3ro2dbkgXE3mJBPlkILCxjF
	 iCDp+Qvgwp4kMo3ZPF10pW7Nv8P0bg1UDhcQlEkGNSUU7t4gsWjVS7RhuqXRsom6dU6HP
	 27DnAl3/4rs4g5WQBctV9VqOeZBhKU3ml8Ci1H96JSXEM0vrbKOFYzcixhGU1xtLiPlR9
	 DySd/bMEN0Ekm2HZ+HMZRaiWxpZNaS771CBHRqP6Z4BytKLDH7Ahe1SiuR72JHjzkOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k4/GWGOD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFAE606A68F;
	Mon, 21 Dec 2026 17:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4/GWGOD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF5931F000DA;
	Mon, 21 Dec 2026 17:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873276;
	bh=sO22s4bN5D3jEvpTtuzPd2kNXIjZxxWAc2F7I+CFJu4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k4/GWGOD5eI1PEs9C/BhbPkQuhXe2lP1UansWWGmBDjdzBNbDlxkyFA67fEnXx+bK
	 CMkrU6xcXuFcdCQHtbtyq0nDVjym2g6UxoO1p3offJpkWvx8w+hGvkT1Lh+RlifbaZ
	 gTHpHOLGKbXjAjfoYgpz3eJ4mI+IyXhJS0sqzLaftkev4zF6rt4hC5UN0noPsSlu7I
	 y7lavlf82f0hDBbhQOQTi5qERqXY3eZ16HuqEO7HX9dk47nIH34cadQn4BhrQt5h7V
	 80cw2qi73rltDh4OhnWk0YagWA/tEECYky/d0pUdlrAV5bgROHRt2gyqeigohlYRd8
	 4kZOVekDvsM/Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Cen Zhang <zzzccc427@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: opl3: Initialize the timer before publishing a sequencer port
Date: Mon, 21 Dec 2026 11:49:17 -0500
Message-ID: <20261221171316.1184659-42-sashal@kernel.org>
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

From: Cen Zhang <zzzccc427@gmail.com>

[ Upstream commit a71cef6f641152c7c7bbc17d86f33a3b45cd10a9 ]

snd_opl3_seq_probe() initializes the delayed-note timer and its lock
after snd_opl3_synth_create_port() has made the native port reachable.
A direct NOTEON does not require a subscription, and a fixed-duration
instrument makes it enter snd_opl3_start_timer().

On sequencer-driver rebind, the card-owned instrument bank remains
available. An event delivered as soon as the port appears can race the
late initialization:

  Sequencer driver probe             Direct NOTEON
  ----------------------             -------------
  snd_opl3_synth_create_port()
    snd_seq_event_port_attach()
      publish port
                                     snd_opl3_synth_event_input()
                                       snd_opl3_note_on()
                                         snd_opl3_start_timer()
                                           use tlist and sys_timer_lock
  timer_setup(tlist)
  spin_lock_init(sys_timer_lock)
  sys_timer_status = 0

Initialize the timer, its lock and its status before creating the client
and attaching either port. No event can then reach partially initialized
timer state or have its newly armed timer reinitialized by the probe.

Assisted-by: LLM
Signed-off-by: Cen Zhang <zzzccc427@gmail.com>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/pm-pmb-4552c4e605507d8d9b16-v9-70247b8436e10e26d324-1@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this commit to the local 7.3.6 tree.

## Phase 1: Commit message

- **1.1 Subject:** Subsystem `ALSA: opl3`. The verb is "Initialize ...
  before publishing", which describes an init-ordering fix. The stated
  intent is to set up the delayed-note timer before the sequencer port
  can receive events.
- **1.2 Tags:**
  - `Assisted-by: LLM`.
  - `Signed-off-by: Cen Zhang` (author) and `Signed-off-by: Takashi
    Iwai` (the ALSA maintainer).
  - `Link:` to the v4 1/3 posting.
  - There is no Fixes:, Reported-by:, Tested-by: or Cc: stable tag.
- **1.3 Body:** `snd_opl3_seq_probe()` runs `timer_setup(tlist)`,
  `spin_lock_init(sys_timer_lock)` and `sys_timer_status = 0` only after
  `snd_opl3_synth_create_port()` has made the port reachable.
  - A direct NOTEON needs no subscription. With a fixed-duration
    instrument it reaches `snd_opl3_start_timer()`.
  - On a sequencer-driver rebind the card-owned instrument bank is still
    loaded. An event that arrives during the probe window can therefore
    arm `tlist` and take `sys_timer_lock`, which the probe then re-
    initializes.
  - The commit names no crash or reporter. The bug was found by code
    analysis.
- **1.4 Hidden fix?** This is a plain race fix: an object is made
  visible before it is initialized.

## Phase 2: Diff

- **2.1 Scope:** One file, `sound/drivers/opl3/opl3_seq.c`, +5/−5, all
  in `snd_opl3_seq_probe()`. It is a surgical code move.
- **2.2 Flow:** The three init statements move from after port creation
  to before `snd_seq_create_kernel_client()`. Nothing else changes.
- **2.3 Mechanism:** This is a race between publishing the port and
  initializing the timer. On rebind, `tlist->function` is still set from
  the previous bind, so a NOTEON in the window really arms the timer
  (`mod_timer`). The probe then runs `timer_setup()` on a timer that is
  pending, or being enqueued under the base lock. That rewrites the
  hlist linkage while the timer is in the wheel, which corrupts the
  timer wheel. `spin_lock_init()` can also hit a lock that
  `start_timer()` is holding at that moment.
- **2.4 Quality:** The fix is obviously correct. The init statements
  depend only on `opl3`, which is valid at that point. On the error
  paths an initialized but unarmed timer is harmless. Regression risk is
  close to zero.

## Phase 3: Git history

- **3.1 Blame:** The ordering dates back to `^1da177e4c3f41`
  (2.6.12-rc2). `timer_setup` comes from Kees Cook's `bc47ba90b01afe`
  (2017). The bug is in every stable tree.
- **3.2 Fixes target:** None is given. The bug predates git history.
- **3.3 Related commits:** This is 1/3 of the series "ALSA: opl3: Fix
  sequencer timer and channel lifetimes".
  - In mainline it is `a71cef6f64115`.
  - The siblings are `02b1d5127f376` ("Clear voice channels before
    freeing their sets") and `9194d8dd4196f` ("Shut down the timer after
    draining sequencer ports", which adds `timer_shutdown_sync()` in
    `remove`).
  - This patch is a standalone code move and needs neither sibling. The
    siblings fix separate UAF windows and should be evaluated on their
    own.
- **3.4 Author:** An external contributor. The maintainer applied the
  patch.
- **3.5 Prerequisites:** None. The pre-image blob `b77d8e8f12fb9` is
  identical in v7.3.6 and in `a71cef6f64115~1`.

## Phase 4: Mailing list

- **4.1** `b4 dig -a` shows revisions v2, v3 and v4. v1 was a different
  single patch about stopping the timer before freeing chset. In its v1
  reply Takashi only asked the author to address the Sashiko findings.
- The v4 cover letter says "Keep the code in patches 1 and 3 unchanged",
  so the patch 1 code was the same from v2 to v4.
- On v4 Takashi replied "Applied all three patches now." The sashiko-bot
  comments on v2 and v3 were about patch 2 only.
- **4.2 Reviewers:** The thread was on linux-sound and the maintainer
  applied it. There is no separate Reviewed-by.
- **4.3** There is no bug report. The bug is analysis-found.
- **4.4** The series context is covered above, and this patch is self-
  contained.
- **4.5** I found no stable-specific discussion and no stable
  nomination.

## Phase 5: Code semantics

- **5.1 Functions:** `snd_opl3_seq_probe()`.
- **5.2 Caller:** The snd_seq bus probe (`opl3_seq_driver.probe`). It
  runs on bind and on rebind, meaning a sysfs unbind/bind or a reload of
  the snd-opl3-synth module.
- **5.3 Racing path:**
  - Event path: `snd_opl3_synth_event_input()` →
    `snd_midi_process_event()` → `snd_opl3_note_on()` →
    `snd_opl3_start_timer()` → `mod_timer(&opl3->tlist)` under
    `sys_timer_lock` when `fm->fix_dur` is set.
  - Timer callback: `snd_opl3_timer_func()` walks the voices.
- **5.4 Reachability:**
  - Events come from any `/dev/snd/seq` client through direct delivery.
    The port has `CAP_WRITE` and no subscription is needed.
  - Instruments survive a rebind because `patch_table` is cleared only
    in `snd_opl3_free()` (opl3_lib.c:303) or by an explicit hwdep reset.
  - The rebind itself needs root.
- **5.5 Similar patterns:** The two sibling commits fix related lifetime
  problems in the same driver.

## Phase 6: Local tree

- **6.1** The tree is v7.3.6 (`git describe` = v7.3.6). The buggy
  ordering is at `opl3_seq.c:235-238`.
- **6.2** `git apply --check` succeeds cleanly.
- **6.3** No other fix for this bug is in the tree.

## Phase 7: Subsystem

- ALSA OPL3 FM synth. It is used by 27 sound drivers, including the PCI
  drivers cmipci, ymfpci, als4000, es1938, fm801, azt3328, cs4281,
  riptide and sonicvibes, plus ISA. I rate it PERIPHERAL to IMPORTANT.
- The driver is mature with little recent churn, so the bug has been
  latent for a long time.

## Phase 8: Impact and risk

- **8.1 Affected users:** Systems with OPL3 hardware using the sequencer
  synth.
- **8.2 Trigger:**
  - Requires a privileged rebind, a loaded fixed-duration patch, and a
    NOTEON landing in a microsecond-scale window.
  - That is rare, but a sender that keeps posting to the expected client
    and port can hit it deterministically.
  - On a first bind the struct comes from `kzalloc`, so `function ==
    NULL` and `mod_timer` is a no-op. I checked the `!timer->function`
    check at `timer.c:1058`. The only first-bind effect is a possible
    lockdep warning about an uninitialized lock.
- **8.3 Failure mode:** Re-initializing a pending timer corrupts the
  timer wheel, which can crash later in timer softirq context. It can
  also corrupt the state of a held spinlock. Severity is HIGH if hit;
  probability is low.
- **8.4 Benefit vs risk:** The benefit is low to moderate. The risk is
  essentially zero (a 5-line move of init statements to before
  publication). The ratio favours backporting.

## Phase 9: Synthesis

**For backporting:**
- It is a real publish-before-init race with a severe consequence (timer
  wheel corruption).
- The code is 2.6.12-era, so the bug is present here.
- The change is a trivially correct 5-line move that the maintainer
  applied.
- It applies cleanly and has no dependencies.

**Against:**
- The trigger needs root to rebind, plus a narrow window.
- It was LLM-found with no reported incident, and nobody nominated it
  for stable.

**Unresolved:** No reproducer or crash log exists.

**Stable rules checklist:**

| Criterion | Result |
|---|---|
| Obviously correct | PASS |
| Real bug | PASS: a concrete race reachable via unbind/bind plus seq
events |
| Important | PASS (borderline): a timer-wheel corruption crash, but
rare |
| Small | PASS: 10 lines |
| No new features | PASS |
| Applies | PASS: clean |

**Exception category:** None applies.

**Decision:** The fix carries no meaningful regression risk and closes a
real corruption window that has existed since 2.6.12. On balance it
qualifies for stable.

## Verification

- [Phase 1] Read the full commit message of `a71cef6f64115` with `git
  show`. No Fixes:, Reported-by: or Cc: stable tag; maintainer SoB
  present.
- [Phase 2] Read `snd_opl3_seq_probe`, `snd_opl3_synth_event_input`,
  `snd_opl3_note_on` (`fix_dur` → `start_timer`), `snd_opl3_start_timer`
  and `snd_opl3_timer_func` in the local tree.
- [Phase 2] Checked `kernel/time/timer.c:1058`: `mod_timer` on a timer
  with `function == NULL` is a no-op. So the first bind is benign and
  the rebind is the dangerous case.
- [Phase 3] `git blame`: the ordering dates from `^1da177e4c3f41`;
  `timer_setup` from `bc47ba90b01afe`.
- [Phase 3] `git log origin/master -- sound/drivers/opl3/`: the siblings
  are `02b1d5127f376` and `9194d8dd4196f`. Read the `9194d8dd4196f`
  diff: it adds `timer_shutdown_sync` in `remove` and is independent of
  this patch.
- [Phase 4] `b4 dig -a`: v2, v3 and v4 exist. `b4 dig -m`: Takashi
  "Applied all three patches now". The v1 thread (via lei) has only the
  request to address Sashiko findings. The cover letter states the patch
  1 code was unchanged in v4. The sashiko-bot replies concern patch 2
  only.
- [Phase 5] `patch_table` is cleared only in
  `snd_opl3_free`/`snd_opl3_clear_patches` (opl3_lib.c:303,
  opl3_synth.c:157), so patches persist across a seq-driver rebind.
- [Phase 5] `git grep snd_opl3_hwdep_new`: 27 drivers use it.
- [Phase 6] `git describe HEAD` = v7.3.6. The pre-image blob
  `b77d8e8f12fb9` matches HEAD, and `git apply --check` passes.
- UNVERIFIED: Whether an unprivileged user can trigger the first-time
  seq driver probe after loading patches through hwdep (module autoload
  path). This does not affect the verdict.
- UNVERIFIED: Whether the timer-wheel corruption was ever observed in
  practice. No report exists.

**YES**

 sound/drivers/opl3/opl3_seq.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/sound/drivers/opl3/opl3_seq.c b/sound/drivers/opl3/opl3_seq.c
index d981c9067c217..99d53dd1a36ea 100644
--- a/sound/drivers/opl3/opl3_seq.c
+++ b/sound/drivers/opl3/opl3_seq.c
@@ -214,6 +214,11 @@ static int snd_opl3_seq_probe(struct snd_seq_device *dev)
 
 	spin_lock_init(&opl3->voice_lock);
 
+	/* Initialize the timer before an attached port can receive events. */
+	timer_setup(&opl3->tlist, snd_opl3_timer_func, 0);
+	spin_lock_init(&opl3->sys_timer_lock);
+	opl3->sys_timer_status = 0;
+
 	opl3->seq_client = -1;
 
 	/* allocate new client */
@@ -232,11 +237,6 @@ static int snd_opl3_seq_probe(struct snd_seq_device *dev)
 		return err;
 	}
 
-	/* setup system timer */
-	timer_setup(&opl3->tlist, snd_opl3_timer_func, 0);
-	spin_lock_init(&opl3->sys_timer_lock);
-	opl3->sys_timer_status = 0;
-
 #if IS_ENABLED(CONFIG_SND_SEQUENCER_OSS)
 	snd_opl3_init_seq_oss(opl3, name);
 #endif
-- 
2.53.0

