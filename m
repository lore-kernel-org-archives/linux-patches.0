Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874881;
	b=TDzC+lVTn9Rr0FahRZwksHVGqB0r4+c1E/cRFn59JyrmzCPS0NlBLw/bL8sU1iF8D77s
	 pq5OrEk8ieqfUgEvbGnWfSSfKrovDxWbhzkn3iLtYcqxwonJ0CBDmHJbq/+e/Yv+TId/c
	 y8kP53VKjcFhgJd4VH/khTQM5GwiDeK3LHFfsuNlCxRGSQy15q6rhH4xAnmArFwYP0y15
	 uM6vw6dUrUnNtNClOhT3b9UEPxe5/oLezZmo/hxYs5wRyZCvbaLy6ylyjxc6FEju29xpw
	 +r1MnmenxKAM45oS4+7+A2+RTd1vZK0PgWuvLefJTqHnhotZx6Khi082iXW8kfEeBag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874881;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Op62oByYwHkiA5nhkmRDRSMv7zl7cn3aCZt8uyc6bkk=;
	b=QOSgTpBjuXCPOSypWEp6dtX23U9iWcdRa3vy8fXM8Kgu8IgM/b0XIFfIn2ivQgpodk3A
	 ImVlimMB+IWM57ghFYMPS/9XhOH/pthDCIFWl7Ifgv8PZi7KLfIyuwulGtg/d7rYh2eL7
	 BDUwDWzKkHwlVFq2tLohOtdNDAoXt85nWKZqJxXS64YPQeuF+v9mMskrEadpZYF0wRly5
	 IiG/+v+S6Zsc8YRv+9WXeNfSv1DTmrqtctyQluD1ytI51j/J1PtXUtidZSh2H0pLh+XXw
	 eVCHUhAl40wmU15Ai0lkuHz4nBIqV/k/BZkfw3dJQFNzQx46idiqP+ftM7NSKy9AR4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvazaHzL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB9F615AE81;
	Mon, 21 Dec 2026 17:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvazaHzL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5166F1F000DE;
	Mon, 21 Dec 2026 17:41:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874880;
	bh=Op62oByYwHkiA5nhkmRDRSMv7zl7cn3aCZt8uyc6bkk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TvazaHzLibR17myYjhxS3cFwPIeKCu4MdfZeo57tVNo+qHSWv1kb15FxB0rZxaOWC
	 0YJznIebR+T3xkZp+3100agjJRkI8kjVgiC+dAHbHL0qZeVAj7+Z02+yMfU+o6pk8J
	 qZDam1fP6YZTEh5QpFu6ZEIq23w9stKHpnXpjsnxztYCEEjBEOmgqxwuiZrtEL3ATt
	 0mZGw8zzrP4SNLpoohSLl4SloawOk0jgkcegQkPfNlJ4z06q/63uxXHxNV6ZGx2t4V
	 FnmrEIGlOwRPs6wxhBtJ4bTtHDTmVif5Ro6xr9zf4eWcC5Bbu0hgW/BjUDqpG6uJcN
	 xtSdodh8pzqzw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Cen Zhang <zzzccc427@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	marcel@holtmann.org,
	johan.hedberg@gmail.com,
	luiz.dentz@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-bluetooth@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] Bluetooth: L2CAP: Hold the listener while notifying child teardown
Date: Mon, 21 Dec 2026 12:03:50 -0500
Message-ID: <20261221171316.1184659-915-sashal@kernel.org>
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

[ Upstream commit 4020751fd0df45ce5029a5dd69e1bb68a25cb4dd ]

A pending child's listener must remain alive until the child's teardown
callback finishes notifying it. l2cap_sock_teardown_cb() saves the raw
bt_sk(sk)->parent pointer, calls bt_accept_unlink(), then invokes
parent->sk_data_ready(). The accept queue holds a reference to the
child, but the callback takes no reference to the listener across
unlink.

