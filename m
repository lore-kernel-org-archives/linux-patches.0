Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873703;
	b=U9dueec6RaNl27rL0QKdyyz+hjai6b1sLxLqzJwD/fSwRGit+IvSlSuFjfpdA4VaT8Kh
	 EWqN16oB2TTTTqsRfnXwrZmR32F9UhCodzT7h/c3syRmk7ibjtI6TfGX2oJrpw/3c+fBf
	 dcVgb08aKPgFCbvJtwt8Bl2L0h2y3YvubliWu+qowOZTwNui1r+kkEbWrHe3LKL/34cu9
	 5zvkc3VIg84xlFLMmMUaSqz8b1R/RgHOH4MYjFrdvuTkeklWNPG9uPbki/p4NsU3hk9nc
	 2BHgQSyR5FB9NrmZAfXhatJok7EyNnKkWyVGmoddKL4iis63Iv6quOiHKTqioWP3xjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873703;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=7RFPRyrtUNGWeMsMlUvYaac0v2DmoeupkYR3nzp1tgg=;
	b=dlMBrIi0GCx7UCfCMzzY21EgcngoAtHPKGEZdIjaQDaNdxPyqZAqttzFdtdbI++SGA1E
	 ESxrx0FJgqOdnOLMF028mzGK/hd5WfrrQ7tYiU255zF2M5RqEkmSqvuLhb9F817zeMLo+
	 tDUcxmZmgMpUboFJoxEyCuCpoIB0codEYJ+VFhdEM2p1pVcXu4ckO/6IqwCYEflysvMmJ
	 VXRMZUZy0g6OH/9gdTVWn4WXd2+e+z/jXX0Dvw8LwFAyZPD7uEzL1ol0TLA0PTR++HRpo
	 B18nP0NftoqgwFRyqZC9J6Az81a1oSoy/1lqV2SV8LeJu5nt9eEPy4cgvUAOc2Q/zwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ButLtz7D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3449D60A92EA;
	Mon, 21 Dec 2026 17:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ButLtz7D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD9B41F000E7;
	Mon, 21 Dec 2026 17:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873702;
	bh=7RFPRyrtUNGWeMsMlUvYaac0v2DmoeupkYR3nzp1tgg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ButLtz7DifAHfT0Ejwqu9dmPUZHTETm4Cqtl4AA6gBCeJrXjkKKAE22JcISkLLTFg
	 l1tqQ6z/++hXnsUyn0KURH8LqPJY5XKI8oIx+vlU9ORDyp5yoj5A3E4KY1jeBtFXZK
	 +wop4knMpZ5V9POgCcr1kX9YVk+/mD3ej0vPei/kRCC7H956WhmGra8uSsX4jxkw42
	 /vjdivewiEmYi7iUREAffeO4GAhse3PoK0h9DJt2b0cXunqK445DoPzMGdgu2nXpbH
	 Sd7XTSaXckqbfyVoxoXNRqZt4pmF/ANS/nWm3KTm7opY019ucxT6jmVhzrmbqHha8x
	 iE/DcYVWXRGPQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Josef Bacik <josef@toxicpanda.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] net: skbuff: don't BUG() on a missing head_frag in skb_zerocopy()
Date: Mon, 21 Dec 2026 11:53:09 -0500
Message-ID: <20261221171316.1184659-274-sashal@kernel.org>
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

From: Josef Bacik <josef@toxicpanda.com>

[ Upstream commit 433380f5ab8f1b6bd6f10284c77c8a8031f68f6e ]

skb_zerocopy() BUG()s if @from has no head_frag and the caller passed
hlen == 0, meaning the caller didn't ask for the head to be copied and
the head can't be referenced as a page either.  The check runs before
anything is touched, and skb_zerocopy() already documents -EFAULT for
bad skb geometry.  Return that, with a DEBUG_NET_WARN_ON_ONCE() for
debug kernels.

Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Link: https://patch.msgid.link/20261007-b4-skbuff-bug-on-v2-7-b9a5f732895b@toxicpanda.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should 433380f5ab8f ("net: skbuff: don't BUG() on a missing head_frag
in skb_zerocopy()") go into v7.3.6?

Yes. In v7.3.6 the `BUG_ON` this commit removes can be hit by any user
from inside their own user namespace, through Open vSwitch, and it
brings the kernel down. The fix is a 4-line change, the patch applies
cleanly here, and it needs nothing else from its series. There is a
better follow-up, but it is only in net-next so far. It should be picked
up later through its `Fixes:` tag.

## Phase 1: Commit message

- **1.1 Subject:** `net: skbuff:`, verb "don't BUG()". It turns a
  `BUG_ON` into an error return.
- **1.2 Tags:** author Josef Bacik; SoB from Jakub Kicinski (net
  maintainer); `Link:` to v2 7/8 of "net: skbuff: replace most BUG_ON()s
  with error returns". There is no Reported-by, Fixes or Cc: stable.
  Mina Almasry gave a Reviewed-by on v1; it was not carried into the
  commit.
