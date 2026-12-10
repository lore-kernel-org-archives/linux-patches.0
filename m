Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917746;
	b=28I+Na7YSN49khbjb6KTQ5IR4tydtk03tNu48ESVZt2slTB177kHA1k+87MumRLhulTC
	 VY1a9uyh+gSnP7DD4csIe/ui/kAuUAoDNtHVnhXnjTLj2kdSIxOw/9OsOX4xoQ/PQL93k
	 NLTIBSGJk4jGLNFULiTpkwWbLk/v7tIl64jZ9iYrrPCPpuCwHu/CRBAHyHCEjiXnd/So5
	 0e6gQu9PW8b5xaesym1lfnET03EiMFAvRXIZgLT6cHZ0mrMV1BcTaTsjhlu4zZsOgShwq
	 Vwxvx78+4PxUm7NfJTWSqjHwIkkMuKkXC4cJaNVf8D6Sj9yk5YqVmKTOA+ojbk5kO5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917746;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lR9WeSdq8b5MluPSIEsHwRdDg7eGK8QwapVnzPFvhtY=;
	b=QOY6jX/w4I98uW6ea8S+zzO3r4oD3xJMWIBjj1y54klJBZD/x4YtJ9euA1gtg5Ibnvuj
	 x/98VLVLPvsga+UUocCJdlIIINbYk+oDWBwq2Q0X6c+GLIiBbIT/Gf3ntan4xuQmxLkvy
	 DIFmKryvXZKzCeUYL4aiPjfL/dueQy13xDP+MpsjnGn/3IYs4umXB6dfL+e+F7iluXQUP
	 toUQakh+SehRVQJqNO0mMioIEvPraOQJNyjehmh5aIaoXdNoMOHLHgpr32oJC1vQINtMQ
	 t2DJDfDBl6IjN1ABRdjd5VDvw9FhHZw6hpQlxgzhOuzkhQI6RhfquvUw795SgqanHcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=muVXArxp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E86606A31D;
	Thu, 10 Dec 2026 15:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=muVXArxp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F27B61F0092B;
	Thu, 10 Dec 2026 15:49:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917746;
	bh=lR9WeSdq8b5MluPSIEsHwRdDg7eGK8QwapVnzPFvhtY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=muVXArxpJQtDdfitqtVzmMYP74tslhz25PwaYoI2OxhDmaJemY227wm0dQcFV3KIX
	 3CqiN5wqKeBWWyJp47+IVHbxNaQ509U9jc6eipkoCAmn9vTuOPTWvqeQJeJueHxihr
	 kYz5J9FGp60VXzFI+CREek51C4J+FRyNnBVaF+dU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Taesoo Kim <tsgatesv@gmail.com>,
	Cen Zhang <cenzhang@linux.microsoft.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 339/443] net: gro: invalidate frag0 after a pull
Date: Thu, 10 Dec 2026 14:39:02 +0100
Message-ID: <20261210134029.115934717@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Eric Dumazet <edumazet@kernel.org>

[ Upstream commit 98d949a15ff9d3fffaa6983223178374aab92db6 ]

Since commit bd56a29c7a4e ("net: gro: change skb_gro_network_header()"),
skb_gro_header_slow() no longer invalidates NAPI_GRO_CB(skb)->frag0
after pskb_may_pull(). skb_gro_may_pull() keeps comparing against the
frag0_len value set in skb_gro_reset_offset(), assuming that after a
slow pull, all later accesses are beyond frag0_len.

This is not true:

- udp4_gro_receive() and udp6_gro_receive() read the network header
  with skb_gro_network_header() after udp_gro_udphdr() pulled the
  UDP header.

- vxlan_gro_receive() calls skb_gro_remcsum_cleanup() at a lower
  offset after the inner handlers pulled their headers.

- skb_gro_remcsum_process() can pull beyond the inner Ethernet header
  before eth_gro_receive() reads it.

- napi_frags_skb() calls __skb_pull(skb, ETH_HLEN) after a slow pull,
  so frag0 still points to the Ethernet header.

