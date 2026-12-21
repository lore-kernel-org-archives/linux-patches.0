Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874257;
	b=KcnU/vtkIL/1ofh8Yx12H8I80URsGa81zbw89MxeUfMnAKMbBgNG3cX2CG1QvtvJk2GE
	 qponMM8Kc0NnoGJt8opJNTKJhqZwUKPF2onoqiwFT4DKKPxOg+aBxH4aCl59zIbJyxYTa
	 uLx5dFiPWFmyyvAFSNhWBf1HH5EWIZqzoEKUE7k5N4Na/Sk2TDUzup7+UGgcuegtkNJpO
	 r25qccqYR7aVGnTyyCv6CDw9wwQHeUI+LZllCJj6iZ9IeTkKr/2tQlIomxFYB3cMCjSkp
	 M9windUuVv+sgvHgI0dpjBxBJv9UX/VuV+p9ak6tTLgpVFPft14R36XbZDDWB2sNniQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874257;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=NjgN76RULmCED9Wh13Ecd70f2vIZtt3zI9yd16607HY=;
	b=Tm1y51nOktQ4sIGLiBtY4cDQ0Va+vGbOj25W+Y4H8aHJu8GQDOCGJQECuPqv9Wpcy0yY
	 +cZX51svSndxaKf+tGvcVCKAvLiXTIODdlRlWZl2eOgz52edvYeurQtA/0GU3osutXImc
	 6jjeWT/RwzP57VtV49/lgREiw7dcDU74HW6muN5OP1Ebab4t9XDVtyapgm04kRuAfjHCJ
	 Mc2eDZsUJf6mdgwv/LWYH42urAf25zPCVl64IuusaR0BEJ/eBQ5uq0LHwB0SeZxaBxgQX
	 52YtnTR0MFZGPCpOVYAJHhMSOZyhiYzz6Kk3U8SpRrlzlkMxj0KRD+LLnUA1OmnWcOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m849p/Kf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 485756098AED;
	Mon, 21 Dec 2026 17:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m849p/Kf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E02091F000E7;
	Mon, 21 Dec 2026 17:30:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874256;
	bh=NjgN76RULmCED9Wh13Ecd70f2vIZtt3zI9yd16607HY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m849p/Kf/9SdK65/W6qnGzADxy4Nj8vtKFdf66d3B5ZccGcm9tmYgh50+mJeSe+3J
	 G+1gq0gAwvGIZDQkOXL3W00mrsRP0BzbtBrU+lwwiOcpXyN9IL/+1XDNfaYOjjJdjF
	 WazIjEghwYkygOUe5UziDKLnd2+b5PTYOa9Y02SMH2jvtZXX7Cvrff5eFS9mAkcqWp
	 e+jgl/mEU84Lowy1v4i5f9+FWgNu8YQ7e3ihNP88rpOjzfDAr2mbO/cfy5HOzvypn6
	 SZp6YoJvc5zT3n5U+mCTKM/JiR/0jjT4oNhoSCGcbp3dfe4GMTeJUppFYAJb4tE1fM
	 Eagw2zcsRBojA==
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
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: mixer: oss: Serialize initial slot construction
Date: Mon, 21 Dec 2026 11:58:01 -0500
Message-ID: <20261221171316.1184659-566-sashal@kernel.org>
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

[ Upstream commit 7f21312381fee99f58b383fa07374da3c614aec4 ]

OSS mixer slot callbacks require an initialized private_data payload.
However, snd_mixer_oss_notify_handler() publishes card->mixer_oss before
snd_mixer_oss_build() constructs the default bindings, and
snd_mixer_oss_build_input() stores get_volume before private_data.

With OSS mixer emulation enabled and a native control matching a default
mapping, a volume read can arrive during initial binding construction.
For example, the dummy card provides the Master Volume control before
registration. The following ordering lets the read use the callback
before its payload is attached:

    Card registration                    OSS volume read
    -----------------                    ---------------
    register the OSS mixer device
    publish card->mixer_oss
    store slot->get_volume
                                         open the mixer device
                                         lock reg_mutex
                                         invoke slot->get_volume
                                         load NULL private_data
                                         read slot->present
    store slot->private_data

