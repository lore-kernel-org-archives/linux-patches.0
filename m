Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873500;
	b=33fZfV+2lN9l5sGzGrcluiGgvBqWqVrvMhZfKIozhcJVD5nwdWtL0P6YPUEpyw8KXn1n
	 Q1JoQQ6CbdrAE8iz3InwCk5FQA4rHiOK+06DyBdnrzcobqL/YYcC/Btu8crk66f5C5VZS
	 jQnk8C/Ikk8ZpAre76KAf+H+OnEAyT/PaNNDVvvTbaE6tZaw3ZtwYYa0jGy1LJN25hr5F
	 9aMHH6/vO8uFbVzZwTWw3IwHSkYCTV02PParnFJiMLt2MG1ww02Am6cCYNlkxwOEBMq/o
	 kuMpkLAPrtAnUGu/Zv95l8jwPeBBU1rG0mdFe6kzYDJn6j60hzoivkFcwn6cx248Ikg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873500;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=bsI+kKm0WOKoiHNir4QZKaM5q9KOxyfdOXmCxD8cru4=;
	b=CUDIKNwB/a/C3oU7xQZ6iibFQuOxEV1XYbGa+Vsq4LoSBONgylPnpdg/28VyMerTeP2m
	 1ostnPhoYrxbbK2bZyKZbRmKWBGHnpHRQ9T4eRq/XMwBO0yHXmysyrxsqvWTYFQDqfXDD
	 QXf/X8paWCT3M5BmmdNQdLKccMYFmaxCuHbW30Iw6mvna4k3Qxy+PRHr36NiCYGkTGEsa
	 FDZZvXJuQZ5hy6/yo3ooTIqMimly8zSHAZ+34HyJOf+Nz2U7/gVor3T7ZHm8L/Fhz7bBe
	 f5KrH1P+iDH5v+QC3OZhammyoIKvyd3q7YtTCCDfu0Wrs2NoJ7mP//l4rcs+A9M05Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UET2W4em;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA7F6073B6F;
	Mon, 21 Dec 2026 17:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UET2W4em
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42C0C1F000DC;
	Mon, 21 Dec 2026 17:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873500;
	bh=bsI+kKm0WOKoiHNir4QZKaM5q9KOxyfdOXmCxD8cru4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UET2W4emtS1mTij4FRYsGZL3tt4Dq8766mhf1yc/ocpnUgRs3WUUtf4she/K5XXYe
	 9glYPhd7yGE7lpVab61HPNmYK8tDXl+WT+SWcxSIHoAGQHXH7KevwPL+EGf55+p/qE
	 1gYj6XElhE95p5TI6wIuJAIPUfhN8CJHIOL7vgBNJeO9eTFW3rQhUOjjbx1wY61M5O
	 W0LY1hade7DysIfcSEvxILv0lWx7nnk7ubCtz8SMKpBB16ZZjOpjrTKm6338SDOvFm
	 cL6k3sRFtWxNoY1ALEmPyyoQTxIXVW+8Kf0XiUoq2pazBXnYRO39K8n2i6EXQZbFFU
	 bDjgn0T9qL2Tg==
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
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: emux: Guard the OSS argument during port initialization
Date: Mon, 21 Dec 2026 11:51:18 -0500
Message-ID: <20261221171316.1184659-163-sashal@kernel.org>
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

[ Upstream commit d6e4158d92936987d963040c8ae2657a328459b8 ]

The OSS argument must be non-NULL before reset_port_mode() writes its
event_passing field. snd_emux_open_seq_oss() assigns p->oss_arg only
after snd_emux_create_port() attaches the writable sequencer port, so
this field is still NULL when the callback first becomes reachable.

With sequencer OSS and an EMUX provider enabled, another sequencer
client can learn the new address from a PORT_START announcement and
send a direct SNDRV_SEQ_EVENT_OSS channel-mode command, with marker
0xfe and command byte 0x8a. The following ordering is possible:

  OSS opener                        Sequencer writer
  snd_emux_create_port()
    snd_seq_event_port_attach()
      publish port, announce
                                    receive PORT_START
                                    snd_seq_write()
                                      snd_emux_event_oss_input()
                                        reset_port_mode()
                                          write via NULL oss_arg
  p->oss_arg = arg

