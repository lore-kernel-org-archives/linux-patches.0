Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874286;
	b=VfnuSyvdFW7vQ439rjIdS1AYchBE+gRpadeVU/o+NDUxjJPEaqEWL4u4/jIPHlERhsMk
	 hABbiHnI4SPRGl+9nyJLnPOmhrv265EHZzrfN/pL47DuCROny0wwlEgjMCAknOX8To/Hn
	 r0GoPzw+JKiCpZU04jZL5iTcpHtMOoVwNR+awJbZBIONhZq6lR25f6BiEcpL73XuQQqZI
	 GhaDm8u0xqNvKomvbwpjswxLiyAT6AwGFxP8tjGVdGbwdKGFFPXBrlq6wayG4DAuzh+JN
	 aiyUvO+PQ8Rqaz+he3rIj1R2AI5AsjR/BvjGzLit1ofIMkOt0nyR20jI9BMxCSJ+6tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874286;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=PZhy4eomGV/nyMaJQ5ruU2Lxb9GQJ28cVI9vfx5s1gA=;
	b=oafihZl90OUoiIEgzrzp9kO7sE38wNe9bz1l/h/i4Y47bXo8G2EAMJ8e0W3xGtrZtRUk
	 tXGr4YFz4jZn1bzNJzM/ugyhhbkXF+/9Eh4NPwOEBUV3LUynBuwSG3Fd5v6bg/zkwCPQQ
	 9jxxzQPge5Ziz50WQLCA2MX+cmoudsZOGtnqyPF6lP5Ipyq7UNNY0D+vhiA2i/Riv440b
	 etMiUKPnzgOmoHt6sTjDHvZ9d7GyhyJfB4oIj52WvYZNW+eVYCrFH9rS/sDYNxe9OFkiO
	 NOixSeRhsfzut9SF6blG9I0Hqor5kEQu3cMnTh9G8C2EaVtwxe4ci//HtrjqmPc/Phg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzCJq8hD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 505C6606A662;
	Mon, 21 Dec 2026 17:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzCJq8hD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED0BB1F00AC4;
	Mon, 21 Dec 2026 17:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874286;
	bh=PZhy4eomGV/nyMaJQ5ruU2Lxb9GQJ28cVI9vfx5s1gA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kzCJq8hD6vNCTFV1SQCBvB8bHSc4ku+jVD/bAxUwnfws4m5s24LL5w/X3N9vgJALo
	 C+I6gx0usYiDhNuyncvRU3xWSdbuaL0dfShxk02Kc3FZiEFaOJsyt4DLbxV3KOMEIj
	 AmIaJ7ToByF3/2neByCPa6m8iULE5rSyNW3nCTxnLYI21pISoHE1CyS9nSstg4bWUJ
	 39TwIme0RFuxtq76fnOvCWspQDPrTIE8x6yFO1pBI64/vbcT2APhWAimnij3JbLkOI
	 /FcNnFRYvFrjNiU5kKPdBvIdC+mu4UrzPNtsXcQeqny/qVZJOxMiPn7nVL4OBQiwLg
	 1+sXQULz3n+Hw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jinjie Ruan <ruanjinjie@huawei.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] 8021q: Fix data race when publishing vlan net_device pointers
Date: Mon, 21 Dec 2026 11:58:15 -0500
Message-ID: <20261221171316.1184659-580-sashal@kernel.org>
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

From: Jinjie Ruan <ruanjinjie@huawei.com>

[ Upstream commit 2e9ff7bb668b6f62f4789718f70fd1ec2eb87c12 ]

A plain C read and assignment of the net_device pointer
in the vlan_devices_arrays leaf entries lack proper atomicity
and ordering barriers. A concurrent lockless reader on the packet
receive fast-path could observe a torn or partially initialized
net_device pointer, leading to a potential out-of-bounds read or kernel
panic.