When an incoming child has not been accepted, HCI disconnection can
reach l2cap_conn_del() and the child's teardown callback while another
task closes the listener. The listener channel has no connection, so the
child's connection and channel locks do not serialize listener release.
The following ordering is possible:

  HCI child teardown                 Listener release
  lock the child socket
  save parent
  bt_accept_unlink(sk)
                                     drain the empty accept queue
                                     bt_sock_unlink()
                                     shut down the listener channel
                                     sock_orphan()
                                     l2cap_sock_kill()
  parent->sk_data_ready(parent)

If no other reference delays freeing the listener, the final
notification reads sk_data_ready through freed socket storage. The child
lock cannot stop listener release once the child is no longer on the
accept queue.

Take a listener socket reference before unlinking the child and release
it after sk_data_ready() returns. While the child remains queued, its
socket lock prevents listener cleanup from completing the dequeue, so
the listener is still alive when the reference is acquired. The
reference then protects the notification after unlink without changing
lock order or the ordering of queue removal and wakeup.

KASAN report as below:

    ==================================================================
    BUG: KASAN: slab-use-after-free in l2cap_sock_teardown_cb+0x467/0x490
    Read of size 8 at addr ffff88810b99b188 by task kworker/u17:3/516

    Workqueue: hci1 hci_rx_work
    Call Trace:
     <TASK>
     dump_stack_lvl+0x93/0xd0
     print_report+0xce/0x630
     ? l2cap_sock_teardown_cb+0x467/0x490
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? __virt_addr_valid+0x20d/0x410
     ? l2cap_sock_teardown_cb+0x467/0x490
     kasan_report+0xe0/0x110
     ? l2cap_sock_teardown_cb+0x467/0x490
     l2cap_sock_teardown_cb+0x467/0x490
     l2cap_chan_del+0x123/0x8f0
     l2cap_conn_del+0x31b/0x740
     ? hci_cmd_sync_submit+0x264/0x320
     ? __pfx_l2cap_disconn_cfm+0x10/0x10
     l2cap_disconn_cfm+0x87/0xd0
     hci_disconn_complete_evt+0x30f/0x990
     ? srso_alias_return_thunk+0x5/0xfbef5
     hci_event_packet+0x894/0xc70
     ? __pfx_hci_disconn_complete_evt+0x10/0x10
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? __pfx_hci_event_packet+0x10/0x10
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? free_zapped_rcu+0xd0/0x1e0
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? lockdep_hardirqs_on_prepare+0xea/0x1a0
     ? __pfx_hci_cmd_sync_complete+0x10/0x10
     ? trace_hardirqs_on+0x18/0x160
     ? srso_alias_return_thunk+0x5/0xfbef5
     hci_rx_work+0x367/0xf00
     ? srso_alias_return_thunk+0x5/0xfbef5
     process_one_work+0x908/0x19c0
     ? __pfx_process_one_work+0x10/0x10
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? lock_is_held_type+0x8f/0x100
     ? srso_alias_return_thunk+0x5/0xfbef5
     worker_thread+0x65c/0xe40
     ? __pfx_worker_thread+0x10/0x10
     kthread+0x34f/0x460
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? __pfx_kthread+0x10/0x10
     ret_from_fork+0x659/0x940
     ? __pfx_ret_from_fork+0x10/0x10
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? __switch_to+0x74f/0xf80
     ? __pfx_kthread+0x10/0x10
     ret_from_fork_asm+0x1a/0x30
     </TASK>

    Allocated by task 502:
     kasan_save_stack+0x33/0x60
     kasan_save_track+0x14/0x30
     __kasan_kmalloc+0xaa/0xb0
     __kmalloc_noprof+0x2d7/0x770
     sk_prot_alloc+0x13e/0x260
     sk_alloc+0x37/0xb40
     bt_sock_alloc+0x40/0x3b0
     l2cap_sock_create+0x116/0x310
     bt_sock_create+0x171/0x330
     __sock_create+0x2c4/0x730
     __sys_socket+0x141/0x210
     __x64_sys_socket+0x77/0xc0
     do_syscall_64+0x115/0x6a0
     entry_SYSCALL_64_after_hwframe+0x77/0x7f

    Freed by task 502:
     kasan_save_stack+0x33/0x60
     kasan_save_track+0x14/0x30
     kasan_save_free_info+0x3b/0x60
     __kasan_slab_free+0x5f/0x80
     kfree+0x307/0x580
     __sk_destruct+0x64f/0x790
     sk_destruct+0xb3/0xd0
     __sk_free+0xdd/0x370
     sk_free+0x51/0x80
     l2cap_sock_kill+0x17a/0x2a0
     l2cap_sock_release+0x1d0/0x310
     __sock_release+0xb8/0x270
     sock_close+0x21/0x30
     __fput+0x39f/0xa60
     fput_close_sync+0xff/0x200
     __x64_sys_close+0x8c/0xf0
     do_syscall_64+0x115/0x6a0
     entry_SYSCALL_64_after_hwframe+0x77/0x7f

    The buggy address belongs to the object at ffff88810b99b000
                                                                which
                                belongs to the cache kmalloc-2k of size
                                2048
    The buggy address is located 392 bytes inside of
                                                                freed
                                2048-byte region [ffff88810b99b000,
                                ffff88810b99b800)

    The buggy address belongs to the physical page:
        page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0
    pfn:0x10b998
    head: order:3 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
    flags: 0x200000000000040(head|node=0|zone=2)
    page_type: f5(slab)
        raw: 0200000000000040 ffff888100042f00 dead000000000100
    dead000000000122
        raw: 0000000000000000 0000000000080008 00000000f5000000
    0000000000000000
        head: 0200000000000040 ffff888100042f00 dead000000000100
    dead000000000122
        head: 0000000000000000 0000000000080008 00000000f5000000
    0000000000000000
        head: 0200000000000003 fffffffffffffe01 00000000ffffffff
    00000000ffffffff
        head: 0000000000000000 0000000000000000 00000000ffffffff
    0000000000000000
    page dumped because: kasan: bad access detected

    Memory state around the buggy address:
     ffff88810b99b080: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
     ffff88810b99b100: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
    >ffff88810b99b180: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                          ^
     ffff88810b99b200: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
     ffff88810b99b280: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
    ==================================================================