- **1.3 Body:** says `skb_zerocopy()` BUG()s when `!from->head_frag &&
  hlen == 0`, and that the check runs before anything is touched. The
  fix returns the already documented `-EFAULT`, plus
  `DEBUG_NET_WARN_ON_ONCE()`. The body treats the condition as a caller
  bug and does not mention that userspace can reach it.
- **1.4 Hidden fix?** Yes. It reads like hardening, but the review
  thread shows the BUG is reachable from userspace (Phase 4).

## Phase 2: The diff

- **2.1** One file, `net/core/skbuff.c`, +4/−1, in `skb_zerocopy()`.
- **2.2** Before: `BUG_ON()` crashes the kernel. After: return `-EFAULT`
  early, before any state is touched. A WARN fires only with
  `CONFIG_DEBUG_NET`; otherwise the macro compiles to
  `BUILD_BUG_ON_INVALID`.
- **2.3** Category: a user-reachable kernel crash (BUG/oops) becomes a
  clean error return.
- **2.4** Obviously correct. Both callers already handle errors:
  - nfnetlink_queue does `goto nla_put_failure`.
  - OVS does `goto out`, which drops the upcall and counts it in
    `n_lost`.

  For skbs with a `head_frag`, nothing changes.

## Phase 3: Git history

- **3.1 Blame:** the `BUG_ON` comes from af2806f8f90a (Thomas Graf,
  2013-12, v3.14). The trigger path needs `pop_eth`, added in
  91820da6ae85 (v4.12 era). Both are in this tree.
- **3.2** No `Fixes:` tag to follow.
- **3.3 Series:** this is 7/8 of Josef's BUG_ON-removal series. Sibling
  5/8 (`skb_copy_and_csum_dev`) is already in this tree as
  5fe6757584ab7. The other siblings are not, and this patch does not
  need them.
- **3.4 Author:** Josef Bacik is an established contributor, active in
  net/bpf. It went in through the netdev maintainers.
- **3.5 Dependencies:** none. `DEBUG_NET_WARN_ON_ONCE` already exists
  (`include/net/net_debug.h`) and is used 15 times in `skbuff.c` here.

## Phase 4: Mailing list

- **4.1** `b4 dig -a` finds v1 (2026-10-06, as 8/9) and v2 (2026-10-07,
  as 7/8). The applied version is v2, whose change was WARN_ON_ONCE →
  DEBUG_NET_WARN_ON_ONCE so that `panic_on_warn` systems don't panic.
- **Key finding:** the Sashiko AI review of both v1 and v2 traced a
  userspace-reachable path to the old BUG():
  1. `OVS_PACKET_CMD_EXECUTE` only needs `GENL_UNS_ADMIN_PERM`, i.e.
     CAP_NET_ADMIN in a user namespace.
  2. It allocates the packet with `__dev_alloc_skb(..., GFP_KERNEL)`, so
     the head is kmalloc'd and `head_frag` is 0.
  3. A 14-byte Ethernet frame with action `POP_ETH` leaves the skb with
     `len == 0`.
  4. A following `USERSPACE` action reaches `queue_userspace_packet()`,
     which calls `skb_zerocopy(user_skb, skb, 0, 0)` and hits the BUG().
