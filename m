Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869244;
	b=QQi4+6IzjYjy/snr9/UhsQc08qSRNhYY1WfTH1jHcJeh9EcwQA4/a8UtN4bZYxdoICC/
	 XtnKbnKHNtIlLwoisSJh3sJaa6eW7Qc5f0gUvyzbkUDe76ZxMM8CDtyP4YOG2ZTQQLfyr
	 OFL7FRUAu13OIFmfKx+Tj43ofL8HtqyLlDvDrcrxe5764B5ljXVC6AEW/SiqEXK8shZwD
	 GrBDzpjOpIl0eaORKOAFiymodkLWh8F18LyIcdjFQo0rPQVATerPGasVzFD46SL3vPkaG
	 2LdokQhkXio0Br+XvLaiSn3CwPg9iiqS3jiQaSrVrfn4vs8GQH6/P/uwzG+FzV5nezw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869244;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hTSOHMa6NDhdNmAqJjnDVn796s3m4LOOu6m5qR9m9dQ=;
	b=fQA3S5umykNOo65p/OIfzUuQ5lunBZL7RgQG9wDj3n41UR/en59klNgpsdfLlqOyhmD6
	 y3nRh688ETQfdK7uq5QveGyAKM8lS3uQzI5Hth/p2UguVJdbKyeW9js66KEbGjodW9ceU
	 oFmdXH4VEyMcHWD7pF2+/o9cQF156MNL3PVP43WRcyWMpvfC2Iq15JkCFDF41oUHrNVvQ
	 0Q3pxvqtlU4zxfH1rge/TXb2olvKIN784GP/H6KuYid5ScdYxiVZ/PCy5xosn18VU6dJ3
	 +74YiPWrC7kWwpCToBnR6pYOUNGJy8lNyFbu+qZlgFAIFH8ZWdrOnb1jLvQ64SKPu6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LriGibo1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB295606A31A;
	Mon, 21 Dec 2026 16:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LriGibo1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37FE41F000D9;
	Mon, 21 Dec 2026 16:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869244;
	bh=hTSOHMa6NDhdNmAqJjnDVn796s3m4LOOu6m5qR9m9dQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LriGibo12qFBmJOCLZwQh+YEibitsVtc1GbdasGtncYMAe7uvNpy6lCvdGa/Jrvo9
	 izA+/zoCm47Rvz0Ly66jGhzkAAwq+boVyEwErkWbl1WVvzVLZsLJ4JjilUzmVmUFY/
	 sr8uLMwUU18+TTPvfoYSqtn1wNa6oi2/A4bvVOO4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Horman <horms@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 274/359] net: gso: count the inner UDP header of encapsulated UDP GSO packets
Date: Mon, 21 Dec 2026 16:52:54 +0100
Message-ID: <20261221155112.413809165@linuxfoundation.org>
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

From: Julius Bairaktaris <julius@bairaktaris.de>

[ Upstream commit ebffc248aff5ff6dd489223c6aa31cf6338ff722 ]

skb_gso_transport_seglen() adds the inner TCP header length for an
encapsulated GSO packet, but not the inner UDP header for
SKB_GSO_UDP_L4, whose gso_size covers the payload only. Every segment
of a UDP GSO packet in a UDP tunnel, built by UDP GRO behind a tunnel
socket or sent with UDP_SEGMENT over VXLAN, is counted 8 bytes short.
The MTU checks of ip_forward(), ip6_forward(), ip_finish_output_gso() and
ip6_finish_output_gso() then let segments that exceed the MTU by up to
8 bytes leave whole.

Add the inner UDP header as the unencapsulated branch does.

Fixes: ee80d1ebe5ba ("udp: add udp gso")
Reviewed-by: Simon Horman <horms@kernel.org>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Link: https://patch.msgid.link/d35328b48278de27eafce89a6bbb0172aceac8bd.1796548830.git.julius@bairaktaris.de
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/gso.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/core/gso.c b/net/core/gso.c
index e96ef63500648..1d573f2f73386 100644
--- a/net/core/gso.c
+++ b/net/core/gso.c
@@ -152,6 +152,8 @@ static unsigned int skb_gso_transport_seglen(const struct sk_buff *skb)
 
 		if (likely(shinfo->gso_type & (SKB_GSO_TCPV4 | SKB_GSO_TCPV6)))
 			thlen += inner_tcp_hdrlen(skb);
+		else if (shinfo->gso_type & SKB_GSO_UDP_L4)
+			thlen += sizeof(struct udphdr);
 	} else if (likely(shinfo->gso_type & (SKB_GSO_TCPV4 | SKB_GSO_TCPV6))) {
 		thlen = tcp_hdrlen(skb);
 	} else if (unlikely(skb_is_gso_sctp(skb))) {
-- 
2.53.0



