Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869932;
	b=qzDTQDpq5kheAIFvqItLdeU3NvUbwyCY5MUtFYU+WmYVFCbJA+mxKybuUhNSgLw4uxn8
	 jFjnengJ5w3exeIYcFqeomQ/tlD4cAws9d9x3BoZYBVj9sHvTr8Q9DVpUbD2vzeeaZGGS
	 Y/gYWQH/J1p7FvwnynwFBhMnCxu+RnCGX0h4gqF1rnYP6Y9waWw3+3GfDB2jas1UjdJGf
	 rAT0C7ALxBe9FA8hgShBbwqOzxN92XVfP1qE7btNk6lMYbg2NJ3Spiv3KFMFh+QHFv1Mj
	 Tuebha20S1Z+UKk/h/tjuAuy9Ne4LYlqb18ZE0fyoWmU6HtvcOizfDFuaDfVJoh8d8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869932;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=757HVvck55muw9CvCKQD0tIAt96RPfzD6oA3YP+07rY=;
	b=qsQYtdjCPTxoU5FFMYqHTbCRBcITgwxuIs2Ofg2WLz0DMiE+T/udn/9ELsMFVuuwFoZR
	 sOv15YUVP0cxs3OSK3pssTpOPPbsk/45NLi2gXofwWjTTu1BqlAT82GkPOqQtPIHUYS7K
	 7LaUn3sF1FdUS0ZdboUW3bVo4ccqzQpBqcKE0izs5mZ5nHhtlJPDni0DUWN9ej2XhBy+L
	 tRN5glqqfwPmoLdRjAQg/lYusf+HLHSiOH8hGjVuXTPfzdOFzmyQ4jxK56LWvLzLVYhZ7
	 E4xhSvqH9KZuUsjFUs/k51soLNXGi/pS+9xs/W10fGr6hrWAVMoMFH3Xu0En6RIySXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N8KYDx6L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49784606A31A;
	Mon, 21 Dec 2026 16:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N8KYDx6L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC2501F000D9;
	Mon, 21 Dec 2026 16:18:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869932;
	bh=757HVvck55muw9CvCKQD0tIAt96RPfzD6oA3YP+07rY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N8KYDx6LeeGuo6DxdrM35V+Ay8FGahtt8EttfGmON88p3EsAm84r60NLyWg27BQYg
	 BwLJ1ZV+EBHdP1TO430VbyQYGeWr41ycS4LJCH/wzC9qfs7KcNmTx7CyurOXDXivvR
	 GTdt00i8I1FjWIOPAK6ybL0XGEAjF6J9lOlxAZq0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Horman <horms@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 235/336] net: gso: count the inner UDP header of encapsulated UDP GSO packets
Date: Mon, 21 Dec 2026 16:52:56 +0100
Message-ID: <20261221155108.837178390@linuxfoundation.org>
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