- **Author confirmation:** Josef's follow-up "net: skbuff: let
  skb_zerocopy() copy a short skb without head_frag" (`Fixes:
  433380f5ab8f`) states: "That used to BUG(), and now the upcall fails …
  with the openvswitch module loaded any user can do this from their own
  namespace."
- **4.2 Reviewers:** Willem de Bruijn, Fernando Fernandez Mancera and
  Mina Almasry reviewed the series. No NAKs.
- **4.3** No external bug report. The bug was found by AI review, and
  the author confirmed it.
- **4.4 Follow-up:** 86cc1a8a942b1 moves the check below the small-
  payload path, so a zero-length copy returns 0 instead of `-EFAULT`. It
  is in net-next (applied 2026-11-11), not in mainline as of
  origin/master 2026-11-29, so stable cannot take it yet. It builds on
  this commit.
- **4.5 Stable list:** a lore search turned up no stable discussion of
  this patch.

## Phase 5: Code semantics

- **5.1** Function changed: `skb_zerocopy()`.
- **5.2 Callers:**
  - `nfqnl_build_packet_message()` cannot trigger it: it calls only when
    `data_len != 0`, so `hlen > 0` for `!head_frag` skbs.
  - `queue_userspace_packet()` (OVS) can trigger it.
- **5.3** I checked every step of the path above in this tree:
  - `__netdev_alloc_skb` with `__GFP_DIRECT_RECLAIM` or a small length
    goes to `__alloc_skb`, so no head_frag.
  - For an unknown ethertype, `key_extract()` resets the network header
    at offset 14.
  - `skb_eth_pop()` passes its checks and pulls to len 0.
  - The POP_ETH validation only requires Ethernet with no VLAN.
  - `output_userspace` → `ovs_dp_upcall` (portid comes from the action,
    so it is nonzero).
  - In `queue_userspace_packet`, `skb_len = 0`. `hlen = 0` on both the
    aligned and unaligned branches, because `skb_zerocopy_headlen()`
    returns `from->len`, which is 0.
- **5.4** Reachable from an unprivileged user namespace whenever the
  openvswitch module is available.
- **5.5** Part of the systematic BUG_ON cleanup in this file.

## Phase 6: This tree

- **6.1** `git describe` = v7.3.6. The `BUG_ON` is at
  `net/core/skbuff.c:3892`.
- **6.2** `git apply --check` succeeds (hunk offset −28).
- **6.3** No other fix for this is present. 1a9c180cd8435 (shared-frag
  marker in `skb_zerocopy`) is present and does not conflict.

## Phase 7: Subsystem

- **7.1** net/core, which is core networking. Only OVS users are
  exposed, but any user namespace can be.
- **7.2** Very active area; there are many recent skbuff hardening and
  fix commits.

## Phase 8: Impact

- **8.1 Who:** systems with openvswitch loaded (common on virtualization
  and cloud hosts) and unprivileged user namespaces enabled.
- **8.2 Trigger:** one crafted netlink request from a user namespace.
  Deterministic, not a race.
- **8.3 Severity:** CRITICAL. The kernel hits BUG() and oopses, so a
  local user can crash the machine.
- **8.4 Benefit vs risk:** high benefit and very low risk. The only
  behavioural change is on the input that crashes today. That input now
  returns `-EFAULT`; once the follow-up lands it will return 0.

## Phase 9: Decision

- **For:**
  - A kernel crash that unprivileged users can reach, with the
    reachability confirmed by the author.
  - A 4-line, self-contained change that applies cleanly.
  - Reviewed upstream; a sibling patch from the same series is already
    in this tree.
- **Against:** none of substance. A zero-length OVS upcall without a
  head_frag still fails with `-EFAULT` until the net-next follow-up
  reaches mainline.
- **Stable rules:**

| Rule | Result |
|---|---|
| 1. Obviously correct and tested | PASS |
| 2. Fixes a real bug | PASS |
| 3. Important (crash/DoS) | PASS |
| 4. Small and contained (+4/−1) | PASS |
| 5. No new features or APIs | PASS |
| 6. Applies to this tree | PASS |

- **Exception category:** none needed.
- **Later action:** when 86cc1a8a942b1 reaches mainline, its `Fixes:
  433380f5ab8f` tag should bring it in after this commit.

## Verification

- [Phase 1] `git show 433380f5ab8f1`: tags as listed; it is in v7.4-rc1.
- [Phase 2] Diff: one hunk in `skb_zerocopy()`, BUG_ON replaced by WARN
  plus `-EFAULT`.
- [Phase 3] `git blame`: the BUG_ON is from af2806f8f90a (2013).
  `pop_eth` comes from 91820da6ae85.
- [Phase 3] Sibling 5fe6757584ab7 is in v7.3..HEAD. Siblings 1–4, 6 and
  8 are absent and not needed.
- [Phase 4] `b4 dig -a`: v1 and v2 found. `b4 mbox` of both threads:
  Sashiko traced the OVS path in each version; Mina gave a Reviewed-by
  on v1; no NAKs.
- [Phase 4] `lei` search: Josef's follow-up with `Fixes: 433380f5ab8f`
  confirms the old behaviour was a user-triggerable BUG(). It is in
  sasha-next/net-next as 86cc1a8a942b1, not in origin/master or linux-
  next/master.
- [Phase 5] Read `ovs_packet_cmd_execute`, `__netdev_alloc_skb`,
  `key_extract`, `skb_eth_pop`, POP_ETH validation, `ovs_dp_upcall` and
  `queue_userspace_packet` in this tree. The path is valid.
- [Phase 5] nfnetlink_queue is guarded by `if (data_len)`.
- [Phase 6] `git describe` = v7.3.6; `git apply --check` succeeds;
  `DEBUG_NET_WARN_ON_ONCE` is in `include/net/net_debug.h`.
- UNVERIFIED: I did not run the OVS reproducer or build the patched
  file. The crash path is confirmed by reading the code and by the
  author's statement.

**YES**

 net/core/skbuff.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index aed6e71388ba8..27639af8f4d26 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -3919,7 +3919,10 @@ skb_zerocopy(struct sk_buff *to, struct sk_buff *from, int len, int hlen)
 	struct page *page;
 	unsigned int offset;
 
-	BUG_ON(!from->head_frag && !hlen);
+	if (unlikely(!from->head_frag && !hlen)) {
+		DEBUG_NET_WARN_ON_ONCE(1);
+		return -EFAULT;
+	}
 
 	/* dont bother with small payloads */
 	if (len <= skb_tailroom(to))
-- 
2.53.0