Assisted-by: LLM
Signed-off-by: Cen Zhang <zzzccc427@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This should be backported to 7.3.6. It is a three-line fix for a use-
after-free with a KASAN report, the buggy code is unchanged in this tree
since 2012, and the upstream commit applies cleanly here.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem "Bluetooth: L2CAP:". The verb is "Hold": it
  takes a reference to keep the listener socket alive. This is a fix for
  a use-after-free.
- **1.2 Tags.**
  - Assisted-by: LLM.
  - Signed-off-by: Cen Zhang (author) and Luiz Augusto von Dentz
    (Bluetooth maintainer, who applied it).
  - No Fixes:, Reported-by:, Tested-by:, Reviewed-by: or Cc: stable.
  - The body includes a full KASAN slab-use-after-free report.
- **1.3 Body.**
  - The child teardown path, `l2cap_sock_teardown_cb()`, saves the raw
    `bt_sk(sk)->parent` pointer.
  - It then calls `bt_accept_unlink(sk)` and
    `parent->sk_data_ready(parent)`, holding no reference on the parent.
  - Once the child is off the accept queue, a concurrent `close()` of
    the listener can run `cleanup_listen`, unlink, shutdown,
    `sock_orphan` and `l2cap_sock_kill`, and free the parent.
  - The final `sk_data_ready` call then reads freed memory.
  - The KASAN report confirms this: the read is in
    `l2cap_sock_teardown_cb` from `hci_rx_work`, and the free is in
    `l2cap_sock_kill` from `l2cap_sock_release` from `close()`.
- **1.4 Hidden fix?** No. It is openly a use-after-free fix.

## Phase 2: Diff

- **2.1** One file, `net/bluetooth/l2cap_sock.c`, about 3 lines of code
  plus a comment. Only `l2cap_sock_teardown_cb()`, default (connected or
  pending) branch.
