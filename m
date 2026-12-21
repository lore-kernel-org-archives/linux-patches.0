Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873637;
	b=1ZFF7+p3dIPBYusaabeWT8osbPahZn9W3H7CiOMXB40AHge26sNCAChG4kkbO68IBvY2
	 ETVxjGpV1v07KwvDqRc9kxWlG786MiUfKzq0YzbdranVgTRiZ0H8EVAXrYnX7omNthbXh
	 DE5rsrTvp9uIw9netXYDVKj+fOwHUa52tqqOcF1XLqTYwF3b9kfB9a1/MQAZnlPK85Gqb
	 O5XFTtZ/V8VZpM65hFkQkAfbfMGpemxjdZHEvS5NRVq3DV2zQxMo6Wmlf8/vxLhTslEbv
	 HXjrJHd41ExFMrA2wopSKRP9jn/dBvplpN5KOcFIDk8OJp5MLG+afB7IqB6vhskPTfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873637;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=bo4iq1M8FPDeJX6aFQ+4vuYY72fwOdhNNs9ERrpeB2k=;
	b=ibyvOtjSjvTdAwbskmTi7i443/OD0Vrt087TfzZuUgIL4kDQsnoQiQkAIjeyvQyO5SyC
	 HWZpCdeggSHM7IScjhwmVrgYX9/Rv6o0LwrfC2CI5TT/bRUBvoyzgnlblxRjJrR+H5SOy
	 tfu/d3SW1Wo/NMeGNtzjWdyYmDedzQvBXkAv8mi26P6vnZXLj1DnV0qE++8HBSguOkMtd
	 e76bQTfyHqeAqICCMVef3tV6uZvtqcAVhMLfBjz9GMK2eAGN00Hr1JsfelzlWCG6UxF2c
	 G2NIMnoCDFI8ARkirfwJBXuEVehYk5VXPJfSjBpdR2LnZIaauY2UAvDoQaImP9vU8FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHrzjal8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 880F3606A679;
	Mon, 21 Dec 2026 17:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHrzjal8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ACE31F000DE;
	Mon, 21 Dec 2026 17:20:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873637;
	bh=bo4iq1M8FPDeJX6aFQ+4vuYY72fwOdhNNs9ERrpeB2k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CHrzjal86mAMDPOXv78esExgG4Eoq8lqVgG/z0+V7dMBwC2oi902WWuYPrVsHeyZH
	 DG+y0Vi8UH7ehF8sLhQs+skZqmSRKM2ZPGvIUUYsxmNZshlUJFO1O0BzuTDp+wKogk
	 66FZb6AWIVDV19GUgJrtKlcnclOepPTLHo8PK8VZvmc4WOxFITOht8rh8hw9dxSgFN
	 uqWkHfTYelvAOBZ+YDklGd+ng9kni8v9Vza2KtUXRsY7rLNSVF7rnpkohVXOp2Z+5D
	 kvPodJVtwCdTn9M8Tb11DyIgy3wIb81iGKX9A7tKsi23P/tYo6g2GqY9Aabj70UxsF
	 tabX8jI1W3Lbg==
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
Subject: [PATCH AUTOSEL 7.3-6.1] net: skbuff: don't BUG() on leftover length in skb_copy_and_csum_bits()
Date: Mon, 21 Dec 2026 11:52:34 -0500
Message-ID: <20261221171316.1184659-239-sashal@kernel.org>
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

[ Upstream commit 417261779eab5e2be1cfe60e1018ba9612a410e0 ]