If the pull consumed the first page fragment, __skb_pull_tail() released
it. If the head had to grow, pskb_expand_head() freed the old one.
These reads, and the 2-byte write in skb_gro_remcsum_cleanup(), then
access memory the skb no longer holds a reference on.

esp4_gro_receive(), esp6_gro_receive(), skb_gro_receive_list() and
udp_gro_receive_segment() also pull directly and never invalidated
frag0.

Add skb_gro_frag0_invalidate(), which only clears frag0_len, and call
it before each of these pulls. This is a single store in the slow path,
and frag0 stays non NULL, so skb_gro_network_header() does not need
a NULL test.

frag0 must be invalidated even if the pull fails: __pskb_pull_tail()
can return NULL after pskb_expand_head() freed the old head, for
instance if a frag_list member has to be cloned or pulled.

As frag0 is now invalidated before a pull that can fail,
gro_try_pull_from_frag0() can see an skb whose linear part does not
cover skb_gro_offset() while frag0 still points to the start of the
packet, for instance after skb_gro_remcsum_cleanup() pulled a shorter
length. Copying from frag0 would then corrupt the headers: only use
frag0 while frag0_len is not zero, and use pskb_may_pull() otherwise.
If this pull fails, for instance after a failed pskb_pull() in
esp4_gro_receive(), do not hold the packet: later GRO lookups and
gro_complete() handlers expect its headers in the linear part.

This was found by Taesoo Kim and Cen Zhang, using LLM assisted code
analysis, and confirmed with reproducers.

Fixes: bd56a29c7a4e ("net: gro: change skb_gro_network_header()")
Fixes: 9fd1ff5d2ac7 ("udp: Support UDP fraglist GRO/GSO.")
Cc: stable@vger.kernel.org
Reported-by: Taesoo Kim <tsgatesv@gmail.com>
Reported-by: Cen Zhang <cenzhang@linux.microsoft.com>
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Link: https://patch.msgid.link/20261104151042.1157782-3-edumazet@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Folded the upstream wrapper’s fallback logic into the existing gro_pull_from_frag0() helper. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/gro.h       |  6 +++++-
 net/core/gro.c          | 24 ++++++++++++++++--------
 net/ipv4/esp4_offload.c |  1 +
 net/ipv4/udp_offload.c  |  1 +
 net/ipv6/esp6_offload.c |  1 +
 5 files changed, 24 insertions(+), 9 deletions(-)

diff --git a/include/net/gro.h b/include/net/gro.h
index 09919434b0ca8..7cb17a3031c43 100644
--- a/include/net/gro.h
+++ b/include/net/gro.h
@@ -144,6 +144,10 @@ static inline int skb_gro_header_hard(struct sk_buff *skb, unsigned int hlen)
 	return NAPI_GRO_CB(skb)->frag0_len < hlen;
 }
 
+/* A pull can release the page fragment frag0 points to, or reallocate
+ * skb->head, even if it fails. Call this before the pull, to make sure later
+ * skb_gro_header() and skb_gro_network_header() calls no longer use frag0.
+ */
 static inline void skb_gro_frag0_invalidate(struct sk_buff *skb)
 {
 	NAPI_GRO_CB(skb)->frag0 = NULL;
@@ -153,10 +157,10 @@ static inline void skb_gro_frag0_invalidate(struct sk_buff *skb)
 static inline void *skb_gro_header_slow(struct sk_buff *skb, unsigned int hlen,
 					unsigned int offset)
 {
+	skb_gro_frag0_invalidate(skb);
 	if (!pskb_may_pull(skb, hlen))
 		return NULL;
 
-	skb_gro_frag0_invalidate(skb);
 	return skb->data + offset;
 }
 
diff --git a/net/core/gro.c b/net/core/gro.c
index c5656fe528aa2..7c1a66e1dbfea 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -487,9 +487,17 @@ static inline void skb_gro_reset_offset(struct sk_buff *skb, u32 nhoff)
 	}
 }
 