- **2.2** Before: unlink the child, then notify the parent through a raw
  pointer. After: `sock_hold(parent)`, unlink, notify,
  `sock_put(parent)`.
- **2.3** A missing reference causes a use-after-free.
- **2.4** The fix is obviously correct, as long as the parent is still
  alive when `sock_hold()` runs. I checked that it is:
  - Teardown holds the child's socket lock (`lock_sock_nested`,
    `l2cap_sock.c:1746`) and the child is still queued with `->parent`
    set.
  - Listener release must dequeue every child through
    `bt_accept_dequeue()`, which calls `lock_sock(child)`
    (`af_bluetooth.c:310`). That blocks until teardown drops the child
    lock.
  - The final `sock_put(parent)` may now free the listener in hci
    workqueue (process) context. `l2cap_sock_destruct()` only calls
    `l2cap_sock_put_chan` (already NULL after kill), frees the `rx_busy`
    list and purges skb queues. No sleeping locks, so this is safe.
  - Lock order is unchanged.

## Phase 3: Git history

- **3.1 Blame.** The `bt_accept_unlink` / `parent->sk_data_ready` lines
  come from c0df7f6e06e1ae (2012) and 676d23690fb62b (2014). The bug has
  existed for a long time and is in this tree.
- **3.2 Fixes:** none to follow.
- **3.3 Related history.** Upstream is 4020751fd0df4 (first in
  next-20261015, now in origin/master at v7.4-rc5).
  - This tree already has much of the recent L2CAP accept-queue
    hardening: `bt_accept_get` (4bd0b274054f2), e83f5e24da741,
    ab1513597c6cf, 66d6ef18548ae, 6dbe2ac00eb33 and 878dd63b28288.
  - The fix is standalone. No later upstream commit references it as
    Fixes:.
- **3.4 Author.** Cen Zhang is a regular contributor of Bluetooth race
  fixes. The patch was applied by the subsystem maintainer.
- **3.5 Dependencies.** None. `sock_hold`/`sock_put` are core helpers.

## Phase 4: Mailing list

- **4.1** `b4 dig` found a single revision (v1) at patch.msgid.link/pm-
  bluetooth-objects-candidate-0072-v4-c08f7303b91238d86930@gmail.com.
  There were no review comments.
- **4.2** Sent to Marcel Holtmann, Luiz von Dentz, linux-bluetooth and
  LKML. The patchwork-bot says Luiz applied it to bluetooth-next.
- **4.3** BlueZ CI: build, sparse, LLVM, 32-bit and l2cap-tester all
  passed. The only failure was checkpatch's "Call Trace without Fixes:"
  warning.
- **4.4** Standalone patch, not part of a series.
- **4.5** My lei search for stable-list discussion was unreliable: it
  timed out and returned 32,688 unrelated messages, none with this
  subject. I found no stable discussion, but that is unverified.

## Phase 5: Code semantics

- **5.1–5.4** `l2cap_sock_teardown_cb` is `.teardown` in
  `l2cap_chan_ops`. It is reached from `hci_rx_work` →
  `hci_disconn_complete_evt` → `l2cap_disconn_cfm` → `l2cap_conn_del` →
  `l2cap_chan_del`, matching the KASAN trace.
  - Trigger: a remote Bluetooth disconnect for a pending, not yet
    accepted child, racing with a local `close()` of the listening L2CAP
    socket.
  - A remote peer can trigger the HCI side over the air. Locally, any
    process with an L2CAP listening socket can do the close.
- **5.5** The same raw-parent pattern exists elsewhere in Bluetooth
  socket code. Not investigated further; only L2CAP is fixed here.

## Phase 6: Local tree (v7.3.6)

- **6.1** The buggy code is present unchanged at
  `net/bluetooth/l2cap_sock.c:1767-1769`.
- **6.2** `git apply --check` succeeds with only a 14-line offset.
- **6.3** No other fix for this window is in the tree.

## Phase 7: Subsystem

