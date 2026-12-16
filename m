Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433299;
	b=rxCVUnni0z7GDMNSUSve41buip+djLLDm0DfJYjixKesrTOmhfbTSfGN668dKnkQaz2G
	 BpTs8Ibu0WWQe29qLJBV9B31VldxPcAt+s+WO7o69fZY8dCTkm9Q+me7Z22CHWBc+wsHb
	 9mzwFiCmKiuA41WlCD+PJq7CquNu+FmVIInv8lvBMhjitZzLkJTdMXwHJgp9CtyZkgKuJ
	 3x3KUDuh5+7k14YUCYsM6+66fIEuexFXXAUGGkq01oUTw4Klox6MiZTD4dB1Axq4GilEJ
	 Sz5iNMUJ2CKKlhgUGJp2TePTDWGuRiGuDiTfsFoEbx3u46FEMut68k5hQS8EyfhzoXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433299;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6SjgQfW3YdKpS3vFAWmgUIxczfNrxJYRO0WX8uU+G98=;
	b=Kw9fZuelmJ/bNI6jJK/x/u3RHNfuUDTX6u0L5Ijn1sX0fendbg8iA6MICY9hbPGJmAIl
	 13ImhzgmYqtBAeW2++0lkVz9oiRVPGYQllD3ZuvhZI3TeEN/uW4Zew+0p6tQw5vUH+S9P
	 JUp7M+K7sQfOrrrXS1bm7ajD1+RensiWxdh4Z7Y0N0Tk7lOJ5zOxGhoGvRkw2tV6tJzyg
	 pK9pl/zzMY1lOh+Yl2yrAheGXcvz33ZEdyc+XH2eRVfCvszoHA0J7S6Ma+c9lYi55jjK7
	 jEEaZwTNRFYbxMKSKJDqSiQf6FmkKhqMp0yqpOgSHCWTTkvnKRQgKto/MTjVIDhFASg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k98Sr7D6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34610606A31D;
	Wed, 16 Dec 2026 15:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k98Sr7D6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F1171F00936;
	Wed, 16 Dec 2026 15:01:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433299;
	bh=6SjgQfW3YdKpS3vFAWmgUIxczfNrxJYRO0WX8uU+G98=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k98Sr7D6XRZNaTfTge1XshEtbaQ7NgrN+O8wBk7oINZW4UgKPZpkC3Qyq+8iN9sUI
	 CIOWmtF9BR4zhEdqt2f09g4d/f/luvtujfTzd4tPo4am5WRNIsG1To6oIdPlrlOpQ4
	 JKpBtYEXfIu9WPxTa2PMJ0JCCFBxu2nSJBVzqSQk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ryosuke Iwahashi <ryosuke@ikotaslabs.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0118/1124] netfilter: nf_conntrack_reasm: do not set transport header to fragment header
Date: Wed, 16 Dec 2026 15:37:39 +0100
Message-ID: <20261216145345.569608827@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Pablo Neira Ayuso <pablo@netfilter.org>

[ Upstream commit e048a66805d89abb1694a6cdb3353a0ec2322792 ]

nf_ct_frag6_reasm() resets the transport header to the fragment header,
this is confusing the stack in case an IPv6 extension header precedes
the fragment header.

Do not use the transport header when dealing with fragments, simply
adjust the transport header after the frag_hdr is removed on reassembly
if it was set.

Heavily based on patch by Ryosuke Iwahashi.