The data race occurs between the netlink/ioctl configuration paths
(holding the per-netns rtnl_nets_lock or RTNL lock) and the softirq
receive fast-path (holding rcu_read_lock()):

  CPU 0 (Writer, rtnl_nets_lock/RTNL)      CPU 1 (Reader, rcu_read_lock())
  -----------------------------------      -------------------------------
   rtnetlink_rcv_msg()
     // RTM_NEWLINK handler with RTNL_FLAG_DOIT_PERNET
     rtnl_newlink()
       ops->newlink() == vlan_newlink()
   OR
   vlan_ioctl_handler()
     [ADD_VLAN_CMD] -> register_vlan_device()

     register_vlan_dev()
       vlan_group_set_device()
                                      netif_receive_skb_core()
                                          vlan_do_receive()
                                              vlan_find_dev()
                                                 __vlan_group_get_device()
                                                  // Speculative / torn read
                                                  [Loads bad net_device *]
           [Plain C store]
           array[vlan_id] = dev;
                                                  // Dereferences bad pointer
                                                  // during device status check
                                                  vlan_dev->flags (PANIC!)

Fix this by using rcu_assign_pointer() in vlan_group_set_device()
and rcu_dereference_raw() in __vlan_group_get_device() to enforce
proper ordering and memory atomicity for the leaf entry traversal.

Link: https://sashiko.dev/#/patchset/20260825095422.3166067-1-ruanjinjie%40huawei.com
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The VLAN leaf-pointer race is present in this 7.3.6 tree, and the fix is
a small RCU publication change that applies cleanly here.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [8021q] [Fix] data race when publishing VLAN `net_device`
pointers into `vlan_devices_arrays`.

**Step 1.2**
The copy under review lists:
- Link: `https://sashiko.dev/#/patchset/20260825095422.3166067-1-
  ruanjinjie%40huawei.com`
- Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
- Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
- Signed-off-by: Jakub Kicinski <kuba@kernel.org>

The submitted v3 mail (Message-ID
`20260902073334.397685-2-ruanjinjie@huawei.com`) also carries `Cc:
stable@vger.kernel.org` and `Fixes: 5c15bdec5c38 ("[VLAN]: Avoid a
4-order allocation.")`. Kuniyuki Iwashima replied with Reviewed-by on 4
Sep 2026. No syzbot tag. It is patch 1/2 of a net-next series.

**Step 1.3**
Record: The writer is `register_vlan_dev()` → `vlan_group_set_device()`
under RTNL (`rtnl_newlink` / `ADD_VLAN_CMD`). The reader is
`netif_receive_skb_core()` → `vlan_do_receive()` → `vlan_find_dev()` →
`__vlan_group_get_device()` under `rcu_read_lock()`. A plain store/load
of the leaf `net_device *` can let the RX path observe a bad pointer and
then touch `vlan_dev->flags`, which the author describes as an out-of-
bounds read or panic. Root cause given: the leaf slot is not published
with RCU ordering. No kernel version range is stated in the message.

**Step 1.4**
Record: This is an explicit bug fix, not a disguised cleanup. The
subject and body both describe a concurrent publication race on the
receive path.

## Phase 2: Diff analysis

**Step 2.1**
Record: `net/8021q/vlan.c` (+1/−1 type annotation) and
`net/8021q/vlan.h` (+6/−6). Functions touched:
`vlan_group_prealloc_vid()`, `__vlan_group_get_device()`,
`vlan_group_set_device()`, and the `vlan_group` field type. Scope:
single-subsystem, surgical.

**Step 2.2**
- `vlan_group`: `struct net_device **` becomes `struct net_device __rcu
  **`. Sparse annotation only.
- `vlan_group_prealloc_vid()`: local `array` gets the same `__rcu` type.
  The existing `smp_wmb()` plus plain publication of the array pointer
  is unchanged.
- `__vlan_group_get_device()`: the leaf load changes from a plain C read
  to `rcu_dereference_raw()`. The `smp_rmb()` that pairs with prealloc
  stays.
- `vlan_group_set_device()`: the leaf store changes from `array[slot] =
  dev` to `rcu_assign_pointer(...)`.

**Step 2.3**
Record: Synchronization / memory-safety fix. The leaf slot is written on
the configuration path and read locklessly on RX. `rcu_assign_pointer()`
is a release store (and `WRITE_ONCE` when publishing NULL).
`rcu_dereference_raw()` is a `READ_ONCE` load and does not require the
RCU lockdep hold, which matches the header comment that callers use
either `rcu_read_lock()` or RTNL.

