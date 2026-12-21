Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869935;
	b=qmG2HX6Unk2bJhNfwOh5a+ZMa12b2rhMCXg9ApphQArqZyw2hLMffBVQ2wrhC/p7+e82
	 MeYsjYINGt96Q0wDyhNPx7Ra9zQCaFNN+3pYviZIc/dWoVZcBtvB4wYb3a3ftDq+YPqVR
	 VXOu6Sf/m6TAztAusWgbkDtoQAGoGadN0+u3r5nafg/TQXtV/4QKB2avG//2Mg5JlCMCB
	 CozKtHuZUsMc67/o9cwVJQf5eByuZuB3bh3D/SsNtxlCuEKFVDN1Uv0fMr1MyQ1TLwHLh
	 Ok6+E7PTR2XkO+fV/f47VgX8APizpD4EliOnjRGlJ8nS37OXX/Yx6fUQbAnzZQHM+Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869935;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z4LoLPrBwW/iIpl4aUYrXMobejK93vDAH97MT9BWyyQ=;
	b=1W5L06V25uTOcvgrz7zxKicIEuzmqD/umu7Bq0vpBqwze6U/AhrJfOIWvbgwtXVSzPhC
	 3lEykON71a1K+oenpRnHA6VV07OVQE7BsnNAl+ic91hAaU2ID+Ti8a+uO+gyvIz68Bx/E
	 NCzyUZaPUK4j2FuUazr9TDWBd2q9wf/w2R/VgsqP27gm0uIu46umxEi/X/d0u4LJ00uYs
	 lWrVQFd4UtLWzGCdRhT0QMYN8+gE66IOOeL+ncOQeSS405JDSzwIZunDxrP1N1HBifNdN
	 c6qT8DGLY/BA4VVDX7z5wbtYFmoOXs+PmCWbI8pkXbYsBf28FzAoPLXgUTGnBdosXQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ah51Psp9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AA5606A333;
	Mon, 21 Dec 2026 16:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ah51Psp9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C0231F000D9;
	Mon, 21 Dec 2026 16:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869934;
	bh=Z4LoLPrBwW/iIpl4aUYrXMobejK93vDAH97MT9BWyyQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ah51Psp9NdTxFvnRfw7fLpGmzokmmiAqntpiSO1tkHgAsWPNY4Acab5yJZaCZSdHW
	 zaa0MFdC6WkhJN3CpIS4k4UXUxMT155uWcfp0WzedyEEsTc4ll2CTIaRstLtEZ8MTm
	 wql8TBCmHGADMmXFDkjZ2W3Y2DTT1lr+5kiXeSz8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 236/336] net: gso: count the SCTP header of encapsulated SCTP GSO packets
Date: Mon, 21 Dec 2026 16:52:57 +0100
Message-ID: <20261221155108.860070751@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Julius Bairaktaris <julius@bairaktaris.de>

[ Upstream commit e5058a30a2464eb3a06fb4a3623b373427058f69 ]

skb_gso_transport_seglen() adds the SCTP common header for an SCTP GSO
packet only in its unencapsulated branch. SCTP over UDP (RFC 6951)
sends its GSO packets encapsulated: sctp_v4_xmit() and sctp_v6_xmit()
add SKB_GSO_UDP_TUNNEL_CSUM and set skb->encapsulation and the inner
transport header at the SCTP header. The encapsulated branch then
counts only the outer UDP header, and skb_gso_size_check() adds the
length of each frag_list member, which holds the chunks of one segment:
every segment is counted 12 bytes short. The MTU checks of ip_forward(),
ip6_forward(), ip_finish_output_gso() and ip6_finish_output_gso() then
let segments that exceed the MTU by up to 12 bytes leave whole.

Add the SCTP header in the encapsulated branch as well.

An SCTP association over UDP with a 1500-byte path MTU, forwarded by a
router whose egress has a 1496-byte MTU (QEMU, network namespaces): on
net the router hands the egress 20 (IPv4) and 28 (IPv6) GSO packets
with segments of up to 1500 bytes, in each of 2 runs; with this change
none, and it counts the packets it refuses in FragFails and
Ip6InTooBigErrors (5 runs, one with KASAN).

The missing case was pointed out by the Sashiko review of the inner
UDP header fix.

Fixes: 600af7fd809a ("sctp: support for sending packet over udp4 sock")
Fixes: 259db53ba593 ("sctp: support for sending packet over udp6 sock")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Link: https://patch.msgid.link/ff8be6c888c6a45940d53ea4cd241583abeefe60.1796548830.git.julius@bairaktaris.de
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/gso.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/core/gso.c b/net/core/gso.c
index 1d573f2f73386..13c525f4b3b2f 100644
--- a/net/core/gso.c
+++ b/net/core/gso.c
@@ -154,6 +154,8 @@ static unsigned int skb_gso_transport_seglen(const struct sk_buff *skb)
 			thlen += inner_tcp_hdrlen(skb);
 		else if (shinfo->gso_type & SKB_GSO_UDP_L4)
 			thlen += sizeof(struct udphdr);
+		else if (unlikely(skb_is_gso_sctp(skb)))
+			thlen += sizeof(struct sctphdr);
 	} else if (likely(shinfo->gso_type & (SKB_GSO_TCPV4 | SKB_GSO_TCPV6))) {
 		thlen = tcp_hdrlen(skb);
 	} else if (unlikely(skb_is_gso_sctp(skb))) {
-- 
2.53.0