Reported-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
Link: https://patch.msgid.link/d648a02b8a1928708125e07b.nf-v3-ryosuke@ikotaslabs.com/
Fixes: 6aafeef03b9d ("netfilter: push reasm skb through instead of original frag skbs")
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/netfilter/nf_conntrack_reasm.c | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/net/ipv6/netfilter/nf_conntrack_reasm.c b/net/ipv6/netfilter/nf_conntrack_reasm.c
index b129cb4b385f4..e8830a5d6bb84 100644
--- a/net/ipv6/netfilter/nf_conntrack_reasm.c
+++ b/net/ipv6/netfilter/nf_conntrack_reasm.c
@@ -320,8 +320,9 @@ static int nf_ct_frag6_reasm(struct frag_queue *fq, struct sk_buff *skb,
 			     struct sk_buff *prev_tail, struct net_device *dev,
 			     int *refs)
 {
+	int payload_len, unfrag_len;
+	struct frag_hdr *fhdr;
 	void *reasm_data;
-	int payload_len;
 	u8 ecn;
 
 	inet_frag_kill(&fq->q, refs);
@@ -348,14 +349,20 @@ static int nf_ct_frag6_reasm(struct frag_queue *fq, struct sk_buff *skb,
 
 	/* We have to remove fragment header from datagram and to relocate
 	 * header in order to calculate ICV correctly. */
-	skb_network_header(skb)[fq->nhoffset] = skb_transport_header(skb)[0];
+	fhdr = (struct frag_hdr *)skb->data - 1;
+	skb_network_header(skb)[fq->nhoffset] = fhdr->nexthdr;
 	memmove(skb->head + sizeof(struct frag_hdr), skb->head,
 		(skb->data - skb->head) - sizeof(struct frag_hdr));
 	if (skb_mac_header_was_set(skb))
 		skb->mac_header += sizeof(struct frag_hdr);
 	skb->network_header += sizeof(struct frag_hdr);
 
-	skb_reset_transport_header(skb);
+	/* Adjust transport_header if it points to the memmove'd area. */
+	if (skb_transport_header_was_set(skb) &&
+	    skb_transport_header(skb) < skb->data)
+		skb->transport_header += sizeof(struct frag_hdr);
+
+	unfrag_len = -skb_network_offset(skb);
 
 	inet_frag_reasm_finish(&fq->q, skb, reasm_data, false);
 
@@ -368,8 +375,7 @@ static int nf_ct_frag6_reasm(struct frag_queue *fq, struct sk_buff *skb,
 
 	/* Yes, and fold redundant checksum back. 8) */
 	if (skb->ip_summed == CHECKSUM_COMPLETE)
-		skb->csum = csum_partial(skb_network_header(skb),
-					 skb_network_header_len(skb),
+		skb->csum = csum_partial(skb_network_header(skb), unfrag_len,
 					 skb->csum);
 
 	fq->q.rb_fragments = RB_ROOT;
@@ -452,7 +458,6 @@ find_prev_fhdr(struct sk_buff *skb, u8 *prevhdrp, int *prevhoff, int *fhoff)
 
 int nf_ct_frag6_gather(struct net *net, struct sk_buff *skb, u32 user)
 {
-	u16 savethdr = skb->transport_header;
 	u8 nexthdr = NEXTHDR_FRAGMENT;
 	int fhoff, nhoff, ret;
 	struct frag_hdr *fhdr;
@@ -481,9 +486,8 @@ int nf_ct_frag6_gather(struct net *net, struct sk_buff *skb, u32 user)
 	if (!pskb_may_pull(skb, fhoff + sizeof(*fhdr)))
 		return -ENOMEM;
 
-	skb_set_transport_header(skb, fhoff);
 	hdr = ipv6_hdr(skb);
-	fhdr = (struct frag_hdr *)skb_transport_header(skb);
+	fhdr = (struct frag_hdr *)(skb->data + fhoff);
 
 	rcu_read_lock();
 	fq = fq_find(net, fhdr->identification, user, hdr,
@@ -497,10 +501,8 @@ int nf_ct_frag6_gather(struct net *net, struct sk_buff *skb, u32 user)
 	spin_lock_bh(&fq->q.lock);
 
 	ret = nf_ct_frag6_queue(fq, skb, fhdr, nhoff, &refs);
-	if (ret == -EPROTO) {
-		skb->transport_header = savethdr;
+	if (ret == -EPROTO)
 		ret = 0;
-	}
 
 	spin_unlock_bh(&fq->q.lock);
 	rcu_read_unlock();
-- 
2.53.0



