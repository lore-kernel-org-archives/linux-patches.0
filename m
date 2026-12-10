Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915960;
	b=mGJ/QuzRLsizfqwMLOJs3xTWVuSyHX0bf8+zQa+9tICoU4Yd/zlWUsxEYX75X+GJ88mv
	 tldummYMbw/RJZASG9UuSZb3ScFYGiPbtA01bzwA+eUcOmts9GBWPBgRwAFDeEStuDwPa
	 hGGbxd8m2VGp+BsjlfaDpGfTB+YQ7rr/TcvLNS2kpeY6mzTY9ijEi54UNCxp1UKjMFcbH
	 RTVY4E+r2OfeHbQcAFmpTpWULqGP+NZDzJtk0uUAqF3i9xLbF3uwEl9m5xS8pyE1pxRmB
	 MEJmkyNOjcxgT9si/9j0s8KhQPdEvGmi+cTvOR1kuspGtI47hMNKzQzJBSM5v1xTJZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915960;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XbuzAKAjiSXRnmCl999jsgLwwRhY3OyX2W9t5ccDGu4=;
	b=wX0dZhp6IlrEgXK4UTn4M5p5rig+h9PhENHLO+NY1u40k5lolrZK4N8VXuvFVODyABOH
	 kd0jUzFyiEbGRW/AIGsCoa4AnHZy7gAGkLLsh3zbkC9DGSwt6VAj2T21rk+QG0HfsSAK/
	 6BRN6BCvwyy6KGR4hXFIVZtAWA/NvZ0KANQeSells886S47F27by9ANVFQsSaIRJ+vFfy
	 S4uLGVOik90+TYoZdoRFCb+RebixQ8Hh/q3YFvCMf+QPHw5rmClw1gWbmO50AXvuWjYYw
	 36rThhtq/ikBR2fmMQRC8Zc3OursoPD7Jh35Cszpdc4TBqaQlpAB8PG4JyM/TKa6JdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="HM4X/SCR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E46606A327;
	Thu, 10 Dec 2026 15:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HM4X/SCR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 750861F0092B;
	Thu, 10 Dec 2026 15:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915960;
	bh=XbuzAKAjiSXRnmCl999jsgLwwRhY3OyX2W9t5ccDGu4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HM4X/SCRrwpU++WrWAKJKTMtLeVlaHahoxErQQ6IHS+/tK4c5yP700OajEqBiSBEm
	 hhny6XcExMVDMK3RUXPQBbvdWbOdj9eQmy0EjPpggvAB9Cy12uOXun/JBx0xVJejcp
	 knC7BrjsSPtsXOZKn9FkXM98u3qPC4wnjRZxi9ig=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ryan Prinz <rc4d5a@protonmail.com>,
	Alexander Aring <aahringo@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 186/502] ieee802154: 6lowpan: validate fragment offset against datagram size
Date: Thu, 10 Dec 2026 14:35:34 +0100
Message-ID: <20261210134028.134031827@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Ryan Prinz <rc4d5a@protonmail.com>

[ Upstream commit 9e16b3557ceded4a21ceee30ab8d39cefed3ee6b ]

A 6LoWPAN fragment carries the datagram's total size (d_size) and its
own offset within it. lowpan_frag_queue() never checks that the
offset, or offset plus length, fits inside d_size, and never rejects
an empty fragment.

A datagram is considered complete once enough bytes have been counted
(fq->q.meat) toward d_size, regardless of whether those bytes actually
form a contiguous range. So an out-of-range or empty fragment's length
still counts toward completion, even though it doesn't belong anywhere
in the datagram.

IPv6's ip6_frag_queue() already bounds each fragment's end against
IPV6_MAXPLEN and rejects zero-length fragments; 6LoWPAN had no
equivalent checks.

Fixed by rejecting any fragment that is empty, or whose offset (or
offset + length) exceeds d_size.

Fixes: 7240cdec60b1 ("6lowpan: handling 6lowpan fragmentation via inet_frag api")
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
Acked-by: Alexander Aring <aahringo@redhat.com>
Link: https://patch.msgid.link/20261124074531.1701179-1-rc4d5a@protonmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ieee802154/6lowpan/reassembly.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ieee802154/6lowpan/reassembly.c b/net/ieee802154/6lowpan/reassembly.c
index ea5dbcc300b15..3d1a0fd6e314a 100644
--- a/net/ieee802154/6lowpan/reassembly.c
+++ b/net/ieee802154/6lowpan/reassembly.c
@@ -103,6 +103,9 @@ static int lowpan_frag_queue(struct lowpan_frag_queue *fq,
 	offset = lowpan_802154_cb(skb)->d_offset << 3;
 	end = lowpan_802154_cb(skb)->d_size;
 
+	if (!skb->len || offset > end || skb->len > end - offset)
+		goto err;
+
 	/* Is this the final fragment? */
 	if (offset + skb->len == end) {
 		/* If we already have some bits beyond end
-- 
2.53.0