The callback's write precedes the opener's assignment. The core's port
reference keeps the private data allocated but does not wait for its
initialization. The write therefore dereferences NULL and can panic the
kernel, as shown by the report below.

Take a single READ_ONCE() snapshot of oss_arg and update event_passing
only when that snapshot is non-NULL. Pair it with WRITE_ONCE() in the
open path, so the check and write use the same pointer despite
concurrent initialization. The open path still sets the initial mode
after assigning the argument, and subsequent channel-mode events retain
their existing handling.

KASAN report as below:

    Oops: general protection fault, probably for non-canonical address 0xdffffc0000000003: 0000 [#1] SMP KASAN NOPTI
    KASAN: null-ptr-deref in range [0x0000000000000018-0x000000000000001f]
    CPU: 2 UID: 0 PID: 495 Comm: fixture Tainted: G           O        7.2.0-rc6-pmb-bt-functional-v1+ #1 PREEMPT(lazy)
    Tainted: [O]=OOT_MODULE
    Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
    RIP: 0010:snd_emux_event_oss_input+0xa76/0xdd0
    Code: fc ff df 48 c1 ea 03 80 3c 02 00 0f 85 e1 02 00 00 48 b8 00 00 00 00 00 fc ff df 48 8b 5d 78 48 8d 7b 18 48 89 fa 48 c1 ea 03 <0f> b6 04 02 84 c0 74 08 3c 03 0f 8e 40 03 00 00 c7 43 18 00 00 00
    RSP: 0018:ffff88810a937888 EFLAGS: 00010216
    RAX: dffffc0000000000 RBX: 0000000000000000 RCX: ffffffff84f391b2
    RDX: 0000000000000003 RSI: 0000000000000000 RDI: 0000000000000018
    RBP: ffff8881179fc000 R08: 0000000000000001 R09: 0000000000000001
    R10: ffffffff89444257 R11: ffff888107dd3a00 R12: 1ffff11021526f17
    R13: 0000000000000000 R14: 0000000000000001 R15: ffff888112cda000
    FS:  00007fdd13c9f780(0000) GS:ffff8881fd826000(0000) knlGS:0000000000000000
    CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
    CR2: 00007fdd13e2f943 CR3: 00000001057ba005 CR4: 0000000000770ef0
    PKRU: 55555554
    Call Trace:
     <TASK>
     ? __pfx_snd_emux_event_oss_input+0x10/0x10
     ? snd_seq_port_use_ptr+0x40/0x170
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? find_held_lock+0x2b/0x80
     ? snd_seq_port_use_ptr+0x10c/0x170
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? lock_release+0xc8/0x280
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? __pfx_snd_emux_event_oss_input+0x10/0x10
     __snd_seq_deliver_single_event+0x105/0x1a0
     ? snd_seq_port_use_ptr+0x111/0x170
     snd_seq_deliver_single_event+0x2fc/0x770
     ? __pfx_snd_seq_deliver_single_event+0x10/0x10
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? add_lock_to_list+0x9d/0x1e0
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? check_prev_add+0x34c/0xe80
     snd_seq_deliver_event+0x45a/0x760
     ? __pfx_snd_seq_deliver_event+0x10/0x10
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? lock_acquire+0x17b/0x2f0
     snd_seq_client_enqueue_event.constprop.0+0x278/0x430
     ? __pfx_snd_seq_client_enqueue_event.constprop.0+0x10/0x10
     ? __might_fault+0xdd/0x190
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? __might_fault+0x14e/0x190
     ? _raw_spin_unlock_irq+0x28/0x50
     snd_seq_write+0x30a/0x5e0
     ? __pfx_snd_seq_write+0x10/0x10
     ? selinux_file_permission+0x122/0x570
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? security_file_permission+0x26/0x80
     vfs_write+0x25a/0x1010
     ? __pfx_snd_seq_write+0x10/0x10
     ? __pfx_vfs_write+0x10/0x10
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? trace_hardirqs_on+0x18/0x160
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? __call_rcu_common.constprop.0+0x5c1/0xbd0
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? __fput+0x5ba/0xa60
     ksys_write+0x1b7/0x200
     ? __pfx_ksys_write+0x10/0x10
     do_syscall_64+0x115/0x6a0
     entry_SYSCALL_64_after_hwframe+0x77/0x7f
    RIP: 0033:0x7fdd13d31687
    Code: 48 89 fa 4c 89 df e8 58 b3 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
    RSP: 002b:00007fff073e9f20 EFLAGS: 00000202 ORIG_RAX: 0000000000000001
    RAX: ffffffffffffffda RBX: 00007fdd13c9f780 RCX: 00007fdd13d31687
    RDX: 000000000000001c RSI: 00007fff073e9fc0 RDI: 0000000000000003
    RBP: 0000000000000003 R08: 0000000000000000 R09: 0000000000000000
    R10: 0000000000000000 R11: 0000000000000202 R12: 0000561260c48082
    R13: 0000561260c48011 R14: 0000561260c4809d R15: 0000000000000002
     </TASK>
    Modules linked in: snd_emux_validation(O)
    ---[ end trace 0000000000000000 ]---
    RIP: 0010:snd_emux_event_oss_input+0xa76/0xdd0
    Code: fc ff df 48 c1 ea 03 80 3c 02 00 0f 85 e1 02 00 00 48 b8 00 00 00 00 00 fc ff df 48 8b 5d 78 48 8d 7b 18 48 89 fa 48 c1 ea 03 <0f> b6 04 02 84 c0 74 08 3c 03 0f 8e 40 03 00 00 c7 43 18 00 00 00
    RSP: 0018:ffff88810a937888 EFLAGS: 00010216
    RAX: dffffc0000000000 RBX: 0000000000000000 RCX: ffffffff84f391b2
    RDX: 0000000000000003 RSI: 0000000000000000 RDI: 0000000000000018
    RBP: ffff8881179fc000 R08: 0000000000000001 R09: 0000000000000001
    R10: ffffffff89444257 R11: ffff888107dd3a00 R12: 1ffff11021526f17
    R13: 0000000000000000 R14: 0000000000000001 R15: ffff888112cda000
    FS:  00007fdd13c9f780(0000) GS:ffff8881fd826000(0000) knlGS:0000000000000000
    CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
    CR2: 00007fdd13e2f943 CR3: 00000001057ba005 CR4: 0000000000770ef0
    PKRU: 55555554
    Kernel panic - not syncing: Fatal exception
    Kernel Offset: disabled
    Rebooting in 1 seconds..

Assisted-by: LLM
Signed-off-by: Cen Zhang <zzzccc427@gmail.com>
Link: https://patch.msgid.link/pm-pmb-f8d6ccb28f196910444f-v2-c253bf022b6e954a7bdc@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Recommendation: **YES** for 7.3.6. This is upstream commit d6e4158d9293
("ALSA: emux: Guard the OSS argument during port initialization"). It is
in mainline from v7.4-rc1, and `git apply --check` shows it applies
cleanly to this tree.

## Phase 1: Commit message

- **1.1 Subject.** Record: subsystem "ALSA: emux"; verb "Guard", which
  is a hidden-fix verb; claimed intent is to stop a NULL `oss_arg`
  dereference while the port is being set up.
- **1.2 Tags.** Record: no Fixes:, no Reported-by:, no Cc: stable. The
  tags are `Assisted-by: LLM`, the author's SoB (Cen Zhang), a Link: to
  `pm-pmb-f8d6ccb28f196910444f-v2-c253bf022b6e954a7bdc@gmail.com`, and
  the maintainer's SoB (Takashi Iwai). No Tested-by: or Reviewed-by:.
- **1.3 Body.** Record:
  - `snd_emux_open_seq_oss()` attaches a writable sequencer port before
    it sets `p->oss_arg`.
  - Another sequencer client can send an `SNDRV_SEQ_EVENT_OSS` channel-
    mode command to that port during the gap. That command calls
    `reset_port_mode()`, which writes `port->oss_arg->event_passing`
    through a NULL pointer.
  - A full KASAN null-ptr-deref oops with "Kernel panic - not syncing"
    is included. It was hit through `snd_seq_write()` → `vfs_write()`,
    so it starts from a write syscall.
  - The reproducer used an out-of-tree fake EMUX provider module
    (`snd_emux_validation(O)`) on 7.2-rc6.
- **1.4 Hidden fix?** Record: not hidden. It is an explicit crash fix
  for a race-driven NULL dereference.

## Phase 2: Diff analysis

- **2.1 Inventory.** Record: one file, `sound/synth/emux/emux_oss.c`,
  about +10/−3 lines. Functions touched: `snd_emux_open_seq_oss()` and
  `reset_port_mode()`. A single-file surgical fix.
- **2.2 Flow.** Record:
  - Open path: `p->oss_arg = arg` becomes `WRITE_ONCE(p->oss_arg, arg)`.
  - `reset_port_mode()`: before, both branches dereferenced
    `port->oss_arg` with no check. After, it reads one `READ_ONCE()`
    snapshot and writes `event_passing` only if that snapshot is non-
    NULL.
  - Everything else is unchanged: port_mode, drum_flags and volume_atten
    are still set as before.
- **2.3 Mechanism.** Record: a NULL pointer dereference caused by a
  publish-before-init race. The port becomes reachable through
  `snd_seq_event_port_attach()` before `oss_arg` is assigned.
- **2.4 Quality.** Record:
  - The fix is obviously correct and minimal.
  - If an early event slips through, its `event_passing` update is
    skipped. The open path then calls `reset_port_mode(p,
    arg->seq_mode)` after assigning `oss_arg`, which sets the correct
    final state anyway.
  - No locking is added and no API changes. Regression risk is close to
    zero.

## Phase 3: Git history

- **3.1 Blame.** Record: lines 124–154 come from `^1da177e4c3f41`
  (2.6.12-rc2, 2005), except the `reset_port_mode` signature, which is
  03da312ac080b4 (2005). The bug has existed since the start of git
  history.
- **3.2 Fixes: tag.** Record: none present. The buggy code is original,
  so every stable tree has it.
- **3.3 File history.** Record: recent changes to this file are cosmetic
  (strscpy, print API, constify). There are no prerequisites and no
  series. The fix is standalone.
- **3.4 Author.** Record: Cen Zhang is a regular contributor of ALSA
  race fixes, for example "ALSA: seq: oss: Serialize readq reset state
  with q->lock" and "ALSA: seq: avoid stale FIFO cells during resize".
  Not the maintainer. The maintainer applied the patch.
- **3.5 Dependencies.** Record: none. `READ_ONCE`/`WRITE_ONCE` exist in
  this tree, and the patch applies cleanly.

## Phase 4: Mailing list

- **4.1 Thread.** Record:
  - `b4 dig` finds a single revision, posted 2026-10-14 to linux-sound
    and LKML.
  - The only reply is Takashi Iwai: "Applied to for-next branch.
    Thanks."
  - No NAKs, no concerns raised.
- **4.2 Reviewers.** Record: sent to perex, tiwai, linux-sound and LKML.
  The subsystem maintainer applied it.
- **4.3 Bug report.** Record: no external report. The KASAN trace in the
  commit message is the author's own reproduction.
- **4.4 Related patches.** Record: standalone; not part of a series.
- **4.5 Stable discussion.** Record: a lei search found no stable thread
  with this subject and no objection to backporting.

## Phase 5: Code semantics

- **5.1 Functions.** Record: `snd_emux_open_seq_oss()` and
  `reset_port_mode()`.
- **5.2 Callers.** Record: `reset_port_mode()` is called from the open
  path (line 129) and from `emuspec_control()` (line 384).
  `emuspec_control()` is called from `snd_emux_event_oss_input()`, which
  is the event_input callback of the OSS port.
- **5.3 Callees.** Record: nothing beyond simple field writes on the
  port and on `oss_arg`.
- **5.4 Reachability.** Record:
  - The OSS port is created with `SNDRV_SEQ_PORT_CAP_WRITE`
    (`emux_seq.c:152`). `check_port_perm()` only checks capability bits,
    so a direct write to the port works without a subscription.
  - `SNDRV_SEQ_EVENT_OSS` is 51, and `snd_seq_ev_is_reserved()` only
    rejects types ≥150, so userspace may send it.
  - Path: `write(/dev/snd/seq)` → `snd_seq_write` → deliver →
    `snd_emux_event_oss_input` → `emuspec_control` → `reset_port_mode`.
  - Any user with sequencer access can trigger it, which normally means
    the audio group or console user, not root. That user opens
    `/dev/sequencer` in one thread and writes in another.
- **5.5 Similar patterns.** Record: `oss_arg` is used only in
  `reset_port_mode()`, so this patch covers every NULL-able access.

## Phase 6: This tree (7.3.6)

- **6.1 Buggy code present?** Record: yes. `git describe` gives v7.3.6,
  and lines 127 and 142–154 are identical to the pre-image of the patch.
- **6.2 Backport difficulty.** Record: clean apply.
- **6.3 Related fixes already here?** Record: none.

## Phase 7: Subsystem

- **7.1 Subsystem.** Record: ALSA synth, EMUX (emu10k1 SB Live/Audigy,
  SB AWE). PERIPHERAL. Requires `CONFIG_SND_SEQUENCER_OSS` plus an EMUX
  driver.
- **7.2 Activity.** Record: mature, low churn.

## Phase 8: Impact and risk

- **8.1 Affected users.** Record: driver- and config-specific, meaning
  emu10k1 or sbawe hardware with OSS sequencer emulation enabled.
- **8.2 Trigger.** Record: a timing race, but a local unprivileged user
  with audio access controls both sides and can loop until it hits. The
  port number is also predictable, and the PORT_START announcement gives
  it away.
- **8.3 Severity.** Record: NULL dereference, then an oops or panic.
  CRITICAL for a box that has this hardware.
- **8.4 Risk vs benefit.** Record: benefit is medium-high (a user-
  triggerable crash, even if the hardware is niche). Risk is very low (a
  10-line NULL guard). The ratio is favorable.

## Phase 9: Synthesis

**9.1 Evidence.**
- For: a real NULL-deref crash reachable from a write syscall by an
  unprivileged local user; a KASAN oops in the changelog; the bug exists
  in every tree; a tiny, obviously correct fix; applied by the
  maintainer; clean apply here.
- Against: niche hardware and config; no external user report; the
  reproducer used a fake provider module.
- Unresolved: not reproduced on real hardware.

**9.2 Stable rules.**
1. Obviously correct and tested: PASS (author's KASAN reproducer;
   correct by inspection)
2. Real bug: PASS
3. Important: PASS (kernel oops or panic)
4. Small: PASS (about 13 lines, one file)
5. No new features: PASS
6. Applies: PASS (`git apply --check` succeeds on v7.3.6)

**9.3 Exception category.** Record: not needed; this is a plain crash
fix.

**9.4 Decision.** Record: YES.

## Summary

- **What it fixes:** a NULL pointer dereference in EMUX OSS port setup.
  Another sequencer client can reach the port before `oss_arg` is set
  and crash the kernel. The code has been like this since 2005, so 7.3.6
  has the bug.
- **Stable rules:** obviously correct, fixes a real crash, about 13
  lines in one file, no new features, applies cleanly. All six criteria
  pass.
- **Risk vs benefit:** the hardware is niche, but any local user with
  sequencer access can trigger it, and the fix is a simple NULL guard
  with almost no regression risk.
- **Concerns:** none. There are no dependencies and no adjustments are
  needed.

## Verification

- [Phase 1] Read the full commit message (`git show d6e4158d9293`):
  KASAN null-ptr-deref plus panic, reached through `snd_seq_write`; no
  Fixes:, Reported-by: or Cc: stable.
- [Phase 2] Diff: about +10/−3 in `emux_oss.c`; the only dereference of
  `oss_arg` (in `reset_port_mode`) is now guarded.
- [Phase 3] `git blame` on lines 124–154: `^1da177e4c3f41` (2005),
  present in this tree.
- [Phase 3] `git log` on the file: no prerequisites; recent changes are
  cosmetic.
- [Phase 3] `git merge-base --is-ancestor`: the commit is in v7.4-rc1
  through rc5.
- [Phase 4] `b4 dig -a`: a single revision. `b4 dig -m`: Takashi Iwai
  replied "Applied to for-next branch"; no objections.
- [Phase 4] lei search: no stable thread with this subject.
- [Phase 5] `emux_seq.c:152`: the OSS port has `CAP_WRITE`.
  `check_port_perm()` only checks capability bits. `SNDRV_SEQ_EVENT_OSS`
  = 51, and `snd_seq_ev_is_reserved` rejects ≥150, so userspace can send
  it.
- [Phase 5] `snd_seq_event_port_attach()` creates the port through the
  `CREATE_PORT` kernel ioctl, which makes it visible before the open
  path assigns `oss_arg`.
- [Phase 5] grep: `oss_arg` is dereferenced only in `reset_port_mode()`.
- [Phase 6] `git describe HEAD` = v7.3.6; `git apply --check` on the
  upstream diff succeeds.
- UNVERIFIED: not reproduced on real EMUX hardware; no local build of
  the patched file (it only uses `READ_ONCE`/`WRITE_ONCE`, which exist
  in this tree).

**YES**

 sound/synth/emux/emux_oss.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/sound/synth/emux/emux_oss.c b/sound/synth/emux/emux_oss.c
index 1145c7956afde..30e353e7323d1 100644
--- a/sound/synth/emux/emux_oss.c
+++ b/sound/synth/emux/emux_oss.c
@@ -124,7 +124,7 @@ snd_emux_open_seq_oss(struct snd_seq_oss_arg *arg, void *closure)
 	arg->private_data = p;
 	arg->addr.client = p->chset.client;
 	arg->addr.port = p->chset.port;
-	p->oss_arg = arg;
+	WRITE_ONCE(p->oss_arg, arg);
 
 	reset_port_mode(p, arg->seq_mode);
 
@@ -141,16 +141,24 @@ snd_emux_open_seq_oss(struct snd_seq_oss_arg *arg, void *closure)
 static void
 reset_port_mode(struct snd_emux_port *port, int midi_mode)
 {
+	struct snd_seq_oss_arg *arg;
+
+	/* OSS events can arrive before the open path has set oss_arg. */
+	arg = READ_ONCE(port->oss_arg);
+
 	if (midi_mode) {
 		port->port_mode = SNDRV_EMUX_PORT_MODE_OSS_MIDI;
 		port->drum_flags = DEFAULT_DRUM_FLAGS;
 		port->volume_atten = 0;
-		port->oss_arg->event_passing = SNDRV_SEQ_OSS_PROCESS_KEYPRESS;
+		if (arg)
+			arg->event_passing =
+				SNDRV_SEQ_OSS_PROCESS_KEYPRESS;
 	} else {
 		port->port_mode = SNDRV_EMUX_PORT_MODE_OSS_SYNTH;
 		port->drum_flags = 0;
 		port->volume_atten = 32;
-		port->oss_arg->event_passing = SNDRV_SEQ_OSS_PROCESS_EVENTS;
+		if (arg)
+			arg->event_passing = SNDRV_SEQ_OSS_PROCESS_EVENTS;
 	}
 }
 
-- 
2.53.0