Bluetooth L2CAP is an important protocol, widely used on laptops, phones
and embedded systems. It is very actively developed, with many recent
race fixes in the same accept-queue area.

## Phase 8: Impact and risk

- **8.1 Who is affected:** systems with Bluetooth that run L2CAP
  listening sockets (bluetoothd profiles, for example).
- **8.2 Trigger:** a remote disconnect racing with the listener being
  closed. The window is narrow but real: KASAN hit it.
- **8.3 Failure mode:** slab use-after-free on a function-pointer read
  (`sk_data_ready`), so a crash or possible control-flow hijack.
  Severity HIGH.
- **8.4 Risk/benefit:** high benefit, very low risk (balanced hold/put,
  no lock changes).

## Phase 9: Synthesis

**For:**
- Real use-after-free with a KASAN trace.
- Tiny, obviously balanced refcount fix.
- Applied by the maintainer; l2cap-tester passed.
- Applies cleanly; the buggy code has existed since 2012.

**Against:** no reviews beyond CI and the maintainer's acceptance.

**Unresolved:** whether the stable list discussed it (search failed).

**Stable rules checklist:**
1. Obviously correct and tested: PASS. Balanced hold/put; the hold
   happens while the parent is pinned by the child lock; CI passed.
2. Fixes a real bug: PASS (KASAN report).
3. Important issue: PASS (use-after-free, crash or security).
4. Small and contained: PASS (about 3 lines, one function).
5. No new features or APIs: PASS.
6. Applies to this tree: PASS (clean).

**Exception categories:** none apply; this is an ordinary bug fix.

## Verification

- [Phase 1] Read the commit message from the prompt and from upstream
  4020751fd0df4. Tags: Assisted-by: LLM and two SoBs; no Fixes:,
  Reported-by: or Link:.
- [Phase 2] Read the local `l2cap_sock_teardown_cb()` (lines 1729-1781),
  `bt_accept_unlink()` (`af_bluetooth.c:257`), `bt_accept_dequeue()`
  (`lock_sock(child)` at line 310), `l2cap_sock_release()`,
  `l2cap_sock_cleanup_listen()`, `l2cap_sock_kill()` and
  `l2cap_sock_destruct()`. Confirmed the race ordering and that the
  final `sock_put` is safe there.
- [Phase 3] `git blame`: lines from c0df7f6e06e1ae (2012) and
  676d23690fb62b (2014). `git describe --contains`: next-20261015. No
  later commit references it as Fixes:.
- [Phase 3] `git log` on `l2cap_sock.c` and `af_bluetooth.c`: the tree
  already has 4bd0b274054f2, 66d6ef18548ae, 6dbe2ac00eb33 and
  878dd63b28288.
- [Phase 4] `b4 dig -a`: one revision only. `b4 dig -m`: thread holds
  the BlueZ CI (all pass except a checkpatch warning) and the patchwork-
  bot "applied to bluetooth-next by Luiz"; no review replies.
- [Phase 4] UNVERIFIED: whether the stable list discussed it (lei search
  failed).
- [Phase 6] `git describe HEAD`: v7.3.6. `git apply --check` of the
  upstream patch: succeeds with offset 14.
- [Phase 8] Failure mode taken from the KASAN trace: use-after-free on a
  freed listener sock in the hci_rx_work path.

**YES**

 net/bluetooth/l2cap_sock.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/bluetooth/l2cap_sock.c b/net/bluetooth/l2cap_sock.c
index cb35370310300..c7aa1b4cf9efc 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1760,8 +1760,14 @@ static void l2cap_sock_teardown_cb(struct l2cap_chan *chan, int err)
 		sk->sk_err = err;
 
 		if (parent) {
+			/*
+			 * Keep the listener alive after unlinking the
+			 * child.
+			 */
+			sock_hold(parent);
 			bt_accept_unlink(sk);
 			parent->sk_data_ready(parent);
+			sock_put(parent);
 		} else {
 			sk->sk_state_change(sk);
 		}
-- 
2.53.0

