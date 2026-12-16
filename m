Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441993;
	b=uOW0gDg8Y39OMmL5PGSyBUCOQpcOG6R+pw7iYdEZIXVRbCRxFc4B8hlKgEdKfLQaDaLH
	 gkk5Rk/3rp9DqHtSU+fApDz6ahK6soiIZpDT1WPIWNWNuBLE2Ld0EVUfaHMmyPHEvKILK
	 RlXHPEBd0YjZyuoeIEE/QBPIMixnIn6u3a9+DPWqNIDYWKROVUwdPmFpkQ3HBbcKHeV/K
	 rnIJnG5tiQKS1CfeI1u6SQHTVSHXGQ0QYHv6OfxQf5/jwLtwmGcYS7TeVL1zi8rPzD9bn
	 yymIXtaydKSDn4/Qi8Zjx7rWd9syOo2B61+Bj9wLDw81jTKv1Z4xu3GtAC5CvlZVVow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441993;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=c5jJqz+akwgY8/edWnwAuIw7rF83yTLaoi/ZsyFHaXc=;
	b=EaAiAHdcAPnG/T+2dR1dApH9YbOuUpLQQrTV2vf3aDHAqfRv9tS4qdceAF24RQA8OAz8
	 5cZIAcnwUTmIY+qfEjqfs9adR2KGVBpQtzAH8+zewhKS8MHCnukI+OVaiJZ2vAa6zEZNt
	 WjUFb1Zc7/ahVokFvLvf9iCgcy+ZIm0Wgq21HoN8zbEDP+rsY5nDi+JscoVCNSwwgO916
	 nHSsGVIm+pF95ABIxh01pqDUSuVXPlFy7RhDelEIoIavf/ZZarZTKU/TCSevr7n69t3uV
	 fqEzx4iCQkXD+temW8j7jlWwn03mZNx994zw9ATn77L+Re6EGgSn6dRVCJ3OHeD9lNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Sb+bYfyF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D370606A334;
	Wed, 16 Dec 2026 17:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Sb+bYfyF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF2451F00936;
	Wed, 16 Dec 2026 17:26:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441993;
	bh=c5jJqz+akwgY8/edWnwAuIw7rF83yTLaoi/ZsyFHaXc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Sb+bYfyF9msfmPzIb60cUI67IKlgjyM9ZjP1yvn3RPJlsD+wIuUiCu8O9FphPuoOm
	 +0xiPinvsx41XfXOqfltpWzIXeo86wHlTfmLjA4vRbGodFKkXOlkPEnjQZwW6eY+3X
	 Mi2sqsGUmpVDdcfItv4Bg3UQpitBcYHqtxW7Dnts=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Petr Oros <poros@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jason Xing <kerneljasonxing@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.12 621/747] net: reset the mac header in __dev_direct_xmit()
Date: Wed, 16 Dec 2026 15:51:31 +0100
Message-ID: <20261216145322.299630979@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jason Xing <kerneljasonxing@gmail.com>

commit 748d6366ed6bd93dd4e5d0023b285ecf056e9d04 upstream.

Compared to __dev_queue_xmit(), __dev_direct_xmit() is the only open
gate for skbs whose mac_header might not be initialized. A few months
ago commit c2707480cfbf ("net/packet: reset the MAC header on the
packet-socket transmit path") solves the case where AF_PACKET skb can
miss resetting mac header if a few conditions in packet_parse_headers()
are not satisified and it will cause out-of-bounds access.

Similarly, Petr reported an issue about AF_XDP path where copy mode
can also trigger the uninitialized mac header problem.

In reply to Petr's patch, Eric suggested to add the reset logic in a
general layer to stop future issues like this happening instead of
dealing with scattered cases one by one[1]. So anchor the mac header in
__dev_direct_xmit() exactly as __dev_queue_xmit() does, before
validate_xmit_skb_list() so that ndo_features_check() and the vlan helpers
see it too.

For callers that already reset the header the operation is idempotent.

[1]: https://lore.kernel.org/all/CANn89i+aacS2PfaMXnimzGgbCLz-JSnqo6QyoS122Gf+kxya3w@mail.gmail.com/

Fixes: 35fcde7f8deb ("xsk: support for Tx")
Cc: stable@vger.kernel.org
Reported-by: Petr Oros <poros@redhat.com>
Closes: https://lore.kernel.org/all/20260817153957.3177627-1-poros@redhat.com/
Suggested-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Link: https://patch.msgid.link/20261201075731.36746-2-kerneljasonxing@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/core/dev.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -4672,6 +4672,8 @@ int __dev_direct_xmit(struct sk_buff *sk
 		     !netif_carrier_ok(dev)))
 		goto drop;
 
+	skb_reset_mac_header(skb);
+
 	skb = validate_xmit_skb_list(skb, dev, &again);
 	if (skb != orig_skb)
 		goto drop;


