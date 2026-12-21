Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868599;
	b=PFBIXkQhN4XsyXwBDAcqqZKsDALueij4RoIFOk4nsEOzhLyKT3Ek9NNTaIaE51jXVVUo
	 nZVllQfz74xPByc5NhHry+FVpXClOdk1YTqqgi6U/+UDlAPQM6FR3uEZFEtNmsw3jN8HF
	 MQcvFHU54lR/zjaDjgkOmXe6WGeJgVvV5Dwws9Rksj6wpXFLgauRpzjx44fTqgQ4AYR/c
	 BoXETeKSA09wMTANfQF8Sso+nw+3OniwGuh/0vPhvhWR2gWllTSlkXRU5rZKg+A0AJ12q
	 CLhaOq3Jej64ffK6RL7amL7FVxKc1UFiQ0Kegj///gtSU+8v43ZdcoS/J/M391s53BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868599;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HQoZuFQNZa9kd5E//KKnbJDMrsC6SptdvfW3d217Vlk=;
	b=n19JjBNybWHd+3Kyj37O4qQxQmwYM1gSjFZ8GdfNWlWcfuOtFoy2vYSLpVxPC+lk/30+
	 hnN/obIcpYAedxxYCC4qOi+hxgCOtjyIY/vZoDo9dW8RuZi1rBa9ED8hfU2XUXqr9abL/
	 PuxiM3/GhUxHTbj2LNQCNt5HFGtFmC+6E+h1oplZfm3xxSOdUi46SobFOHk+WsZPXFbOf
	 1l3B5tuCcQhcrJ7aV76y/kI83HgzFjAJ+oozLzPJum5EFNa1X92rUI2wdtxdwIY4Oudc2
	 JW3VppLbHeQT9nEX4KFS8DAKqMpSRU4wM6IJQYrEgRBEJWhiSYYThM/y4QcoRFvT5wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UBv3Pokv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B853606A31A;
	Mon, 21 Dec 2026 15:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UBv3Pokv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F0B91F000D9;
	Mon, 21 Dec 2026 15:56:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868599;
	bh=HQoZuFQNZa9kd5E//KKnbJDMrsC6SptdvfW3d217Vlk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UBv3PokvCMOyOd91yDs0QSpsLL/dJXOAanLYKwA7JbQUE48/CIA0RKtHfFjvOVCLJ
	 HqDPZSggmQyqhqYMlbVpSt8z581ycDbOxIwg5TN/iLFtnQQCNtJY117Bs/rEbmj6uQ
	 rIuzsiD0A69Djt9IAE0lpxxv6Xzb5fO4EQqxvoDA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Justin Iurman <justin.iurman@gmail.com>
Subject: [PATCH 7.3 060/359] ipv6: ioam6: skip inline insertion when the payload would not fit
Date: Mon, 21 Dec 2026 16:49:20 +0100
Message-ID: <20261221155107.406024699@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Sasha Levin <sashal@kernel.org>

commit d473c03dba772d3e88a4f522dea2e954adaace0a upstream.

Since commit 741d069aa488 ("net/ipv6: Drop HBH for BIG TCP on TX side")
and commit 81be30c1f5f2 ("net/ipv6: Drop HBH for BIG TCP on RX side"),
BIG TCP packets no longer start with a Hop-by-Hop header. ioam6_output()
used to skip them in inline mode because of that header. Now it inserts
the IOAM option into them, and ioam6_do_inline() stores
skb->len - sizeof(struct ipv6hdr) in the 16-bit payload_len, which wraps
for anything over 64K.

Software GSO rewrites payload_len per segment, but when the aggregate is
handed over unsegmented, as on veth, the receiver trusts the wrapped
value and trims the packet to it. With gso_max_size 185000 on a veth
pair between two namespaces and an inline IOAM route on the sender, a
64 MiB TCP transfer doesn't finish in 30 seconds and the sender keeps
retransmitting. With either setting alone it finishes right away.

Skip inline insertion when the resulting payload would not fit in
payload_len, the same way we skip packets that already have a Hop-by-Hop
header. This also covers packets just under 64K that the IOAM option
would push over.

Fixes: 741d069aa488 ("net/ipv6: Drop HBH for BIG TCP on TX side")
Fixes: 81be30c1f5f2 ("net/ipv6: Drop HBH for BIG TCP on RX side")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
Reviewed-by: Willem de Bruijn <willemb@google.com>
Reviewed-by: Justin Iurman <justin.iurman@gmail.com>
Link: https://patch.msgid.link/20261209020744.3733546-1-sashal@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv6/ioam6_iptunnel.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/net/ipv6/ioam6_iptunnel.c
+++ b/net/ipv6/ioam6_iptunnel.c
@@ -375,8 +375,12 @@ static int ioam6_output(struct net *net,
 	switch (ilwt->mode) {
 	case IOAM6_IPTUNNEL_MODE_INLINE:
 do_inline:
-		/* Direct insertion - if there is no Hop-by-Hop yet */
-		if (ipv6_hdr(skb)->nexthdr == NEXTHDR_HOP)
+		/* Direct insertion - if there is no Hop-by-Hop yet and the
+		 * payload length still fits in the IPv6 header
+		 */
+		if (ipv6_hdr(skb)->nexthdr == NEXTHDR_HOP ||
+		    skb->len - sizeof(struct ipv6hdr) +
+		    ipv6_optlen(&ilwt->tuninfo.eh) > IPV6_MAXPLEN)
 			goto out;
 
 		err = ioam6_do_inline(net, skb, &ilwt->tuninfo, dst);