skb_copy_and_csum_bits() has the same check as skb_checksum(): it BUG()s
if it runs out of skb before it runs out of @len.  This one gets hit:
commit 7d63b6712538 ("icmp: guard against too small mtu") and commit
f99cd56230f5 ("net: Remove acked SYN flag from packet in the transmit
queue correctly") each fixed a crash here from icmp_glue_bits().

It can't just return, though.  Its callers copy into a buffer that is
about to go out on the wire, an ICMP error quoting the offending packet
for example, so bailing out early would send whatever was left in the
rest of that buffer.

Zero the part of the buffer we didn't fill and return 0, with a
DEBUG_NET_WARN_ON_ONCE() for debug kernels.  As with skb_checksum(), the
checksum usually won't match the data, so the receiver will usually drop
the packet, but either way it carries nothing it shouldn't.  @len is an
int, so only zero when it is positive; a negative @len from a broken
caller must not turn into a huge memset().

Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Link: https://patch.msgid.link/20261007-b4-skbuff-bug-on-v2-6-b9a5f732895b@toxicpanda.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend YES for the local v7.3.6 tree. The patch is a 7-line
hardening change: a BUG() that crashed the machine becomes a safe
fallback. Patch 5 of the same series, the one it depends on, is already
in this tree.

## Phase 1: Commit message
- **1.1 Record:** net: skbuff. Action: "don't BUG()". It replaces
  `BUG_ON(len)` at the end of `skb_copy_and_csum_bits()` with a zero-
  fill and `return 0`.
- **1.2 Record:** Tags: SoB Josef Bacik, Link to `20261007-b4-skbuff-
  bug-on-v2-6-...` (net-next v2 6/8), SoB Jakub Kicinski. There is no
  Reported-by, Tested-by, Reviewed-by, Fixes: or Cc: stable.
- **1.3 Record:** The BUG() fires when the skb ends before `@len` does.
  The message cites two earlier real crashes here from
  `icmp_glue_bits()`: 7d63b6712538 (v6.3) and f99cd56230f5 (v6.7).
  Returning early would leave stale bytes in a buffer headed for the
  wire, so the patch zeroes the rest first. It zeroes only when `len >
  0`, so a negative length can't turn into a huge memset.
- **1.4 Record:** This is hardening against a crash with a history of
  being hit. It does not fix a newly reported bug.

## Phase 2: Diff
- **2.1 Record:** One file, `net/core/skbuff.c`, +7/-1, all inside
  `skb_copy_and_csum_bits()`. A surgical change.
- **2.2 Record:** Before: leftover `len` causes BUG(). After:
  `DEBUG_NET_WARN_ON_ONCE()`, the unfilled tail is zeroed and the
  function returns 0. The normal path is unchanged.
- **2.3 Record:** Category: BUG_ON turned into graceful degradation.
  With the checksum forced to 0, the receiver normally drops the packet,
  and no stale memory goes out.
- **2.4 Record:** The fix is obviously correct, and the new path only
  runs where the kernel used to crash. It copies the exact pattern of
  ab9414ed70bd7, which is already in this tree. In a recursive frag_list
  call, each level zeroes its own part of the buffer. Regression risk is
  minimal.

## Phase 3: Git history
- **3.1 Record:** `BUG_ON(len)` comes from 09a626600b437d (2006) and the
  function from the initial git import, so the code is present here.
- **3.2 Record:** There is no Fixes: tag. The cited crash fixes
  7d63b6712538 and f99cd56230f5 are both in this tree.
- **3.3 Record:** This is patch 6 of 8 in "net: skbuff: replace most
  BUG_ON()s with error returns". All eight patches landed in v7.4-rc1.
  Two related patches are already in this tree: ab9414ed70bd7 (the
  stale-bytes fix, sent to net with Cc: stable, in v7.3-rc7) and
  5fe6757584ab7 (the v7.3.y backport of patch 5).
- **3.4 Record:** The author, Josef Bacik, is a regular contributor and
  the patch went in through net-next maintainer Jakub Kicinski.
- **3.5 Record:** Patch 5 says it guards the `csum_offset` store "once
  [skb_copy_and_csum_bits()] returns instead" of crashing. That makes
  patch 5 the safety prerequisite, and it is already here. Patches 1–4,
  7 and 8 touch other functions and are not needed. The candidate passes
  `git apply --check` with only a -19 line offset.

## Phase 4: Mailing list
- **4.1 Record:** `b4 dig` found the thread at
  https://patch.msgid.link/20261007-b4-skbuff-bug-
  on-v2-6-b9a5f732895b@toxicpanda.com. There were two revisions, and v2
  is the one applied. In v1→v2 the author switched to
  `DEBUG_NET_WARN_ON_ONCE()` at the request of Willem and Fernando, and
  split the stale-bytes fix out to net with Cc: stable.
- **4.2 Record:** I did not run `b4 dig -w`. The v2 thread shows no
  human Reviewed-by or Acked-by; Jakub applied it through patchwork.
- **4.3 Record:** There is no bug report. The review bots raised three
  points:
  - The unreadable-frags exit still leaves stale bytes. That is already
    fixed in this tree by ab9414ed70bd7.
  - A negative `len` was already a problem before this patch, and the
    patch does not make it worse.
  - The sunrpc caller is on the receive side. There, zero-fill plus a
    bad checksum makes `csum_partial_copy_to_xdr()` reject the data,
    which is safe.
- **4.4 Record:** The thread shows no NAKs.
- **4.5 Record:** I found no stable-specific discussion.

## Phase 5: Callers
- **5.1 Record:** The only function changed is
  `skb_copy_and_csum_bits()`.
- **5.2 Record:** It is called from `icmp_glue_bits()`, the IPv6 ICMP
  glue in `net/ipv6/icmp.c`, the fraggap path in `__ip_append_data()`
  and `__ip6_append_data()`, the non-SG path in `skb_segment()`,
  `skb_copy_and_csum_dev()` (NIC bounce buffers), `xdr_skb_read_bits()`
  in sunrpc, and `sunvnet_common.c`.
- **5.3 Record:** It calls `csum_partial_copy_nocheck()` and recurses
  into itself for frag_list skbs.
- **5.4 Record:** ICMP error generation runs in response to incoming
  packets, so the BUG() was reachable from the network. Both historical
  crashes came through that path.
- **5.5 Record:** `skb_checksum()`, `skb_crc32c()` and
  `__skb_to_sgvec()` have the same `BUG_ON(len)` (patch 4, not needed
  here).

## Phase 6: Local tree
- **6.1 Record:** This is v7.3.6, and the `BUG_ON(len)` is at
  `net/core/skbuff.c:3701`.
- **6.2 Record:** It applies cleanly, and `DEBUG_NET_WARN_ON_ONCE`
  exists in `include/net/net_debug.h`.
- **6.3 Record:** Patch 5 and the stale-bytes fix are already here, and
  nothing else touches this site.

## Phase 7: Subsystem
- **7.1 Record:** net/core, a core subsystem used by everyone.
- **7.2 Record:** The file changes often, but this function is old and
  settled.

## Phase 8: Impact and risk
- **8.1 Record:** Every networking user, mainly through the ICMP error
  path.
- **8.2 Record:** The crash needs a length miscalculation in some
  caller. It has happened twice before, and both times it was reachable
  from received packets.
- **8.3 Record:** Without the patch the result is a kernel BUG(), which
  is CRITICAL. With it, one packet goes out or is accepted with a bad
  checksum and gets dropped.
- **8.4 Record:** Benefit is medium to high: a network-reachable crash
  point with real history. Risk is very low: 7 lines, only on a path
  that used to crash, and the same zero-fill pattern is already in this
  function. It also completes the pair with patch 5, which this tree
  carries.

## Phase 9: Synthesis
**For:**
- It removes a crash point that has a record of real crashes from
  network-reachable code.
- The change is tiny and mirrors code already in the function.
- Its safety prerequisite (patch 5) and the stale-bytes fix are both in
  this tree.
- It applies cleanly and has been in mainline since v7.4-rc1.

**Against:**
- No crash is known to reach this BUG() in v7.3 today; the change is
  hardening.
- It came through net-next and has no human review tags.
- With `CONFIG_DEBUG_NET` off, a future bug here would no longer crash
  or warn.

**Stable rules checklist:**
1. Obviously correct: PASS
2. Real bug: PASS, as hardening against a crash that has really
   happened.
3. Important: PASS, it removes a kernel BUG().
4. Small: PASS, +7/-1.
5. No new feature or API: PASS
6. Applies to this tree: PASS

**Exception category:** none applies.

**Decision:** The bug's effect would be a system crash. The fix is
minimal, and it closes the set this tree already started with patch 5.

## Verification
- [Phase 1] `git show 417261779eab5`: tags as listed above; no Fixes:,
  Reported-by: or Cc: stable.
- [Phase 2] Read `skb_copy_and_csum_bits()` at HEAD (lines 3614–3703).
  The unreadable-frags exit already zero-fills (ab9414ed70bd7).
- [Phase 3] `git blame`: `BUG_ON(len)` from 09a626600b437d (2006).
- [Phase 3] `git merge-base --is-ancestor ab9414ed70bd78 v7.3`: true
  (v7.3-rc7). 5fe6757584ab7 (upstream 56453199d28f0) is in v7.3..HEAD.
- [Phase 3] 7d63b6712538 is in v6.3-rc6 and f99cd56230f5 in v6.7-rc6;
  both are in this tree.
- [Phase 3] The candidate, patch 4 and patch 5 are all ancestors of
  v7.4-rc1.
- [Phase 3] `git apply --check`: hunk succeeds with offset -19.
- [Phase 4] `b4 dig -c` / `-a` / `-m`: v1 (9 patches) → v2 (8 patches).
  I read the cover letter and both review-bot replies on patches 5 and 6
  in the saved mbox. No NAKs and no human review tags.
- [Phase 5] `git grep`: the 7 external call sites listed above. Read
  `icmp_glue_bits()`, the fraggap path in `__ip_append_data()` and the
  `skb_segment()` call.
- [Phase 6] `git describe HEAD` = v7.3.6. `DEBUG_NET_WARN_ON_ONCE` is
  defined in `include/net/net_debug.h:152/155`.
- [Phase 6] `git log --grep=skb_copy_and_csum_bits`: no other related
  fixes needed.
- UNVERIFIED: whether any v7.3 caller can still reach this BUG() today;
  no current reproducer is known.
- UNVERIFIED: I did not run `b4 dig -w`, so the exact Cc list is
  unchecked; the thread shows no human review tags.

**YES**

 net/core/skbuff.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 339520b5824e7..aed6e71388ba8 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -3721,7 +3721,13 @@ __wsum skb_copy_and_csum_bits(const struct sk_buff *skb, int offset,
 		}
 		start = end;
 	}
-	BUG_ON(len);
+	if (unlikely(len)) {
+		DEBUG_NET_WARN_ON_ONCE(1);
+		/* Don't hand the caller a buffer with stale bytes in it. */
+		if (len > 0)
+			memset(to, 0, len);
+		return 0;
+	}
 	return csum;
 }
 EXPORT_SYMBOL(skb_copy_and_csum_bits);
-- 
2.53.0

