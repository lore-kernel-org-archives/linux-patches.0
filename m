Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873337;
	b=xDTHseOnSChI7Ob+wrahPqoIVkGru5o6zL0UF+fb5GvSP8WfrJiq5YbgC846pckoKMv9
	 hX3+nqGF6RdnrBCwiPY3NG5sQ/TpgDyMNGjQoKx9syY4EKRi3gsG+ItirSEOlq7t1tM4j
	 DpMgQii1BuWcjUK8k7+dlwbeu+EbMB6ZIQua+VvidCF1PEccQOY3nEYxzx+C5c8vsACqw
	 WF/DJrGplc4OKv/T+AqFP02Do1TnQJFbLo1et8oBVUdzWCNZhZ7a07DgbyiGHVphRnFx5
	 rumKEO1ECY0Vqyr2IXZOxeegbJlIXw4tvrIJ4BzoovhjAcb04NvNuwTzRa5dNxlTWMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873337;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=SgG1glrI0F0j8DDmtg2+rmMvoxg+xoKQjwnQGo3A32E=;
	b=vo+Zo80WYa1PRkLmpyqKa4XXizqzm6EnTtHuyXy8505fV2fXt2hGe9Z19IhxcXUQh+W8
	 jcATH9bw4kKjSgUhkImYucfQ8LQ1juG6MMoITwnR25BNfuWdcITLMfcJ80G3O1GvRejSr
	 DaBE1ZVGg5+bdfilNt/QPygqtacILh8yfWrYrv+3Tpv3dt628y1j9uuIQWfqOL7IA2B8L
	 9m+J+r6DJb+599K9lELq803czHVrfqKSUIp9DN4PqqqJobPP0QLpGWzD9x7071dbl+ukc
	 f6RCAKgQCtQ+eeq4UUiCmtaqu0xxx17KVdjK5DhbGCXNih4QobE9DHKsxNvI/Qbsf1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wh0TZhab;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BADE606A697;
	Mon, 21 Dec 2026 17:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wh0TZhab
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F54D1F000DA;
	Mon, 21 Dec 2026 17:15:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873337;
	bh=SgG1glrI0F0j8DDmtg2+rmMvoxg+xoKQjwnQGo3A32E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wh0TZhab6HnsAFlCv7/sOJKX6pYEYu/N4D50P/Bfiaiiy6+ZEb4Z9T+VBfWYVvxzk
	 8Tqnye91VngcjFuYHXNw2QErOhUghfvX+i2b1e7/UQsz1hWi3+L3vM2NFYn9rTGEe5
	 ftY7wJXeGy99ZCYgA0mvQwniD9g10//b2RZhn4FSEpomfyNoAHVrMPDef8GRHHhLr5
	 Cor2NLUvKDxLtGfm6HjBJpKnFsbrxR7NZzu60omPnshrtrQNXPYXg/rfvAGejRX3ey
	 RcO9WFY+s+l5zM0GGTX9wnF/81PirOiAip57nvb/cdkrcoOw6NhBMyXSBqYWuRrbl2
	 xuHlB42u2SyHg==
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
Subject: [PATCH AUTOSEL 7.3] ALSA: opl3: Shut down the timer after draining sequencer ports
Date: Mon, 21 Dec 2026 11:49:51 -0500
Message-ID: <20261221171316.1184659-76-sashal@kernel.org>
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

[ Upstream commit 9194d8dd4196fa3fb457de2909df468d501c01c2 ]

The delayed-note timer is independent of the sequencer ports' use-locks
and runs code in snd-opl3-synth. Deleting the client drains the event
callbacks but does not cancel this timer. A direct fixed-duration NOTEON
without a subscription can arm it without any unuse callback to stop it.

A shutdown in only the native port's private_free callback is too early
to finish shared voice cleanup when the OSS port is enabled:

  Sequencer client deletion          In-flight OSS NOTEON
  -------------------------          -------------------
  drain native port
    clear native voice aliases
                                     snd_opl3_oss_event_input()
                                       refill shared voice array
  drain OSS port
    clear voice aliases again
    free OSS channel set
  client deletion returns

The per-port voice cleanup prevents the timer from dereferencing a freed
channel during that sequence, but a queued or running timer can still
outlive client deletion and the sequencer driver itself.

Shut the timer down synchronously after snd_seq_delete_kernel_client()
has drained both ports. No event can then start it again, and shutdown
waits for a callback already running and prevents callback self-rearming.
Do this outside voice_lock and sys_timer_lock, which the callback takes.
The probe initializes timer state before publishing ports on rebind.

Assisted-by: LLM
Signed-off-by: Cen Zhang <zzzccc427@gmail.com>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/pm-pmb-4552c4e605507d8d9b16-v9-70247b8436e10e26d324-3@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: ALSA: opl3: Shut down the timer after draining sequencer
ports (upstream 9194d8dd4196f, v7.4-rc1)

The local tree is **v7.3.6** (`git describe HEAD`, Makefile 7/3/6). The
commit is not in it (`merge-base --is-ancestor` fails).

