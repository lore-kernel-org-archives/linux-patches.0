Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875181;
	b=yrmDh7ip8ohTbX68FFYtt6adH7PALmHz804iqdLosO6Z4Q2KZMMzW3F11rKUbls1NQ2h
	 oMJZN/IH5SJHLegd9EAt7lwbN4PyW8Gs+iaftVRcESyfLY1PCeuzwPni5OGdDlt+IdWR0
	 dFNEEFjlU7k9LsUxV/EMRr60qx0HasehtFrtETc06pjvbWAyAl+CeCd1in4bHI4qjTMM5
	 5Ic/TGrM8buoxgF3yGJOJGW+V4hl1DZHv1hD1AuOrxBC6gZsB2fUv1+sNTHhrmbogXKsi
	 dSUSlu8gTwUndshiBGtfKp4J0+usjyt7AV8awmC4TR0ekkjnoODE3DtnIn5Y16kevEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875181;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=oZJyNrDM9BX+QzGYTEEe8KqrAv/hyo/VZcrkclv1svI=;
	b=etJUitTEAgxIZw+TWoqRySGmT1zqDwvSdzvJcYgkyZi81hc/FQjdctC5ROuJq1raC+gd
	 3utFUn3aSCZ+Q74bMCFQdMb42HEM9aPBSeoe836DT9sG46icPIkYR79XapB5zPL9Dk3RQ
	 GoBdymmWJNnNH4GqiHpJyNZ1qcPh8S+wBbQY1tgYpiz6QObDukOLZiP0wryvKVuHA64Nl
	 QyE89S4yH2cAWuHQFwix6uIErYEax9MuQP00tIgZj5IpA577vfIhZZnq1mlqgXj8s2y+6
	 P5pm20iBXx67bX9V5qePuidsqFAGhWvRCibIsd2KsMiqMXtvYo7IHQ5XQUu53n/FdKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkfZ8WI6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE926188337;
	Mon, 21 Dec 2026 17:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkfZ8WI6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17DAD1F000DB;
	Mon, 21 Dec 2026 17:46:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875181;
	bh=oZJyNrDM9BX+QzGYTEEe8KqrAv/hyo/VZcrkclv1svI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KkfZ8WI6/0clZhFmAqdeflNDpaxoY7AcovUWC9elOCpLcuA2dwtTgXMmQU9eDbyK/
	 BkJ3lzrKQ0UgtrJMrh49D97kKKjSe+GpKlgvDih2STyv26bNmTjiLMnWZO/K1rpcDn
	 dGBWLzJWisFa4Mj2uAzDMh2BQH2U8eR26y6FdyQGHZJHKxq5pfrm62mN3FSpRfvI+a
	 47dtaZ0Kjq5mxPaeAUhjc9y3YPxJhZufRMVYd6SPfob8ma9PSITslBJVcCVL8RMoBu
	 Al6gkISuhLyE2wn00wY8idwf5mRjrC6mEmRE/WcFM4B9+54/xTkWh0oY82bCznuFwg
	 Ola2d1j0gHEbA==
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
Subject: [PATCH AUTOSEL 7.3-6.18] ALSA: seq: oss: Prevent duplicate MIDI device teardown
Date: Mon, 21 Dec 2026 12:06:41 -0500
Message-ID: <20261221171316.1184659-1086-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Cen Zhang <zzzccc427@gmail.com>

[ Upstream commit ab669ac2bc418a3ef1a1541ea6e1ef5dc8c87a3f ]

Each OSS MIDI alias and its coder must have one final-release owner.
find_slot() pins the alias under register_lock, but
snd_seq_oss_midi_check_exit_port() clears its slot in a separate critical
section without checking whether another callback already removed it.
The use counter protects active users, but draining it does not elect a
single remover.