The read holds reg_mutex, but the initial builder does not acquire it.
The controls_rwsem read lock protects native controls and does not
serialize the builder with another reader. As a result,
snd_mixer_oss_get_volume1() can dereference a NULL payload and Oops.

Hold the existing reg_mutex throughout snd_mixer_oss_build(), as proc
remapping already does for snd_mixer_oss_build_input(). A request can no
longer invoke a callback between its installation and the payload store.
This keeps the existing reg_mutex-before-controls_rwsem lock order.

KASAN report as below:

    Oops: general protection fault, probably for non-canonical address 0xdffffc0000000000: 0000 [#1] SMP KASAN NOPTI
    KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
    CPU: 1 UID: 0 PID: 431 Comm: alsa-oss-trigge Tainted: G           O        7.2.0-rc6-pmb-bt-functional-v1+ #1 PREEMPT(lazy)
    Tainted: [O]=OOT_MODULE
    Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
    RIP: 0010:snd_mixer_oss_get_volume1+0xd1/0x610 [snd_mixer_oss]
    Code: 00 c7 03 64 00 00 00 e9 b8 01 00 00 e8 e8 82 44 c1 49 8d 75 04 48 b8 00 00 00 00 00 fc ff df 48 89 f2 48 89 34 24 48 c1 ea 03 <0f> b6 14 02 48 89 f0 83 e0 07 83 c0 03 38 d0 7c 08 84 d2 0f 85 3f
    RSP: 0018:ffff888104c67cc8 EFLAGS: 00010257
    RAX: dffffc0000000000 RBX: ffff888104c67d80 RCX: ffffffffc0406cb8
    RDX: 0000000000000000 RSI: 0000000000000004 RDI: ffffffff862d93a4
    RBP: ffff888104c67d90 R08: 0000000000000001 R09: 0000000000000001
    R10: ffffffff89406e57 R11: ffff888104c9d700 R12: ffff888113c48038
    R13: 0000000000000000 R14: ffff888113c48000 R15: ffff888104646820
    FS:  00007f7904d29780(0000) GS:ffff8881fd81d000(0000) knlGS:0000000000000000
    CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
    CR2: 00007f7904e388e0 CR3: 000000010662c002 CR4: 0000000000770ef0
    PKRU: 55555554
    Call Trace:
     <TASK>
     snd_mixer_oss_ioctl1+0x25d/0x16f0 [snd_mixer_oss]
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? __pfx_snd_mixer_oss_get_volume1+0x10/0x10 [snd_mixer_oss]
     ? __pfx_snd_mixer_oss_ioctl1+0x10/0x10 [snd_mixer_oss]
     ? lock_release+0xc8/0x280
     ? pmbd_site_is_armed+0xa1/0xd0
     ? lockdep_hardirqs_on_prepare+0xea/0x1a0
     ? trace_hardirqs_on+0x18/0x160
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? _raw_spin_unlock_irqrestore+0x44/0x60
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? pmbd_gate_site_armed+0x31/0x1c0
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? pmbd_probe_hit_cookie+0xee/0x1c0
     ? __pfx_pmbd_probe_hit_cookie+0x10/0x10
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? selinux_file_ioctl+0xaa/0x280
     snd_mixer_oss_ioctl+0x4a/0x80 [snd_mixer_oss]
     ? __pfx_snd_mixer_oss_ioctl+0x10/0x10 [snd_mixer_oss]
     __x64_sys_ioctl+0x163/0x1d0
     do_syscall_64+0x115/0x6a0
     entry_SYSCALL_64_after_hwframe+0x77/0x7f
    RIP: 0033:0x7f7904e3891b
    Code: 00 48 89 44 24 18 31 c0 48 8d 44 24 60 c7 04 24 10 00 00 00 48 89 44 24 08 48 8d 44 24 20 48 89 44 24 10 b8 10 00 00 00 0f 05 <89> c2 3d 00 f0 ff ff 77 1c 48 8b 44 24 18 64 48 2b 04 25 28 00 00
    RSP: 002b:00007ffc72071e20 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
    RAX: ffffffffffffffda RBX: 0000000000000000 RCX: 00007f7904e3891b
    RDX: 00007ffc72071e84 RSI: 0000000080044d00 RDI: 0000000000000003
    RBP: 0000000000000003 R08: 0000000000000000 R09: 0000000000000000
    R10: 0000000000000000 R11: 0000000000000246 R12: 00007ffc72072e12
    R13: 00007ffc72072060 R14: 00007f7904f67000 R15: 000055cd1e601d50
     </TASK>
    Modules linked in: snd_dummy(O) snd_mixer_oss(O)
    ---[ end trace 0000000000000000 ]---
    RIP: 0010:snd_mixer_oss_get_volume1+0xd1/0x610 [snd_mixer_oss]
    Code: 00 c7 03 64 00 00 00 e9 b8 01 00 00 e8 e8 82 44 c1 49 8d 75 04 48 b8 00 00 00 00 00 fc ff df 48 89 f2 48 89 34 24 48 c1 ea 03 <0f> b6 14 02 48 89 f0 83 e0 07 83 c0 03 38 d0 7c 08 84 d2 0f 85 3f
    RSP: 0018:ffff888104c67cc8 EFLAGS: 00010257
    RAX: dffffc0000000000 RBX: ffff888104c67d80 RCX: ffffffffc0406cb8
    RDX: 0000000000000000 RSI: 0000000000000004 RDI: ffffffff862d93a4
    RBP: ffff888104c67d90 R08: 0000000000000001 R09: 0000000000000001
    R10: ffffffff89406e57 R11: ffff888104c9d700 R12: ffff888113c48038
    R13: 0000000000000000 R14: ffff888113c48000 R15: ffff888104646820
    FS:  00007f7904d29780(0000) GS:ffff8881fd81d000(0000) knlGS:0000000000000000
    CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
    CR2: 00007f7904e388e0 CR3: 000000010662c002 CR4: 0000000000770ef0
    PKRU: 55555554
    Kernel panic - not syncing: Fatal exception
    Kernel Offset: disabled
    Rebooting in 1 seconds..

Assisted-by: LLM
Signed-off-by: Cen Zhang <zzzccc427@gmail.com>
Link: https://patch.msgid.link/pm-pmb-99c1214968ae9fa4d744-v2-df0befb9a699eb50dcec@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend YES for v7.3.6. The commit is a one-line lock addition that
closes a NULL-pointer oops reachable from `/dev/mixer` while a card is
being registered.

## Phase 1: Commit message

- **1.1 Subject:** `ALSA: mixer: oss:`, verb "Serialize". It describes a
  race fix, though the subject never says "fix".
- **1.2 Tags:**
  - Author's SoB: Cen Zhang.
  - Maintainer's SoB: Takashi Iwai.
  - `Link:` to the patch.msgid.link URL.
  - `Assisted-by: LLM`.
  - No Reported-by, Tested-by, Fixes or Cc: stable.
  - A KASAN null-ptr-deref oops trace is included.
- **1.3 Body:**
  - `snd_mixer_oss_notify_handler()` registers the OSS mixer device and
    publishes `card->mixer_oss` before `snd_mixer_oss_build()` fills the
    slots.
  - `snd_mixer_oss_build_input()` stores `rslot->get_volume` before
    `rslot->private_data`.
  - A concurrent `SOUND_MIXER_READ_*` ioctl takes `reg_mutex`, but the
    builder does not. So `snd_mixer_oss_get_volume1()` can dereference a
    NULL `private_data`, which gives a GPF/Oops and, in the posted
    trace, a panic.
- **1.4 Hidden fix?** No. This is an explicit race fix with a crash
  trace.

## Phase 2: Diff

- **2.1 Scope:** one file, +1 line: `guard(mutex)(&mixer->reg_mutex);`
  in `snd_mixer_oss_build()`.
- **2.2 Before/after:**
  - Before: the slot table is built with no `reg_mutex`.
  - After: the whole initial build runs under `reg_mutex`. Every reader
    that calls the slot callbacks already takes that mutex: get/set
    volume, devmask, stereodevs, recmask, get/set recsrc, and proc read.
- **2.3 Category:** race leading to a NULL dereference. `get_volume1`
  reads `slot->present` from `pslot->private_data` (mixer_oss.c:588-591)
  without a NULL check.
- **2.4 Quality:** obviously correct and minimal.
  - Lock order stays `reg_mutex` → `controls_rwsem`. Both
    `snd_mixer_oss_proc_write()` (mixer_oss.c:1177) and the ioctl volume
    paths already use that order.
  - The new outer edge is `mixer_oss_notify_mutex` → `reg_mutex`.
    `reg_mutex` is never held where `mixer_oss_notify_mutex` is taken:
    that mutex is only taken in sound/core/init.c at register,
    disconnect, free and set_notify.
  - Deadlock risk is negligible.

## Phase 3: Git history

- **3.1 Blame:** the publish-then-build ordering (mixer_oss.c:1353-1354)
  and the build loop date to `1da177e4c3f41` (2.6.12). The `reg_mutex`
  reader locking came from 411cef6adfb38 ("Fix racy access to slots",
  v5.16 cycle), which left the initial build unlocked.
- **3.2 Fixes: target:** none. The race is effectively present since
  411cef6adfb38 and the original code. Both are in this tree.
- **3.3 Upstream history:** origin/master has `7f21312381fee` (this
  commit), directly followed by `f0780cfa6acf7` ("Keep emulation modules
  loaded until object teardown", same author). That sibling is already
  in 7.3.6 as `5980084343643`.
- **3.4 Author:** Cen Zhang has several recent ALSA OSS race fixes.
  Takashi Iwai, the subsystem maintainer, applied it.
- **3.5 Dependencies:** none. `guard()` is already used throughout this
  file (2dc49651fca1e).

## Phase 4: Mailing list

- **4.1** `b4 dig -a` found a single revision, v1 on 2026-10-16. Takashi
  replied "Applied to for-next branch now. Thanks." There were no
  objections and no NAK.
- **4.2** The patch was sent to linux-sound with 11 recipients,
  maintainer included.
- **4.3** No external bug report. The reproducer is the author's own,
  run on a kernel tainted with out-of-tree instrumentation modules (the
  `pmbd_*` frames in the trace).
- **4.4** Standalone patch.
- **4.5** A direct lore web search returned 403. I relied on b4 dig's
  mbox instead.

## Phase 5: Code semantics

- **5.1** Modified function: `snd_mixer_oss_build()`.
- **5.2** Caller: only `snd_mixer_oss_notify_handler(REGISTER)`. That is
  reached from `snd_card_register()` (init.c:951) and from
  `alsa_mixer_oss_init()` iterating existing cards.
- **5.3** Callees: `snd_mixer_oss_build_input()` →
  `snd_mixer_oss_build_test_all()`/`_test()`, both of which take
  `controls_rwsem` read. That is the same chain proc_write already runs
  under `reg_mutex`.
- **5.4 Reachability:** `open("/dev/mixerN")` succeeds once
  `card->mixer_oss` is set, then `ioctl(SOUND_MIXER_READ_VOLUME)` →
  `snd_mixer_oss_get_volume()` → `pslot->get_volume()`. Any user with
  access to the mixer device node can trigger it during card
  registration, for example on USB audio hotplug or snd-mixer-oss module
  load.
- **5.5** Other paths that mutate slots (proc_write) already hold
  `reg_mutex`. This was the last unlocked writer.

## Phase 6: This tree

- **6.1** The tree is v7.3.6. The buggy code is present unchanged:
  mixer_oss.c:1231-1282 and 1353-1354.
- **6.2** `git apply --check` succeeds with a −2 line offset only.
- **6.3** No equivalent fix is present. The sibling f0780cfa6acf7 is
  already applied and does not cover this race.

## Phase 7: Subsystem

- **7.1** ALSA core OSS emulation. This is PERIPHERAL to IMPORTANT:
  Debian builds it (`CONFIG_SND_MIXER_OSS=m` on this host), and legacy
  apps and the module alias load it.
- **7.2** The file is mature but has had active race hardening lately.

## Phase 8: Impact and risk

- **8.1 Who is affected:** systems with `CONFIG_SND_MIXER_OSS` that have
  any card with a default-mapped control such as "Master" or "PCM",
  which is nearly all of them.
- **8.2 Trigger:** a narrow window during card registration. The
  reproducer needed instrumentation to widen it. A local user with mixer
  device access can attempt it, for example by racing a USB audio
  hotplug.
- **8.3 Severity:** NULL-dereference Oops, panic with panic_on_oops.
  HIGH.
- **8.4 Risk/benefit:** very low risk (one line, existing lock, existing
  lock order) against a kernel crash prevented.

## Phase 9: Synthesis

- **For:** a real NULL-dereference Oops with a KASAN trace; a one-line
  fix using an existing lock and existing lock order; maintainer-
  applied; applies cleanly; the companion fix is already in this tree.
- **Against:** the race window is narrow and was hit only with
  instrumentation. No field report.
- **Stable rules:**
  1. Obviously correct: PASS.
  2. Real bug: PASS (reproduced oops).
  3. Important: PASS (kernel crash).
  4. Small: PASS (+1 line).
  5. No new features: PASS.
  6. Applies to the local tree: PASS.
- **Exception category:** none needed.

## Verification

- [Phase 1] Read the full message and tags. No Fixes or Reported-by.
  KASAN trace present. Maintainer SoB from Takashi Iwai.
- [Phase 2] Read `snd_mixer_oss_get_volume1()` (mixer_oss.c:584-608): it
  dereferences `private_data` with no NULL check. Read
  `snd_mixer_oss_build_input()`: `get_volume` is assigned before
  `private_data`.
- [Phase 2] Confirmed every slot reader takes `reg_mutex`
  (mixer_oss.c:131-286). Confirmed proc_write calls `build_input` under
  `reg_mutex` (mixer_oss.c:1177).
- [Phase 3] `git blame`: the build ordering is from 1da177e4c3f41.
  411cef6adfb38 added reader locking in the v5.16 cycle.
- [Phase 3] `git log origin/master`: upstream commit is 7f21312381fee.
  Its sibling f0780cfa6acf7 is in 7.3.6 as 5980084343643.
- [Phase 4] `b4 dig -a`: single v1. Thread mbox shows Takashi "Applied
  to for-next", with no objections.
- [Phase 5] `grep` in init.c: `mixer_oss_notify_mutex` is only taken in
  notify and set_notify. `snd_card_register()` calls notify without
  holding `controls_rwsem` or any `reg_mutex`.
- [Phase 6] `git describe`: v7.3.6. `git apply --check`: clean, offset
  −2.
- [Phase 8] `/boot/config`: `CONFIG_SND_MIXER_OSS=m` on this Debian
  host.
- UNVERIFIED: whether the race can be hit on real hardware without
  instrumentation. The lore web search returned 403, so I could not look
  for other reports or stable discussion.

**YES**

 sound/core/oss/mixer_oss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/core/oss/mixer_oss.c b/sound/core/oss/mixer_oss.c
index c3f53eb64f92d..a51bc68473e63 100644
--- a/sound/core/oss/mixer_oss.c
+++ b/sound/core/oss/mixer_oss.c
@@ -1272,6 +1272,7 @@ static void snd_mixer_oss_build(struct snd_mixer_oss *mixer)
 	};
 	unsigned int idx;
 	
+	guard(mutex)(&mixer->reg_mutex);
 	for (idx = 0; idx < ARRAY_SIZE(table); idx++)
 		snd_mixer_oss_build_input(mixer, &table[idx], 0, 0);
 	if (mixer->mask_recsrc) {
-- 
2.53.0