### Phase 1: Commit message
- **1.1** Subsystem `ALSA: opl3`. Verb is "Shut down", which is a
  teardown fix in practice. The claim is that the delayed-note timer
  must stop before the sequencer driver goes away.
- **1.2** Tags: `Assisted-by: LLM`, SoB from Cen Zhang (author), SoB
  from Takashi Iwai (ALSA maintainer), and a Link to the v4 3/3 msgid.
  There is no Fixes:, Reported-by:, Tested-by: or Cc: stable.
- **1.3** The message says the timer (`opl3->tlist`) is independent of
  the port use-locks. A direct, unsubscribed NOTEON on a fixed-duration
  instrument can arm it, and then no `unuse` callback runs to stop it.
  `snd_seq_delete_kernel_client()` drains the event callbacks but does
  not cancel the timer, so a queued or running timer can outlive client
  deletion and the `snd-opl3-synth` module.
- **1.4** This is a real lifetime fix: a timer can run after its owner
  or its code is gone.

### Phase 2: Diff
- **2.1** One file, +2 lines, in `snd_opl3_seq_remove()`. It is a single
  surgical change.
- **2.2** Before the patch, remove deleted the client and returned with
  `tlist` possibly still pending. After it,
  `timer_shutdown_sync(&opl3->tlist)` runs once both ports are drained.
  That call waits for a running callback and makes any later
  `mod_timer()` (including the callback re-arming itself) a no-op.
- **2.3** The bug class is UAF / lifetime. `snd_opl3_timer_func()`
  (opl3_midi.c:233) takes `opl3->voice_lock`, walks `opl3->voices[]` and
  calls `snd_opl3_note_off_unsafe(…, vp->chan)`, which dereferences
  `chan`. It re-arms every jiffy until the note's deadline
  (`fix_dur*HZ/100`, opl3_midi.c:538-542). `snd_opl3_free()`
  (opl3_lib.c:297) does `kfree(opl3)` and never touches the timer. The
  only other place that deletes it is `snd_opl3_synth_cleanup()`, which
  runs from `unuse`, and that needs a subscription.
- **2.4** The fix is obviously correct. It is called in process context
  with no locks held, so there is no deadlock with
  `voice_lock`/`sys_timer_lock`. On this tree `remove` only runs after a
  successful probe, and probe always calls `timer_setup()` before
  returning 0, so the timer is always initialized when it is shut down.
  A rebind re-runs `timer_setup()`, so the shutdown is not permanent.
  Regression risk is very low.

### Phase 3: Git history
- **3.1** Blame on `snd_opl3_seq_remove()` shows it is essentially
  `^1da177e4c3f41` (2.6.12) plus later cosmetic changes. The missing
  timer cancel has been there since the start of git history. `git log
  -S del_timer` finds only the treewide rename and the initial import.
- **3.2** There is no Fixes: tag. The bug predates git.
- **3.3** This is patch 3/3 of "Fix sequencer timer and channel
  lifetimes":
  - 1/3 `a71cef6f64115`: init the timer before publishing the port.
  - 2/3 `02b1d5127f376`: clear voice `chan` pointers before freeing
    channel sets.
  - 3/3 is this commit.

  Neither 1/3 nor 2/3 is in 7.3.6.
- **3.4** The author is an external contributor with a run of ALSA
  lifetime fixes (aloop, pcm, ump, jack), all merged by Takashi.
- **3.5** Dependencies:
  - The hunk context is only `snd_opl3_seq_remove()`, and `git apply
    --check` succeeds here (offset -1).
  - `timer_shutdown_sync()` exists in include/linux/timer.h:168.
  - It is functionally independent of 1/3 and 2/3. Without 2/3, the
    timer could still read a freed `chset` in the short window between
    port free and this shutdown, but this patch still closes the "timer
    outlives the opl3 object / module / re-init" part.
  - Without 1/3, rebind is no worse; it is actually better, because the
    old timer is no longer pending when `timer_setup()` re-initializes
    it.