This requires overlapping raw kernel-client port controls for the same
client. snd_seq_kernel_client_ctl() does not take ioctl_mutex, and
snd_seq_delete_port() releases ports_mutex before returning to the
DELETE_PORT handler's PORT_EXIT broadcast. If the old deletion is delayed
before that broadcast, a new port can reuse the vacant address. Its
PORT_START finds and keeps the old alias. Deleting the replacement then
produces a second PORT_EXIT for the same address. Non-atomic subscriber
delivery holds a read rwsem, so the two receive_announce() callbacks can
run concurrently:

  Old-port deletion                 Replacement-port controls
  -----------------                 -------------------------
  Unlink and drain old port
  Delay before PORT_EXIT            Create port at the same address
                                    PORT_START keeps existing alias
                                    Delete port; PORT_EXIT pins mdev
  PORT_EXIT pins the same mdev
  Clear slot; drop pin              Clear slot; drop pin
  Wait for users to drain           Wait for users to drain
                                    Free coder; pause before kfree(mdev)
  Free coder again: read
  freed coder->buf

Both callbacks can select the same alias before either clears its slot.
After both drop their pins, both waits can return. The second call to
snd_midi_event_free() can then read the freed coder's buffer pointer,
as in the report below, and attempt to release the same objects twice.

Check that the pinned alias still occupies its slot under register_lock
before clearing it. A callback that finds it already removed drops its
pin and returns. Only the callback that removes the alias drains users
and frees the coder and record. The pin keeps the record alive through
this check, and the wait remains outside the spinlock.

