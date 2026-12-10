Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917813;
	b=CitW+zAnVLXKqLXCIGuAIwkAcUtnCNm44uX61WDACEkzIoGXDvllohS10OCL7IBETaei
	 OjZBqYMjDhTDPGMlt6swKuPuWAEr5/4iMOMkSV/baybSM39VRplnjyv/PkzqSIvGx0Xmt
	 5a6qo/qNH3BwO9yS7fUUPYXoVQON4aum/VTmGhUiCG39Rkuu40+TRxxw4XoeuALqsOgB7
	 MrztMtF7XQu8Krx/Rp4yhHhIaqsAy8oLwkzEkwSANcVvoIvSB5mW4qBq0xrRG+8IxaB0s
	 CodpiglLJA49DCY2s8pLbhvjPLR55UI8G2HJ6LaBE1e9Vgl6DFrUCoKrkIvhQpLLn5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917813;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mFs578/bO1vn6qj0i2UKXSvoy0YNVmqDXyK/2Bh8fNI=;
	b=sDrg6Do/aZ3DdJs7rC2p7c4dZP3L6t74L/74IAxA+RNezGvMya+D3upnpJtngn6Peg13
	 J9pet6TfAAedwlcohRmVNMbdZZYkzKtig/bnm4jR+5LATdmoB8sCQ9dgpdAD9N0hZjMOX
	 2j7oy17xmq6Ijkbr++SZXoDM58RBIaE7sRxuW3SNyZYi584ff1MYlzCZHhqq4RUljnsJQ
	 39Yxb4Lo+E+IT5wrDSQ/jdkfFK8SjBwQMOkU9tQ7BBeHRev4/6OLFbLpw+RKYiM49PkxV
	 gJd9QB6e9uB9VizcJZ5YuINdoBIL99W4rg+2HYSiutkjjHv6yTeHnhgTx8jMaSid+Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kdGJMbZY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD11606A31D;
	Thu, 10 Dec 2026 15:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kdGJMbZY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D2B41F0092B;
	Thu, 10 Dec 2026 15:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917813;
	bh=mFs578/bO1vn6qj0i2UKXSvoy0YNVmqDXyK/2Bh8fNI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kdGJMbZY78vHMIFuRCXZtqOtvUC5lYvZYf3C/7owVx8k/u9PsdgzMvsbirF+mWIpZ
	 4MsBx4Eq8/7T1MD31dqMg42w2wXSHWiYzmrCfYu2AxW9RDEw13kMX30i2xzLGFxIgb
	 gXvHazhQw46jLxGOLwxDH33I2uu3CSDPf9DtAYIc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Justin Iurman <justin.iurman@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 364/443] sctp: use skb_set_transport_header_careful() in sctp_v6_err()
Date: Thu, 10 Dec 2026 14:39:27 +0100
Message-ID: <20261210134029.771756710@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Eric Dumazet <edumazet@kernel.org>

[ Upstream commit 13391f1a8c584e7c1addaea3fd47105d92cc724c ]

skb->transport_header is a 16-bit offset from skb->head, and U16_MAX is
reserved as the "not set" value. skb_set_transport_header() silently
truncates an offset that does not fit.

sctp_v6_err() stores @offset, computed by icmpv6_notify() from the
extension headers of the packet embedded in an ICMPv6 error. Should
the value be truncated, sctp_err_lookup() would read the SCTP header
at the wrong place.

Since commit 3744b0964d52 ("ipv6: Implement limits on extension header
parsing") a single chain is bounded to IP6_MAX_EXT_HDRS_CNT headers
(24576 bytes), so this needs a large skb->data - skb->head on top of it,
for instance after several nested decapsulations, each of them possibly
pulling its own extension header chain, since @offset is relative to
the IPv6 header embedded in the ICMPv6 error. No reproducer was written,
this is hardening.

Use skb_set_transport_header_careful() and ignore the ICMPv6 error if
the offset can not be stored. Do this before changing the network
header, so that nothing has to be restored on failure.

Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct skbuff")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Link: https://patch.msgid.link/20261113124625.4010206-5-edumazet@kernel.org
Reviewed-by: Justin Iurman <justin.iurman@gmail.com>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Replaced the missing skb_set_transport_header_careful() with a 64-bit bounds check on skb_headroom(skb) + offset before calling skb_set_transport_header(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/sctp/ipv6.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/sctp/ipv6.c b/net/sctp/ipv6.c
index 0a9ec25a8e7d5..dc9f1ef9a5e1c 100644
--- a/net/sctp/ipv6.c
+++ b/net/sctp/ipv6.c
@@ -172,8 +172,12 @@ static int sctp_v6_err(struct sk_buff *skb, struct inet6_skb_parm *opt,
 	/* Fix up skb to look at the embedded net header. */
 	saveip	 = skb->network_header;
 	savesctp = skb->transport_header;
-	skb_reset_network_header(skb);
+	if (unlikely((u64)skb_headroom(skb) + offset >= U16_MAX)) {
+		__ICMP6_INC_STATS(net, __in6_dev_get(skb->dev), ICMP6_MIB_INERRORS);
+		return -EINVAL;
+	}
 	skb_set_transport_header(skb, offset);
+	skb_reset_network_header(skb);
 	sk = sctp_err_lookup(net, AF_INET6, skb, sctp_hdr(skb), &asoc, &transport);
 	/* Put back, the original pointers. */
 	skb->network_header   = saveip;
-- 
2.53.0



