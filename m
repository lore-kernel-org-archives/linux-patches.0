Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874828;
	b=vB6BQGmXN/c05tMoefZ3MHb2dX/DNdUbUujca7P5C2FlaDsWg9WbmF3zqhf/JwtPuiSn
	 n6yWgA8Qslj4T/oCHsDgLH9DRSMwOpqTxH5oT/vzJj7whtbbaznMaCygoLlplkO1MoWps
	 C8D2RD+DQ6vth9ZBGCqPspbD5as/5LY24JXW255edyd+ThZ7BhFgpGu9uaGjLLgyiEPHn
	 xjDuis78a7w2a98v5P/DxZ4iRCvsPN0oBlObPFNDzhxf3mMt6sYMP8zZ2WQ/J+vpwhnKk
	 x3dCXIIyqQskr9DMBwAtIRlkbq2maAxt6Vqfp7H1Dezgrv6LuzYOt/PfH9jb2ncXO2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874828;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=3bVfvpFxlOAS9ro0pHHTyOR/afiASN8bqcKZDirxPC0=;
	b=U3HfBRHlgQgrvjziBhLCbskeQjt9fCL8JKqLzDJHiNSQziDXtZw7U7BMDsqnEujqU9k4
	 8qQGm2BOK6GXezxJ4+5Y+kh3LJO10V/agHXc13aSdp4ze2oPN3R8c45SjBQe2amWy6PKj
	 nVOzkf1rpyy1D1zbypepDmlqsmhAPaAGf2di5SOdA1guKMPiqMC3YDCwTBq2g3EXRvn3e
	 fK+A2jj+UFDk5GlZhxBnkQKSkUGLLaKPFG6UK/2X2QBAqdPPpAKKIu/vRWiUBMSGA8fhQ
	 g89hrWoBtHOoYjQlOVeTuG9HvlI3sLBaL7rKKeH/FrR440+pu5HmUkznf/vZ02EXprg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxrICauY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 281226150A4B;
	Mon, 21 Dec 2026 17:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxrICauY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5C031F000D9;
	Mon, 21 Dec 2026 17:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874827;
	bh=3bVfvpFxlOAS9ro0pHHTyOR/afiASN8bqcKZDirxPC0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MxrICauYj40twYIHsQTTbuhvXlSJ/3Lt2VwLJDnsOaGNcgTtpy0nUEL7nmjUOyn6T
	 TV8nCC+SmxncCuD+/B/FIGdnXFgyquZdlIiscmU9BUnEkIFoMqzaHPuhmhDA5naMdF
	 TRZLubEFpvgt+eWk7+O1SXLmE3o9sgrn6m7Tj4LIbTnY09m4Gww6KSm4fD+xqvAm5j
	 JZ+XlaYqy+O8EkRFbDRJljklEV//TR8MoKkN5rSiKXuovga/XYaleiPUpdW+Q6c/GL
	 9v+pUnQvs8VWDZsBLkb2w8mgoUoCWch8VZw2KQbvimjLt5P1gZ/nj2M0Hw7Aru1Ac5
	 lPTDFOy3ejitg==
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
Subject: [PATCH AUTOSEL 7.3-6.1] net: skbuff: don't BUG() on a bad frag_list layout in skb_segment()
Date: Mon, 21 Dec 2026 12:03:18 -0500
Message-ID: <20261221171316.1184659-883-sashal@kernel.org>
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

[ Upstream commit 7b32bee7db821e6b4d92d29708c24539e2b5464f ]