**Step 2.4**
Record: The change is the standard RCU publish/read pair. It does not
add locks, change return values, or alter the control-plane sequence.
`rcu_dereference_raw()` is the right reader helper: `vlan_find_dev()`
runs under RCU on RX and under RTNL from notifiers and
`vlan_for_each()`. A lockdep-checked `rcu_dereference()` would warn on
the RTNL callers. Regression risk is low: a release barrier on VLAN
add/delete, and a single `READ_ONCE` on lookup.

## Phase 3: Git history

**Step 3.1**
Record: The plain leaf store is `536d1d4a076210` (Jiri Pirko,
2011-07-20), line `array[...] = dev` in `vlan_group_set_device()`, and
that commit is an ancestor of HEAD. The plain leaf load is the same era.
The array-pointer race was fixed separately by `c1102e9d49eb36` (Di Zhu,
2021-04-19, "net: fix a data race when get vlan device"), which added
`smp_wmb()` / `smp_rmb()` around the array pointer after a real crash
("illegal VLAN device address" in the receive path). That barrier pair
is already in this tree and this patch leaves it in place. The leaf slot
was never given the same treatment.

**Step 3.2**
Record: The reviewed patch’s `Fixes: 5c15bdec5c38` ("[VLAN]: Avoid a
4-order allocation.", 2007-03-02) is an ancestor of HEAD. That commit
introduced the split array the leaf slots live in. No intermediate
commit in this tree replaces the plain leaf store with
`rcu_assign_pointer()`.

**Step 3.3**
Record: Recent `vlan.c` / `vlan.h` history in this tree is unrelated
(state propagation, feature sync, VLAN 0 refcount). This change is patch
1/2. Patch 2/2 (`d199b0d0bb01`, "8021q: publish vlan_devices_arrays
entries with acquire/release") only replaces the existing `smp_wmb()` /
`smp_rmb()` with `smp_store_release()` / `smp_load_acquire()` and says
"No functional change intended." It is not in this tree and is not a
prerequisite. Patch 1 keeps the 2021 barriers.

**Step 3.4**
Record: Author is Jinjie Ruan. The patch was reviewed by Kuniyuki
Iwashima and applied by net maintainer Jakub Kicinski. v1–v2 lived in a
larger series; Kuniyuki asked for this fix to be split out; v3 is that
split.

**Step 3.5**
Record: No missing helper. `rcu_assign_pointer()` and
`rcu_dereference_raw()` are in `include/linux/rcupdate.h` in this tree.
The patch does not depend on patch 2/2. It can be applied alone.

## Phase 4: Mailing list

**Step 4.1**
Record: `b4` is installed, but the commit is not in this tree, so `b4
dig -c <sha>` cannot be used. Lore returned HTTP 403. Openwall has the
v3 submission and the apply notice.

- Cover: https://lists.openwall.net/netdev/2026/09/02/128
  (`20260902073334.397685-1`)
- Patch 1/2: https://lists.openwall.net/netdev/2026/09/02/129
- Patch 2/2: `20260902073334.397685-3`
- Applied to net-next by Jakub on 5 Sep 2026 as `2e9ff7bb668b` (this
  fix) and `d199b0d0bb01` (the barrier conversion):
  https://lists.openwall.net/netdev/2026/09/05/140

v3 changelog: "Fix C=1 sparse warning as Jakub pointed out. Split out
from following patch set as Kuniyuki suggested." The v2 sparse error was
`vlan.h:91` incompatible address spaces on `rcu_assign_pointer()`
because the slot was not `__rcu`. v3 adds the `__rcu` annotation; that
is the diff under review. No NAK on v3.

**Step 4.2**
Record: To: David Miller, Eric Dumazet, Jakub Kicinski, Paolo Abeni,
Simon Horman, Kuniyuki Iwashima, and netdev. Kuniyuki’s Reviewed-by is
at https://lists.openwall.net/netdev/2026/09/05/45.

**Step 4.3**
Record: No separate bugzilla or syzbot report for the leaf race. The
2021 array-pointer fix in this tree documents a production crash on the
same reader (`vlan_do_receive()` vs `register_vlan_dev()`).

**Step 4.4**
Record: Series is two patches. Only 1/2 fixes the leaf race. 2/2 is an
equivalent-barrier rewrite for the array pointer and is not required for
this fix to be correct.

**Step 4.5**
Record: The author marked the patch `Cc: stable@vger.kernel.org`. I did
not find a stable-list thread rejecting it. `2e9ff7bb668b` is not an
ancestor of this HEAD.

## Phase 5: Code semantic analysis

**Step 5.1**
Record: `vlan_group_set_device()`, `__vlan_group_get_device()`,
`vlan_group_prealloc_vid()`.

**Step 5.2**
Writers of the leaf, both under `ASSERT_RTNL()`:
- `register_vlan_dev()` publishes the new device after
  `register_netdevice()`.
- `unregister_vlan_dev()` publishes NULL before
  `unregister_netdevice_queue()`.

Readers of `__vlan_group_get_device()`:
- `vlan_find_dev()` → `vlan_do_receive()` from
  `__netif_receive_skb_core()` (`net/core/dev.c`).
- `__vlan_find_dev_deep_rcu()` (bridge, DSA, mlxsw, qlcnic, cxgb,
  cdc_mbim, bnxt_re, bpf filter).
- `vlan_group_for_each_dev()` in the VLAN netdevice notifier, which the
  code says runs under RTNL.
- `vlan_for_each()`, which `ASSERT_RTNL()`.

**Step 5.3**
Record: The reader returns the pointer, and `vlan_do_receive()`
immediately uses `vlan_dev->flags`, `vlan_dev->dev_addr`, and
`vlan_dev_priv()`. The writer’s publish helper becomes
`rcu_assign_pointer()` (`smp_store_release` for a non-NULL device,
`WRITE_ONCE` for NULL).

**Step 5.4**
Record: Reachable from the packet receive path.
`netif_receive_skb_internal()` and `netif_receive_skb_core()` both take
`rcu_read_lock()` before `__netif_receive_skb_core()`, which calls
`vlan_do_receive()` whenever `skb_vlan_tag_present()` is set. Creating
or deleting a VLAN while tagged traffic arrives is a normal
configuration event. VLAN creation itself needs `CAP_NET_ADMIN`; the
racing reader is network RX.

**Step 5.5**
Record: The array pointer already has an explicit barrier pair from
`c1102e9d49eb36`. The leaf slot is the remaining plain access. No other
direct stores to `vlan_devices_arrays[][]` elements exist; `vlan_core.c`
only `kfree()`s the arrays at teardown.

## Phase 6: This tree

**Step 6.1**
Record: HEAD is `v7.3.6` (`VERSION = 7`, `PATCHLEVEL = 3`, `SUBLEVEL =
6`). `net/8021q/vlan.h` still has the plain store at line 91 and the
plain load at line 65. Both `536d1d4a076210` and `5c15bdec5c38` are
ancestors. `2e9ff7bb668b` is not.

**Step 6.2**
Record: Clean apply. `git hash-object` of the two files matches the diff
index lines exactly (`vlan.c` `2d2efb877975d...`, `vlan.h`
`c41caaf94095f...`).

**Step 6.3**
Record: No other fix for this leaf race is in the tree. The 2021 array-
pointer barrier is present and remains valid with this patch.

## Phase 7: Subsystem

**Step 7.1**
Record: `net/8021q`, 802.1Q VLAN demux on the receive path. Criticality:
IMPORTANT. `CONFIG_VLAN_8021Q` is standard on distro and cloud kernels;
the lookup sits in `__netif_receive_skb_core()`.

**Step 7.2**
Record: The VLAN files are still actively touched in this tree (feature
sync, VLAN 0 refcount, workqueue state propagation). The buggy leaf
store itself has been stable since 2011.

## Phase 8: Impact and risk

**Step 8.1**
Record: Config-specific to `CONFIG_VLAN_8021Q`, then every host that
receives VLAN-tagged frames on a device while a VLAN is added or
removed. That includes bridges, VMs, and containers that use 802.1Q.

**Step 8.2**
Record: Trigger is concurrent RX of a tagged skb and
`vlan_group_set_device()` for that VID. The window is the publication of
one pointer. It is timing-dependent and short, and it is hit on a path
that already produced a field crash when the array pointer lacked a
barrier. A local unprivileged process cannot create the VLAN; an admin
operation plus in-flight tagged traffic can.

**Step 8.3**
Record: Failure mode is a bad `net_device *` consumed on the RX softirq
(`vlan_dev->flags` and further fields). Severity: HIGH (oops / panic on
the receive path). Hardware tearing of an aligned pointer-sized store is
not something Linux relies on for correctness; the defect that matters
here is the missing release ordering plus a plain concurrent load, which
is a real data race under the kernel memory model.
`rcu_assign_pointer()` exists so readers cannot observe the pointer
before the writer’s prior initialization.

**Step 8.4**
Record: Benefit is high for any VLAN deployment: it closes a receive-
path race of the same shape as the 2021 crash fix. Risk is low: about 14
lines, no API change, no new lock, control-plane barrier only. Patch 2/2
should stay out of stable; it is a performance rewrite and is not needed
for this fix.

## Phase 9: Synthesis

**Step 9.1**
For: real RX-vs-RTNL data race; panic-class failure; same reader that
crashed in production when the array pointer was published without a
barrier; bug present since 2007/2011 and still in 7.3.6; fix is the
usual RCU pair; author Cc’d stable; Reviewed-by Kuniyuki Iwashima;
applied by Jakub Kicinski; sparse failure from v2 is fixed by the
`__rcu` annotation in this diff; blob hashes match, so it applies as-is;
patch 2/2 is not a dependency.

Against: no syzbot reproducer for this specific leaf slot; the race
window is short; "torn pointer" overstates hardware tearing of an
aligned word. Those do not outweigh a missing release publish on a
pointer that softirq immediately dereferences.

Unresolved: sparse was not re-run in this tree. v3 was merged to net-
next after Jakub’s C=1 report, and `__rcu` is a sparse attribute, so gcc
codegen is unchanged aside from the `READ_ONCE` / `smp_store_release`
the macros expand to.

**Step 9.2**
1. Obviously correct and tested? PASS. Standard helpers, maintainer
   review, merged to net-next. The v3 sparse fix is part of this diff.
2. Fixes a real bug that affects users? PASS. Lockless RX lookup races
   with VLAN registration in code this tree still has.
3. Important? PASS. Bad pointer dereference on the network receive path
   (HIGH).
4. Small and contained? PASS. Two files, annotation plus two helper
   swaps.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. Context blobs are identical to HEAD.

**Step 9.3**
Record: Not a device-id, quirk, DT, or docs exception. It qualifies as a
normal stable bug fix.

**Step 9.4**
This should be backported to the checked-out 7.3.6 tree. The leaf
`net_device` pointer is still published with a plain store and consumed
under `rcu_read_lock()` from VLAN receive. The repair is small, uses
primitives already in this tree, keeps the 2021 array barrier, and does
not need the follow-up acquire/release rewrite.

Verification:
- [Phase 1] Parsed the provided tags (Link, Jinjie Ruan SOB, Kuniyuki
  Reviewed-by, Jakub Kicinski SOB).
- [Phase 1] Openwall v3 mail `20260902073334.397685-2` also has `Cc:
  stable@vger.kernel.org` and `Fixes: 5c15bdec5c38`.
- [Phase 2] Diff matches current `vlan.h` lines 25–26, 65, and 91 and
  `vlan.c` `vlan_group_prealloc_vid()`: plain leaf store/load, `__rcu`
  added, `rcu_assign_pointer` / `rcu_dereference_raw`.
- [Phase 2] `include/linux/rcupdate.h`: `rcu_assign_pointer()` uses
  `smp_store_release` (or `WRITE_ONCE` for NULL);
  `rcu_dereference_raw()` is `READ_ONCE` without an RCU lockdep check.
- [Phase 3] `git blame`: leaf store from `536d1d4a076210` (2011); array
  barrier from `c1102e9d49eb36` (2021), commit message describes a real
  illegal-pointer crash in `vlan_do_receive()`.
- [Phase 3] `git merge-base --is-ancestor`: `5c15bdec5c38`,
  `536d1d4a076210`, and `c1102e9d49eb36` are in HEAD; `2e9ff7bb668b` and
  `d199b0d0bb01` are not.
- [Phase 4] v3 cover: sparse fix and split requested by Kuniyuki.
  Reviewed-by posted 4 Sep 2026. Applied to net-next 5 Sep 2026. Patch
  2/2 states "No functional change intended."
- [Phase 4] Lore fetch returned HTTP 403; Openwall was used instead. `b4
  dig` was not run because the commit is not in this checkout.
- [Phase 5] `vlan_do_receive()` calls `vlan_find_dev()` and then reads
  `vlan_dev->flags`. Callers include `__netif_receive_skb_core()`,
  `__vlan_find_dev_deep_rcu()` users, the VLAN notifier
  (`vlan_group_for_each_dev`), and `vlan_for_each()` under RTNL.
- [Phase 5] `netif_receive_skb_internal()` and
  `netif_receive_skb_core()` take `rcu_read_lock()` before the core
  receive function.
- [Phase 6] `git describe HEAD` = `v7.3.6`. `git hash-object` of both
  files matches the patch index lines, so the diff applies cleanly.
- [Phase 6] Current leaf access is still the plain C store and load.
- [Phase 8] Failure mode: bad `net_device` pointer used on RX softirq.
  Severity HIGH.
- UNVERIFIED: sparse `C=1` was not re-run locally. No stable-list
  rejection thread was found.

**YES**

 net/8021q/vlan.c |  2 +-
 net/8021q/vlan.h | 12 ++++++------
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/net/8021q/vlan.c b/net/8021q/vlan.c
index 2d2efb877975d..6df80cad40a21 100644
--- a/net/8021q/vlan.c
+++ b/net/8021q/vlan.c
@@ -49,7 +49,7 @@ const char vlan_version[] = DRV_VERSION;
 static int vlan_group_prealloc_vid(struct vlan_group *vg,
 				   __be16 vlan_proto, u16 vlan_id)
 {
-	struct net_device **array;
+	struct net_device __rcu **array;
 	unsigned int vidx;
 	unsigned int size;
 	int pidx;
diff --git a/net/8021q/vlan.h b/net/8021q/vlan.h
index c41caaf94095f..3cb4c82941301 100644
--- a/net/8021q/vlan.h
+++ b/net/8021q/vlan.h
@@ -22,8 +22,8 @@ enum vlan_protos {
 struct vlan_group {
 	unsigned int		nr_vlan_devs;
 	struct hlist_node	hlist;	/* linked list */
-	struct net_device **vlan_devices_arrays[VLAN_PROTO_NUM]
-					       [VLAN_GROUP_ARRAY_SPLIT_PARTS];
+	struct net_device __rcu **vlan_devices_arrays[VLAN_PROTO_NUM]
+						     [VLAN_GROUP_ARRAY_SPLIT_PARTS];
 };
 
 struct vlan_info {
@@ -54,7 +54,7 @@ static inline struct net_device *__vlan_group_get_device(struct vlan_group *vg,
 							 unsigned int pidx,
 							 u16 vlan_id)
 {
-	struct net_device **array;
+	struct net_device __rcu **array;
 
 	array = vg->vlan_devices_arrays[pidx]
 				       [vlan_id / VLAN_GROUP_ARRAY_PART_LEN];
@@ -62,7 +62,7 @@ static inline struct net_device *__vlan_group_get_device(struct vlan_group *vg,
 	/* paired with smp_wmb() in vlan_group_prealloc_vid() */
 	smp_rmb();
 
-	return array ? array[vlan_id % VLAN_GROUP_ARRAY_PART_LEN] : NULL;
+	return array ? rcu_dereference_raw(array[vlan_id % VLAN_GROUP_ARRAY_PART_LEN]) : NULL;
 }
 
 static inline struct net_device *vlan_group_get_device(struct vlan_group *vg,
@@ -82,13 +82,13 @@ static inline void vlan_group_set_device(struct vlan_group *vg,
 					 struct net_device *dev)
 {
 	int pidx = vlan_proto_idx(vlan_proto);
-	struct net_device **array;
+	struct net_device __rcu **array;
 
 	if (!vg || pidx < 0)
 		return;
 	array = vg->vlan_devices_arrays[pidx]
 				       [vlan_id / VLAN_GROUP_ARRAY_PART_LEN];
-	array[vlan_id % VLAN_GROUP_ARRAY_PART_LEN] = dev;
+	rcu_assign_pointer(array[vlan_id % VLAN_GROUP_ARRAY_PART_LEN], dev);
 }
 
 /* Must be invoked with rcu_read_lock or with RTNL. */
-- 
2.53.0