-static void gro_pull_from_frag0(struct sk_buff *skb, int grow)
+static bool gro_pull_from_frag0(struct sk_buff *skb, unsigned int hlen)
 {
 	struct skb_shared_info *pinfo = skb_shinfo(skb);
+	int grow = hlen - skb_headlen(skb);
+
+	if (grow <= 0)
+		return true;
+
+	/* frag0 can only be used if no pull happened. */
+	if (unlikely(!NAPI_GRO_CB(skb)->frag0_len))
+		return pskb_may_pull(skb, hlen);
 
 	DEBUG_NET_WARN_ON_ONCE(skb->end - skb->tail < grow);
 
@@ -506,6 +514,7 @@ static void gro_pull_from_frag0(struct sk_buff *skb, int grow)
 		memmove(pinfo->frags, pinfo->frags + 1,
 			--pinfo->nr_frags * sizeof(pinfo->frags[0]));
 	}
+	return true;
 }
 
 static void gro_flush_oldest(struct napi_struct *napi, struct list_head *head)
@@ -537,7 +546,6 @@ static enum gro_result dev_gro_receive(struct napi_struct *napi, struct sk_buff
 	struct sk_buff *pp = NULL;
 	enum gro_result ret;
 	int same_flow;
-	int grow;
 
 	if (netif_elide_gro(skb->dev))
 		goto normal;
@@ -608,6 +616,10 @@ static enum gro_result dev_gro_receive(struct napi_struct *napi, struct sk_buff
 	if (NAPI_GRO_CB(skb)->flush)
 		goto normal;
 
+	/* A held packet must have its headers in the linear part. */
+	if (unlikely(!gro_pull_from_frag0(skb, skb_gro_offset(skb))))
+		goto normal;
+
 	if (unlikely(gro_list->count >= MAX_GRO_SKBS))
 		gro_flush_oldest(napi, &gro_list->list);
 	else
@@ -619,11 +631,6 @@ static enum gro_result dev_gro_receive(struct napi_struct *napi, struct sk_buff
 		skb_shinfo(skb)->gso_size = skb_gro_len(skb);
 	list_add(&skb->list, &gro_list->list);
 	ret = GRO_HELD;
-
-pull:
-	grow = skb_gro_offset(skb) - skb_headlen(skb);
-	if (grow > 0)
-		gro_pull_from_frag0(skb, grow);
 ok:
 	if (gro_list->count) {
 		if (!test_bit(bucket, &napi->gro_bitmask))
@@ -636,7 +643,8 @@ static enum gro_result dev_gro_receive(struct napi_struct *napi, struct sk_buff
 
 normal:
 	ret = GRO_NORMAL;
-	goto pull;
+	gro_pull_from_frag0(skb, skb_gro_offset(skb));
+	goto ok;
 }
 
 struct packet_offload *gro_find_receive_by_type(__be16 type)
diff --git a/net/ipv4/esp4_offload.c b/net/ipv4/esp4_offload.c
index 12b59cc97125e..c58c1b460ea36 100644
--- a/net/ipv4/esp4_offload.c
+++ b/net/ipv4/esp4_offload.c
@@ -35,6 +35,7 @@ static struct sk_buff *esp4_gro_receive(struct list_head *head,
 	__be32 seq;
 	__be32 spi;
 
+	skb_gro_frag0_invalidate(skb);
 	if (!pskb_pull(skb, offset))
 		return NULL;
 
diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index cf4f686d2fc3e..0197156ca406e 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -595,6 +595,7 @@ static struct sk_buff *udp_gro_receive_segment(struct list_head *head,
 			pp = p;
 		} else {
 			if (NAPI_GRO_CB(skb)->is_flist) {
+				skb_gro_frag0_invalidate(skb);
 				if (!pskb_may_pull(skb, skb_gro_offset(skb))) {
 					NAPI_GRO_CB(skb)->flush = 1;
 					return NULL;
diff --git a/net/ipv6/esp6_offload.c b/net/ipv6/esp6_offload.c
index ad26b4d539b38..467490739bc3c 100644
--- a/net/ipv6/esp6_offload.c
+++ b/net/ipv6/esp6_offload.c
@@ -58,6 +58,7 @@ static struct sk_buff *esp6_gro_receive(struct list_head *head,
 	int nhoff;
 	int err;
 
+	skb_gro_frag0_invalidate(skb);
 	if (!pskb_pull(skb, offset))
 		return NULL;
 
-- 
2.53.0