KASAN report as below:

    ==================================================================
    BUG: KASAN: slab-use-after-free in snd_midi_event_free+0x53/0x60
    Read of size 8 at addr ffff888107074518 by task alsa-seq-fixtur/492

    CPU: 3 UID: 0 PID: 492 Comm: alsa-seq-fixtur Not tainted 7.2.0-rc6-pmb-bt-functional-v1+ #1 PREEMPT(lazy)
    Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
    Call Trace:
     <TASK>
     dump_stack_lvl+0x93/0xd0
     print_report+0xce/0x630
     ? snd_midi_event_free+0x53/0x60
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? __virt_addr_valid+0x20d/0x410
     ? snd_midi_event_free+0x53/0x60
     kasan_report+0xe0/0x110
     ? snd_midi_event_free+0x53/0x60
     snd_midi_event_free+0x53/0x60
     snd_seq_oss_midi_check_exit_port+0x1d8/0x370
     receive_announce+0x1b8/0x370
     ? __pfx_receive_announce+0x10/0x10
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? __lock_acquire+0x466/0x2260
     ? snd_seq_port_use_ptr+0x40/0x170
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? find_held_lock+0x2b/0x80
     ? snd_seq_port_use_ptr+0x10c/0x170
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? lock_release+0xc8/0x280
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? __pfx_receive_announce+0x10/0x10
     __snd_seq_deliver_single_event+0x105/0x1a0
     ? snd_seq_port_use_ptr+0x111/0x170
     snd_seq_deliver_single_event+0x2fc/0x770
     ? __pfx_snd_seq_deliver_single_event+0x10/0x10
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? __pfx_down_read_nested+0x10/0x10
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? do_raw_read_unlock+0x49/0xe0
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? _raw_read_unlock+0x23/0x40
     snd_seq_deliver_event+0x351/0x760
     ? __pfx_snd_seq_deliver_event+0x10/0x10
     ? _raw_spin_unlock_irqrestore+0x44/0x60
     ? trace_hardirqs_on+0x18/0x160
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? _raw_spin_unlock_irqrestore+0x44/0x60
     ? srso_alias_return_thunk+0x5/0xfbef5
     snd_seq_kernel_client_dispatch+0x13f/0x170
     snd_seq_system_broadcast+0x100/0x150
     ? __pfx_snd_seq_system_broadcast+0x10/0x10
     ? mark_held_locks+0x40/0x70
     ? _raw_spin_unlock_irqrestore+0x44/0x60
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? lockdep_hardirqs_on_prepare+0xea/0x1a0
     ? srso_alias_return_thunk+0x5/0xfbef5
     snd_seq_ioctl_delete_port+0x179/0x4b0
     call_seq_client_ctl+0x90/0x110
     snd_seq_kernel_client_ctl+0x8a/0x100
     pmbd_case_delete_port+0xa6/0xf0
     ? __pfx_pmbd_case_delete_port+0x10/0x10
     ? __might_fault+0xdd/0x190
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? __might_fault+0x14e/0x190
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? strim+0x19c/0x200
     pmbd_case_control_write+0x2c5/0x470
     ? __pfx_pmbd_case_control_write+0x10/0x10
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? __debugfs_file_get+0x1bd/0x7f0
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? lock_acquire+0x17b/0x2f0
     ? ksys_write+0x111/0x200
     full_proxy_write+0x11f/0x180
     vfs_write+0x25a/0x1010
     ? __pfx_full_proxy_write+0x10/0x10
     ? __pfx___mutex_lock+0x10/0x10
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? lock_acquire+0x17b/0x2f0
     ? __pfx_vfs_write+0x10/0x10
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? __fget_files+0x1e1/0x370
     ksys_write+0x111/0x200
     ? __pfx_ksys_write+0x10/0x10
     ? rseq_register.isra.0+0x1f3/0x2e0
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? exit_to_user_mode_loop+0x3a5/0x570
     ? srso_alias_return_thunk+0x5/0xfbef5
     do_syscall_64+0x115/0x6a0
     entry_SYSCALL_64_after_hwframe+0x77/0x7f
    RIP: 0033:0x7f3532e4e9ee
    Code: 08 0f 85 f5 4b ff ff 49 89 fb 48 89 f0 48 89 d7 48 89 ce 4c 89 c2 4d 89 ca 4c 8b 44 24 08 4c 8b 4c 24 10 4c 89 5c 24 08 0f 05 <c3> 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 80 00 00 00 00 48 83 ec 08
    RSP: 002b:00007f3532dafe08 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
    RAX: ffffffffffffffda RBX: 00007f3532db06c0 RCX: 00007f3532e4e9ee
    RDX: 000000000000000a RSI: 000055efbd747156 RDI: 0000000000000003
    RBP: 000055efbd747156 R08: 0000000000000000 R09: 0000000000000000
    R10: 0000000000000000 R11: 0000000000000246 R12: 000000000000000a
    R13: 0000000000000000 R14: 00007ffe7894e7f0 R15: 00007f35325b0000
     </TASK>

    Allocated by task 490:
     kasan_save_stack+0x33/0x60
     kasan_save_track+0x14/0x30
     __kasan_kmalloc+0xaa/0xb0
     __kmalloc_cache_noprof+0x251/0x610
     snd_midi_event_new+0x74/0x210
     snd_seq_oss_midi_check_new_port+0x329/0x610
     receive_announce+0x277/0x370
     __snd_seq_deliver_single_event+0x105/0x1a0
     snd_seq_deliver_single_event+0x2fc/0x770
     snd_seq_deliver_event+0x351/0x760
     snd_seq_kernel_client_dispatch+0x13f/0x170
     snd_seq_system_broadcast+0x100/0x150
     snd_seq_ioctl_create_port+0x39a/0x9d0
     call_seq_client_ctl+0x90/0x110
     snd_seq_kernel_client_ctl+0x8a/0x100
     pmbd_case_create_port+0xcc/0x160
     pmbd_case_control_write+0x21d/0x470
     full_proxy_write+0x11f/0x180
     vfs_write+0x25a/0x1010
     ksys_write+0x111/0x200
     do_syscall_64+0x115/0x6a0
     entry_SYSCALL_64_after_hwframe+0x77/0x7f

    Freed by task 493:
     kasan_save_stack+0x33/0x60
     kasan_save_track+0x14/0x30
     kasan_save_free_info+0x3b/0x60
     __kasan_slab_free+0x5f/0x80
     kfree+0x307/0x580
     snd_midi_event_free+0x48/0x60
     snd_seq_oss_midi_check_exit_port+0x1d8/0x370
     receive_announce+0x1b8/0x370
     __snd_seq_deliver_single_event+0x105/0x1a0
     snd_seq_deliver_single_event+0x2fc/0x770
     snd_seq_deliver_event+0x351/0x760
     snd_seq_kernel_client_dispatch+0x13f/0x170
     snd_seq_system_broadcast+0x100/0x150
     snd_seq_ioctl_delete_port+0x179/0x4b0
     call_seq_client_ctl+0x90/0x110
     snd_seq_kernel_client_ctl+0x8a/0x100
     pmbd_case_delete_port+0xa6/0xf0
     pmbd_case_control_write+0x398/0x470
     full_proxy_write+0x11f/0x180
     vfs_write+0x25a/0x1010
     ksys_write+0x111/0x200
     do_syscall_64+0x115/0x6a0
     entry_SYSCALL_64_after_hwframe+0x77/0x7f

    The buggy address belongs to the object at ffff888107074500
     which belongs to the cache kmalloc-96 of size 96
    The buggy address is located 24 bytes inside of
     freed 96-byte region [ffff888107074500, ffff888107074560)

    The buggy address belongs to the physical page:
    page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x107074
    flags: 0x200000000000000(node=0|zone=2)
    page_type: f5(slab)
    raw: 0200000000000000 ffff888100042280 dead000000000122 0000000000000000
    raw: 0000000000000000 0000000000200020 00000000f5000000 0000000000000000
    page dumped because: kasan: bad access detected

    Memory state around the buggy address:
     ffff888107074400: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
     ffff888107074480: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
    >ffff888107074500: fa fb fb fb fb fb fb fb fb fb fb fb fc fc fc fc
                                ^
     ffff888107074580: fa fb fb fb fb fb fb fb fb fb fb fb fc fc fc fc
     ffff888107074600: fa fb fb fb fb fb fb fb fb fb fb fb fc fc fc fc
    ==================================================================