### Phase 4: Mailing list
- **4.1** `b4 dig`: the history is v1 ("Stop delayed note-offs before
  freeing the channel set", 2026-10-19), then v2, v3, v4 (2026-10-25).
  The applied version is the latest. The v4 changelog says "Keep the
  code in patches 1 and 3 unchanged."
- **4.2** Takashi asked the author to address Sashiko findings on v1.
  The series grew to three patches, and Takashi replied "Applied all
  three patches now." Recipients were perex, tiwai, linux-sound and
  LKML.
- **4.3** The v1 message gives the concrete trigger: load a bank-127
  instrument with nonzero `fix_dur` via the hwdep write, send a direct
  NOTEON, then unbind the sequencer device through sysfs. There is no
  syzbot report or reporter.
- **4.4** Patches 1/3 and 2/3 are independent fixes that should be
  evaluated separately.
- **4.5** A lore search (`s:opl3`, since 2026-10-01) found no stable-
  list discussion and no objections.

### Phase 5: Code semantics
- **5.1** The only modified function is `snd_opl3_seq_remove()`.
- **5.2** Its caller is `snd_seq_bus_remove()`
  (sound/core/seq_device.c:63). That runs when the seq device is deleted
  (card free or disconnect), when snd-opl3-synth is unloaded, or on a
  sysfs unbind.
- **5.3** The callee is `timer_shutdown_sync()`.
- **5.4** Userspace arms the timer through /dev/snd/seq (direct NOTEON)
  after loading a fixed-duration patch through the hwdep. Teardown needs
  root (rmmod or unbind) or removal of the card. An unsubscribed NOTEON
  takes no module reference, so `rmmod snd-opl3-synth` succeeds with the
  timer still pending, and the callback then runs from freed module
  text.
- **5.5** The same author fixed similar timer-outlives-owner bugs in
  aloop (`762ef425cf0ac`, `a7d4d780f34b9`), so this is a recurring
  pattern in ALSA.

### Phase 6: Local tree
- **6.1** The buggy code is present: `snd_opl3_seq_remove()` at
  opl3_seq.c:246-261 has no timer cancel.
- **6.2** It applies cleanly (verified with `git apply --check`).
- **6.3** No related fix is in this tree.

### Phase 7: Subsystem
- **7.1** ALSA OPL3 FM synth. It is used by 29 card drivers in this tree
  (ymfpci, cmipci, es1938, fm801, als4000, opl3sa2, sb, etc.).
  Criticality is PERIPHERAL.
- **7.2** The subsystem is mature and low-churn, so this is a long-
  standing bug.

### Phase 8: Impact and risk
- **8.1** Only users of OPL3-equipped (mostly legacy) cards with snd-
  opl3-synth loaded are affected.
- **8.2** Arming the timer needs seq/hwdep access, which is usually the
  audio group. Teardown needs root or removal of the device. It is a
  timing window of `fix_dur` duration.
- **8.3** The failure mode is a timer callback running on a kfree'd
  `opl3`, on freed module text, or a pending timer re-initialized by
  `timer_setup()` on rebind (timer list corruption). These are UAF, oops
  or corruption: HIGH severity, low likelihood.
- **8.4** Benefit is moderate (it closes a teardown UAF). Risk is very
  low: two lines, a standard API, a non-hot path.

### Phase 9: Synthesis
- **For:** It is a real UAF and lifetime bug with a concrete reproducer,
  present since 2.6.12. The fix is a one-call change, merged by the
  subsystem maintainer after four review rounds. It applies cleanly and
  has no hard dependency.
- **Against:** Triggering it needs privileged teardown and rare
  hardware, there is no crash report, and it is only part of the full
  fix (2/3 closes the remaining `chset` window).
- **Stable rules:**

  | Rule | Result |
  |---|---|
  | Obviously correct | PASS |
  | Real bug | PASS |
  | Important (UAF) | PASS |
  | Small (+2 lines) | PASS |
  | No new features | PASS |
  | Applies cleanly | PASS |

- **Exception category:** none.

### Verification
- [Phase 1] Read the full commit message from `git show 9194d8dd4196f`;
  the tags are as listed, with no Reported-by or Tested-by.
- [Phase 2] Read `snd_opl3_timer_func()`, `snd_opl3_note_off_unsafe()`
  (dereferences `chan`), `snd_opl3_free()` (`kfree(opl3)`, no timer
  cancel) and `snd_opl3_synth_cleanup()` (the only `timer_delete`,
  reached only through unuse).
- [Phase 3] Blame shows the remove() body comes from 1da177e4c3f41
  (2.6.12). Found the series 1/3 and 2/3 on origin/master; neither is an
  ancestor of HEAD.
- [Phase 3] `git describe --contains`: v7.4-rc1~7^2~11.
- [Phase 4] Used `b4 dig -a`, `-m` and a lei query. Takashi applied the
  series after asking about Sashiko findings on v1. There was no NAK and
  no stable discussion.
- [Phase 5] `snd_seq_bus_remove()` calls `sdrv->remove`.
  `timer_shutdown_sync` is declared in include/linux/timer.h.
- [Phase 6] `git apply --check` succeeds on v7.3.6 with a -1 line
  offset.
- UNVERIFIED: I did not reproduce the crash at runtime. Severity is
  based on code reading and the author's described reproducer.

This is a two-line, obviously correct fix that keeps a long-standing
OPL3 delayed-note timer from outliving its object and module on
teardown. It applies cleanly to 7.3.6 and stands on its own. Patches 1/3
and 2/3 of the series are worth taking alongside it.

**YES**

 sound/drivers/opl3/opl3_seq.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/drivers/opl3/opl3_seq.c b/sound/drivers/opl3/opl3_seq.c
index b77d8e8f12fb9..d981c9067c217 100644
--- a/sound/drivers/opl3/opl3_seq.c
+++ b/sound/drivers/opl3/opl3_seq.c
@@ -258,6 +258,8 @@ static void snd_opl3_seq_remove(struct snd_seq_device *dev)
 		snd_seq_delete_kernel_client(opl3->seq_client);
 		opl3->seq_client = -1;
 	}
+	/* Stop the shared timer after all event callbacks have been drained. */
+	timer_shutdown_sync(&opl3->tlist);
 }
 
 static struct snd_seq_driver opl3_seq_driver = {
-- 
2.53.0

