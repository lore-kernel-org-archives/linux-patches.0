Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444321;
	b=B7J7krdeNN8Q9ReTnhCdh8IqRvTHeqkE0eWbTggFkp8OVM1q7iTvXPIy0ZLUSBqe66X0
	 26yuYo7IcAgbSamqbJRKVN6PYzAb3M16MWGpLqTtTdCni3bgKfF6ebDnRYN7BMGsIoAYZ
	 PPy0TbOSpVmLvpJY4rLtT8i2xcrTpwA69ZEhpu/teg1E37n1eg9jSOXC4qEf1q78xfiQz
	 vnvvj3KrIYF4qaTGoIJnTE4xr2CXg342LRFtSgcF3mvE8J08XkbZtt6adkpfnI+TM70od
	 KCyMwnL2wRB4jbkUEytCqRTJYbBkr2mnZmpUuzukBuAyufMzfrTw5vHXH5QDXRO2JdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444321;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FU74XcNKIfjIC8G29uUCgX0n16TGIfX5dQNrWtwgNTk=;
	b=fmeHdzUsazJ+cJJzAvln/ckTV+i9U+n5lxRtJjhm9by/baXW0XKJ5ylb6ICie88AzDZw
	 l/WIY5lNPDEb0Uew3a4kDEeh5YZYWg8pidk3t+cksjJj1h2XiZHbNGwbYpUx/2wJz1iZq
	 dtTaWerBG9aU1y8NUpktNXyXJgik00sMcUP9yL2Y2vKUtx4am2CvTolnVScGw6aHH96ec
	 03xSx9NX6IXRa4ipzLARBSIknte6s17GepRp2GxAZ+y0curODS1hVmpF3EW1Lo7t4P2CP
	 5xP8eBXEkNSgKjENXuV1N4wgNwC/gvGAfCjfv1370/Sc7acVOXWVVDcyrp1eZTO9m6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S6eLWGGP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DED606A699;
	Wed, 16 Dec 2026 18:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S6eLWGGP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A43C1F00936;
	Wed, 16 Dec 2026 18:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444320;
	bh=FU74XcNKIfjIC8G29uUCgX0n16TGIfX5dQNrWtwgNTk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S6eLWGGPkxPvcChT866gqc0fV4BNi6uZ5/QwP3EKJuxE0jQFllx5fcmIFiDcM738m
	 SbeCjnTkUJuAU279kbZBb9lS1wZo59+tB/RumiH9fh5wa9BZPwVxBS4gckrNLEtu0T
	 d4q/1FN2DpM23LVUbv79H84LF2rqr302EFGvAIF8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Zihan Xi <zihanx@nebusec.ai>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 070/540] xfrm: espintcp: select receive path by skb protocol
Date: Wed, 16 Dec 2026 15:45:27 +0100
Message-ID: <20261216145248.055055591@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Zihan Xi <zihanx@nebusec.ai>

[ Upstream commit 2803867cf3defa294710088a4663b434e12b5e93 ]

An IPv6 socket can accept an IPv4 connection through a v4-mapped
address. Such a socket still receives IPv4 skbs, but espintcp selected
the XFRM receive path from the socket family.

Use the skb protocol when selecting the receive path so IPv4 packets are
not passed to the IPv6 XFRM parser.

Fixes: 26333c37fc28 ("xfrm: add IPv6 support for espintcp")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Signed-off-by: Zihan Xi <zihanx@nebusec.ai>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
[ sashal: Adjusted context for the existing ipv6_stub->xfrm6_rcv_encap() call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/espintcp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/xfrm/espintcp.c b/net/xfrm/espintcp.c
index d8c3d3d6be7f6..5cefcf6441c63 100644
--- a/net/xfrm/espintcp.c
+++ b/net/xfrm/espintcp.c
@@ -49,7 +49,7 @@ static void handle_esp(struct sk_buff *skb, struct sock *sk)
 	}
 	local_bh_disable();
 #if IS_ENABLED(CONFIG_IPV6)
-	if (sk->sk_family == AF_INET6)
+	if (skb->protocol == htons(ETH_P_IPV6))
 		ipv6_stub->xfrm6_rcv_encap(skb, IPPROTO_ESP, 0, TCP_ENCAP_ESPINTCP);
 	else
 #endif
-- 
2.53.0