skb_segment()'s frag_list walk assumes the GRO-shaped layout it expects
and BUG()s when the layout doesn't match.  Anybody who can get a
malformed GSO skb to a segmentation point gets to crash the box.  Most
recently commit d5dc1e69fd72 ("inet: frags: strip GSO state from
fragments before reassembly") fixed one that an unprivileged user could
trigger with two writes to a tap device in their own user namespace.
commit 3382a1ed7f77 ("net: fix udp gso skb_segment after pull from
frag_list") fixed another.

skb_segment() already has an error path for a bad layout: the
too-many-frags check sets -EINVAL and frees the partial segment list.
Take that path for the four layout checks, with a
DEBUG_NET_WARN_ON_ONCE() for debug kernels.  The packet gets dropped,
which is what should happen to a packet we can't segment.

The one check that runs after skb_clone() and before the clone is
linked into the segment list frees the clone itself.

Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Link: https://patch.msgid.link/20261007-b4-skbuff-bug-on-v2-2-b9a5f732895b@toxicpanda.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should 7b32bee7db821 ("net: skbuff: don't BUG() on a bad frag_list
layout in skb_segment()") go to the local 7.3.6 tree?

Yes. The four `BUG_ON()`s exist unchanged in 7.3.6, and one of them has
crashed production systems. The patch applies cleanly. Each new exit is
the error path `skb_segment()` already uses, so behaviour only changes
where the kernel used to crash.

## Phase 1: Commit message

**1.1 Subject.** Record: subsystem `net: skbuff:`; verb "don't BUG()".
It turns crash-on-bad-input into an error return, so it is a robustness
fix.

**1.2 Tags.** Record:
- Signed-off-by: Josef Bacik (author) and Jakub Kicinski (net
  maintainer, applied it).
- Link: `20261007-b4-skbuff-bug-on-v2-2-...`, i.e. patch 2/8 of v2 of
  "net: skbuff: replace most BUG_ON()s with error returns".
- No Fixes:, Reported-by:, Tested-by: or Cc: stable. Mina Almasry gave a
  Reviewed-by on v1 of this patch, but it was not carried into v2.

**1.3 Body.** Record: the frag_list walk in `skb_segment()` assumes a
GRO-shaped layout and calls BUG() when the layout doesn't match. Anyone
who can get a malformed GSO skb to a segmentation point can crash the
machine. The body cites two earlier producers of such skbs:
- d5dc1e69fd72: an unprivileged user could trigger it with two writes to
  a tap device inside their own user namespace.
- 3382a1ed7f77: UDP GSO after a pull from frag_list.

The fix sends the four layout checks to the existing `-EINVAL` error
path, and the packet is dropped.

**1.4 Hidden fix?** Record: this is hardening that removes a remotely or
locally triggerable panic. The trigger is always an upstream producer of
malformed skbs. The consequence fixed here is a crash of the whole
system.

## Phase 2: Diff

**2.1 Inventory.** Record: one file, `net/core/skbuff.c`, +21/−4, all
inside `skb_segment()`. Surgical.

**2.2 Hunk by hunk.**

| Check | Location | Before | After |
|---|---|---|---|
| `skb_headlen(list_skb) > len` | before `skb_clone()` | BUG |
`err=-EINVAL; goto err`. Nothing is allocated yet; `segs` gets
`kfree_skb_list`. |
| `i >= nfrags` | after `skb_clone()`, before the clone is linked | BUG
| `kfree_skb(nskb)`, then `goto err`. Same pattern as the existing
`pskb_trim()` failure path a few lines below. |
| `!nfrags` | SG loop | BUG | `goto err` |
| `!list_skb->head_frag` | SG loop | BUG | `goto err` |

In the SG loop, `nskb` is already linked into `segs`. The state is
identical to the existing "too many frags" `-EINVAL` path a few lines
further down, which also just does `goto err`.

**2.3 Bug class.** Record: crash/DoS (BUG on attacker- or packet-
influenced input) becomes an error return. In every case the function
bails out instead of carrying on, so no out-of-bounds access follows.

**2.4 Quality.** Record: obviously correct, minimal, and no new API. It
only takes effect where BUG would have fired. `DEBUG_NET_WARN_ON_ONCE`
means `panic_on_warn` production systems don't panic either; that was
the v1→v2 change requested by Willem de Bruijn and Fernando Fernandez
Mancera.

## Phase 3: Git history

**3.1 Blame.** Record: the checks come from 1a4cedaf6549 (2014),
9d8506cc2d7e (2013) and 13acc94eff12 (2018). All are long-standing and
present in this tree.

**3.2 Fixes: target.** N/A, there is no Fixes: tag. Both cited producer
fixes, d5dc1e69fd72 and 3382a1ed7f77, are ancestors of HEAD.

**3.3 Series.** Record: patch 2/8 of v2.
- Patch 1/8 (c7d8bc3dd511, `pskb_expand_head`) touches a different
  function. It is not a prerequisite; its absence only produces a 6-line
  offset.
- Patch 5/8 (56453199d28f) is already in 7.3.6 as 5fe6757584ab7.
- Later follow-ups are independent: e447e46ce9766 (NULL `list_skb`),
  7d02a2b237645 (KUnit tests) and c0073ae6e9d33 (comment updates). None
  carries a Fixes: tag against this commit.

**3.4 Author.** Record: Josef Bacik is a regular contributor. Jakub
Kicinski applied the series, and Willem de Bruijn (GSO expert) endorsed
the approach.

**3.5 Dependencies.** Record: none. `DEBUG_NET_WARN_ON_ONCE` exists at
`include/net/net_debug.h:152`.

## Phase 4: Mailing list

**4.1 Thread.** Record:
- `b4 dig` found v1 (2026-10-06, 9 patches) and v2 (2026-10-07, 8
  patches); the applied version is v2.
- In v1 review, Willem suggested `DEBUG_NET_WARN_ON_ONCE` so that
  `panic_on_warn` systems don't panic, and Fernando agreed.
- The one patch that was a real fix (stale bytes in
  `skb_copy_and_csum_bits()`) was split out and sent to net with Cc:
  stable. The remaining patches, this one included, went to net-next as
  hardening. That is a mild signal that the author didn't nominate this
  one for stable.
- The Sashiko AI review raised a Medium finding: a NULL `list_skb` with
  nested frag_lists can still oops. That is a separate, pre-existing gap
  with no known in-tree producer, fixed later by e447e46ce9766. It does
  not affect this patch's correctness. No NAKs.

**4.2 Reviewers.** Record: netdev, Willem, Mina Almasry and Fernando
were involved, and Jakub applied it.

**4.3 Bug reports.** Record: 679f6929a66db shows
`BUG_ON(skb_headlen(list_skb) > len)` firing on a production router
("kernel BUG at net/core/skbuff.c:4917", forwarding TCP over VXLAN with
generic XDP). 12d07c38e1b0f shows another `bpf_skb_adjust_room` path
reaching a NULL dereference in `skb_segment`. So this function's
assertions keep getting hit by new producers.

**4.4 Related.** Record: the series is a sweep; this patch stands alone.

**4.5 Stable list.** Record: `lei` found no stable discussion of this
patch.

## Phase 5: Semantics

**5.1–5.4 Callers and reachability.** Record: `skb_segment()` is called
by `tcp_gso_segment`, `udp_offload` (IPv4 and IPv6) and sctp. All check
`IS_ERR` / `IS_ERR_OR_NULL`. The path is reached from
`validate_xmit_skb` → `__skb_gso_segment` on forwarding and transmit.
Inputs come from GRO, tun/tap virtio headers and bpf. Per d5dc1e69fd72,
an unprivileged user can reach it from a user namespace.

**5.5 Similar patterns.** Record: other BUG_ONs remain in `skbuff.c`;
the rest of the series addresses them.

## Phase 6: Local tree

**6.1 Code present?** Record: `git describe` gives v7.3.6. The four
BUG_ONs are at `net/core/skbuff.c:4933`, `:4946`, `:5053` and `:5055`,
identical to upstream's pre-image.

**6.2 Apply.** Record: `git apply --check` succeeds; all three hunks
apply at a 6-line offset.

**6.3 Already applied?** Record: no, the tree has neither this fix nor
an alternative.

## Phase 7: Subsystem

Record: net/core, CORE criticality. It is actively developed, and there
have been many `skb_segment` fixes since v7.3.

## Phase 8: Impact and risk

- **Affected:** anyone who segments in software, which includes
  forwarding, tunnels, tun/tap, bpf and veth.
- **Trigger:** a malformed GSO skb from any present or future producer
  bug. Some past producers were reachable without privileges.
- **Failure mode:** kernel BUG, a full system crash. CRITICAL.
- **Risk:** very low. 21 lines, and the existing error path only runs
  where BUG would have fired.
- **Ratio:** high benefit, very low risk.

## Phase 9: Synthesis

**For:**
- Removes system-crash assertions that real systems have hit.
- The error path is already proven in the same function.
- Applies cleanly, with no dependencies.
- Patch 5/8 of the same series is already in 7.3.y.

**Against:**
- No Cc: stable; the author sent it as net-next hardening.
- The known producers are already fixed in 7.3.6.

**Stable rules:**
1. Obviously correct: PASS.
2. Real bug: PASS. A malformed packet panics the machine instead of
   being dropped.
3. Important: PASS. Crash/DoS.
4. Small: PASS. +21/−4.
5. No new features: PASS.
6. Applies: PASS.

**Exception category:** none.

## Verification

- [Phase 1] Read the upstream commit 7b32bee7db821 (`linus-next`). It is
  in v7.4-rc1 and carries no Fixes:, Cc: stable or Reported-by: tags.
- [Phase 2] Read the local `skb_segment()` and confirmed the error-path
  state for each hunk, including the existing `-EINVAL` "too many frags"
  exit.
- [Phase 3] `git blame`: checks date from 2013, 2014 and 2018.
  d5dc1e69fd72 and 3382a1ed7f77 are ancestors of HEAD. Of the series,
  only patch 5/8 (local 5fe6757584ab7) is in 7.3.y.
- [Phase 3] No upstream commit has a Fixes: tag referencing
  7b32bee7db82.
- [Phase 4] `b4 dig -a` found v1 and v2; the applied version is v2. Read
  the v1 replies (Willem, Fernando, Mina's R-b) and the v2 Sashiko
  review with its Medium finding.
- [Phase 4] Read 679f6929a66db (production BUG at this exact check) and
  12d07c38e1b0f. Both are in 7.3.6.
- [Phase 4] `lei` search of the stable list found no discussion of this
  patch.
- [Phase 5] `git grep` of the callers in tcp, udp and sctp offload: all
  handle `IS_ERR`.
- [Phase 6] `git apply --check` on v7.3.6: clean, offset 6.
  `DEBUG_NET_WARN_ON_ONCE` is defined at `include/net/net_debug.h:152`.
- UNVERIFIED: the patched file was not compile-tested. It only uses
  symbols already in the file, so I don't expect a problem.

**YES**

 net/core/skbuff.c | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index cd3e24a05d8b3..339520b5824e7 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -4967,7 +4967,11 @@ struct sk_buff *skb_segment(struct sk_buff *head_skb,
 
 		if (hsize <= 0 && i >= nfrags && skb_headlen(list_skb) &&
 		    (skb_headlen(list_skb) == len || sg)) {
-			BUG_ON(skb_headlen(list_skb) > len);
+			if (unlikely(skb_headlen(list_skb) > len)) {
+				DEBUG_NET_WARN_ON_ONCE(1);
+				err = -EINVAL;
+				goto err;
+			}
 
 			nskb = skb_clone(list_skb, GFP_ATOMIC);
 			if (unlikely(!nskb))
@@ -4980,7 +4984,12 @@ struct sk_buff *skb_segment(struct sk_buff *head_skb,
 			pos += skb_headlen(list_skb);
 
 			while (pos < offset + len) {
-				BUG_ON(i >= nfrags);
+				if (unlikely(i >= nfrags)) {
+					DEBUG_NET_WARN_ON_ONCE(1);
+					kfree_skb(nskb);
+					err = -EINVAL;
+					goto err;
+				}
 
 				size = skb_frag_size(frag);
 				if (pos + size > offset + len)
@@ -5087,9 +5096,17 @@ struct sk_buff *skb_segment(struct sk_buff *head_skb,
 				skb_shinfo(nskb)->flags |= skb_shinfo(frag_skb)->flags & SKBFL_SHARED_FRAG;
 
 				if (!skb_headlen(list_skb)) {
-					BUG_ON(!nfrags);
+					if (unlikely(!nfrags)) {
+						DEBUG_NET_WARN_ON_ONCE(1);
+						err = -EINVAL;
+						goto err;
+					}
 				} else {
-					BUG_ON(!list_skb->head_frag);
+					if (unlikely(!list_skb->head_frag)) {
+						DEBUG_NET_WARN_ON_ONCE(1);
+						err = -EINVAL;
+						goto err;
+					}
 
 					/* to make room for head_frag. */
 					i--;
-- 
2.53.0