Assisted-by: LLM
Signed-off-by: Cen Zhang <zzzccc427@gmail.com>
Link: https://patch.msgid.link/pm-pmb-7c5128efe2110a87b872-v2-c718183fd693e73d8e95@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Recommendation: backport this to 7.3.y. It fixes a use-after-free and
double free in OSS sequencer MIDI teardown, and the 5-line patch applies
cleanly here.

I could not delete my scratch directory `/tmp/abl-seqoss` (lore search
results and the thread mbox). The safety check blocked it because it had
become the working directory. Remove it whenever you like.

## Phase 1: Commit message

**1.1 Subject.** Subsystem is `ALSA: seq: oss:`. The verb is "Prevent",
which marks a bug fix. It stops the same OSS MIDI alias from being torn
down twice.

**1.2 Tags.**
- `Signed-off-by: Cen Zhang` (author) and `Signed-off-by: Takashi Iwai`
  (ALSA maintainer).
- `Link:` to patch.msgid.link.
- `Assisted-by: LLM`.
- No Reported-by, Tested-by, Fixes: or Cc: stable.
- The message embeds a full KASAN report.

**1.3 Body.** `snd_seq_oss_midi_check_exit_port()` pins the alias with
`find_slot()`, then clears the slot in a separate critical section. It
never checks whether another callback already removed the alias.
- Two concurrent PORT_EXIT callbacks for the same address can both pin
  the same `mdev`.
- Both then clear the slot and wait for users to drain.
- Both call `snd_midi_event_free()` and `kfree()`.
- KASAN reports a slab-use-after-free in `snd_midi_event_free`
  (kmalloc-96), freed by the other task.
- The author says the race needs overlapping raw kernel-client port
  controls on the same client.

**1.4 Hidden fix?** No. It is an openly stated UAF and double-free fix.

## Phase 2: Diff

**2.1** One file, `sound/core/seq/oss/seq_oss_midi.c`, +5/-0, in
`snd_seq_oss_midi_check_exit_port()` only. Surgical.

**2.2** Before: every caller that pinned `mdev` set its slot to NULL,
dropped its pin, synced, and freed the coder and `mdev`. After: under
`register_lock` the caller checks `midi_devs[mdev->seq_device] == mdev`.
A caller that lost the race drops its pin and returns. Only the caller
that actually removes the alias drains users and frees.

**2.3** Category: race leading to double free and use-after-free. The
fix elects a single owner under the existing spinlock.

**2.4** Quality is obviously correct. The loser still holds its use-lock
pin while it checks, so the winner's `snd_use_lock_sync()` cannot free
`mdev` under it. No new locks, no lock-order change. Regression risk is
very low.

## Phase 3: Git history

**3.1 Blame (v7.3.6).**
- The free sequence (`snd_use_lock_free/sync`, `kfree`) dates from
  `^1da177e4c3f41` (2.6.12).
- `find_slot` usage is from f9a6bb841f737 (2021).
- The clear inside `scoped_guard` is from 895a46e034f9a (2025, guard
  conversion).
- The race itself predates that conversion: the slot clear and the free
  were always separate steps.

**3.2** No Fixes: tag to follow.

**3.3 Related commits.**
- Upstream commit is ab669ac2bc418, merged for v7.4-rc1.
- Same-period siblings: 5618f6837ef33 ("Ignore sync echoes without a
  write queue") and 68d4a6ea6cc60 ("Skip events until fully
  initialized"). They touch other files and fix other bugs. The second
  is already in 7.3.y as fe221b7537a7b. This patch is standalone.

**3.4 Author.** Cen Zhang, an outside contributor submitting
fuzzing/LLM-assisted fixes. The ALSA maintainer applied it.

**3.5 Dependencies.** None. `git diff v7.3.6 ab669ac2bc418~1` on this
file is empty, so the patch applies as-is.

## Phase 4: Mailing list

- **4.1** `b4 dig -c ab669ac2bc418` found a single revision. The subject
  says v1 but the msgid says v2. Takashi replied "Applied to for-next
  branch now. Thanks." There were no objections or NAKs, and no stable
  request.
- **4.2** Sent to perex, tiwai and kees, Cc linux-sound and LKML.
  Applied by the subsystem maintainer.
- **4.3** No external bug report. The KASAN trace comes from the
  author's harness, the `pmbd_case_*` debugfs module that calls
  `snd_seq_kernel_client_ctl()` directly.
- **4.4** No series dependencies.
- **4.5** `lei` search: no stable-list discussion of this patch. It is
  not in the 7.3.7 release diff.

## Phase 5: Code semantics and reachability

**5.1** Function: `snd_seq_oss_midi_check_exit_port()`.

**5.2 Caller.** Only `receive_announce()` in `seq_oss_init.c`, on
SNDRV_SEQ_EVENT_PORT_EXIT.

**5.3 Callees.** `find_slot`, `snd_use_lock_*`, `snd_midi_event_free`,
`kfree`.

**5.4 Reachability.** This is where I went past the commit message.
- **Userspace ioctls:** all serialized per client. `snd_seq_ioctl` and
  the compat path both take `client->ioctl_mutex`. A user client cannot
  overlap its own create and delete.
- **In-tree kernel clients:**
  - `seq_midi` probe and remove both hold `register_mutex`.
  - emux and OPL3 OSS ports are created and deleted under the OSS
    `register_mutex`.
  - ump, virmidi and dummy only delete ports via client deletion.
  - So the author's exact scenario needs an out-of-tree caller.
- **Direct user writes (my own analysis, verified by reading the code; I
  did not build a reproducer):**
  - The OSS announce receiver port (client 15, port 0) is created with
    `SNDRV_SEQ_PORT_CAP_WRITE`.
  - `snd_seq_ev_is_reserved()` only rejects event types >= 150.
    PORT_EXIT is 64, so a user write is accepted.
  - A direct-queue user write reaches `snd_seq_deliver_event()` with
    atomic=0, through `deliver_single_event`. That passes
    `check_port_perm(..., CAP_WRITE)` and calls `receive_announce()`.
  - `receive_announce()` has no check on the event's source.
  - So two userspace seq clients can write forged PORT_EXIT events for
    the same alias at the same time. They hold different
    `ioctl_mutex`es, so the writes run concurrently, and each runs
    `check_exit_port` on the same `mdev`. That is the same double-free
    path.
  - Preconditions: access to `/dev/snd/seq` and the snd-seq-oss module
    loaded. The race window is narrow but can be retried.

**5.5** `snd_seq_oss_midi_clear_all()` frees without pinning, but it
only runs at module exit, after client deletion. Not relevant here.

## Phase 6: This tree (v7.3.6)

- **6.1** The buggy code is present, identical to the upstream parent.
- **6.2** Clean apply.
- **6.3** No earlier fix for this race exists in v7.3..v7.3.6. Other seq
  fixes are there (95ab3754b3f1f, c2c2489fb5dc4, fe221b7537a7b), but
  none touch this function.

## Phase 7: Subsystem

- **7.1** ALSA sequencer OSS emulation. Peripheral to important: it is
  deprecated upstream (a5af82f2077dd) but still built as a module by
  distros.
- **7.2** Actively receiving hardening fixes right now.

## Phase 8: Impact and risk

- **8.1 Who is affected:** systems with snd-seq-oss loaded.
- **8.2 Trigger:** concurrent PORT_EXIT handling for one alias, via
  concurrent kernel-client port control or forged announce events from
  local users with seq access.
- **8.3 Failure mode:** slab double free and use-after-free. Severity
  HIGH (memory corruption).
- **8.4 Benefit vs risk:** medium-high benefit against very low risk (5
  lines, single function, existing lock).

## Phase 9: Synthesis

**For backporting:**
- KASAN-confirmed double free and UAF.
- Tiny and obviously correct.
- Applied by the maintainer.
- Bug dates back to 2.6.12.
- Clean apply here.
- My code reading finds a path from unprivileged userspace (seq-device
  access) through forged announce events.

**Against:**
- The author's stated trigger needs a non-in-tree kernel caller.
- Merged via for-next rather than as an urgent fix.
- No real-world report.

**Unresolved:** I have not proved the forged-event path with a running
reproducer.

**Stable rules checklist:**

| Rule | Result |
|---|---|
| 1. Obviously correct and tested | PASS (KASAN repro, trivially
verifiable) |
| 2. Fixes a real bug | PASS |
| 3. Important issue | PASS (double free / UAF) |
| 4. Small and contained | PASS (+5 lines) |
| 5. No new features or APIs | PASS |
| 6. Applies to this tree | PASS |

**Exception category:** none applies.

## Verification

- [Phase 1] Parsed tags: author SoB, maintainer SoB, Link, Assisted-by.
  No Reported-by or Fixes.
- [Phase 2] Diff: +5 lines in `snd_seq_oss_midi_check_exit_port()`,
  adding an ownership check under `register_lock`.
- [Phase 3] `git describe HEAD` gives v7.3.6. Upstream commit is
  ab669ac2bc418, merged for v7.4-rc1. `git diff v7.3.6 ab669ac2bc418~1`
  on the file is empty.
- [Phase 3] Blame: the free sequence is from 2.6.12; the `scoped_guard`
  is from 895a46e034f9a.
- [Phase 3] No follow-up commit references ab669ac2bc41. The sibling
  fe221b7537a7b is already in 7.3.y.
- [Phase 4] `b4 dig`: single revision. Takashi applied it to for-next
  with no objections.
- [Phase 4] `lei` search: no stable discussion. The fix is not in the
  7.3.7 diff.
- [Phase 5] `snd_seq_ioctl` and compat both take `ioctl_mutex`.
  `snd_seq_kernel_client_ctl` does not.
- [Phase 5] In-tree port create/delete users (seq_midi, emux_oss,
  opl3_oss) are serialized by their own mutexes.
- [Phase 5] OSS announce port has CAP_WRITE. `snd_seq_ev_is_reserved` is
  `type >= 150`. PORT_EXIT is 64. `receive_announce` has no source
  check. Direct user writes deliver with atomic=0.
- [Phase 6] Buggy code is present in this tree; clean apply.
- UNVERIFIED: no runtime reproduction of the forged-event path. The
  verdict rests mainly on the KASAN-confirmed race, the fix's minimal
  risk, and the code-level reachability analysis.

**YES**

 sound/core/seq/oss/seq_oss_midi.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/sound/core/seq/oss/seq_oss_midi.c b/sound/core/seq/oss/seq_oss_midi.c
index 70f94df651446..b456bd37d87bc 100644
--- a/sound/core/seq/oss/seq_oss_midi.c
+++ b/sound/core/seq/oss/seq_oss_midi.c
@@ -211,6 +211,11 @@ snd_seq_oss_midi_check_exit_port(int client, int port)
 	mdev = find_slot(client, port);
 	if (mdev) {
 		scoped_guard(spinlock_irqsave, &register_lock) {
+			/* Only one callback may release the device. */
+			if (midi_devs[mdev->seq_device] != mdev) {
+				snd_use_lock_free(&mdev->use_lock);
+				return 0;
+			}
 			midi_devs[mdev->seq_device] = NULL;
 		}
 		snd_use_lock_free(&mdev->use_lock);
-- 
2.53.0

