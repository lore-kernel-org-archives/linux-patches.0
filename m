Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442516;
	b=BL4KWqFis+GouPXLHDCE9MJOQ4dKiYDgZLVs1zZGwgkRqLnquVZjBXnqIvqgpsGZck5Q
	 qriNxQmbr5b5ChmPIN+tPrwzNr2uISrtJqFwlQx9tf1/9GLnjQYzv7z3nOG0iiRKr6Irs
	 zItKmlPh3QJauylFzKq+19b43VdZ3c0bA25+EDkwTLSXrrp12KjIJ9d63I2B/9TQWTIaN
	 gwWiOhaMtzf8ByV9kS1Zy9PlHi5UZ2tsScZpGiceUvOOJqHjFnbkaDgcK6dQZuPdLn4go
	 OXSgxiHHNYagk3zR1nCamrJxlAXjCBe4vflkYSStGYqGP2QMoKUzSfWJBKU3YNZN+8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442516;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lir40a/8pV10R/AdL55kYrhV8GTMOurZ7uIPpl86cDs=;
	b=HDk9vef6tci+IHiBtkOH2KlVjdu5gokw+tygo/teY2mtt+NnZd8/jej32IBY82gxGzFW
	 6z6g3pcX2tuGIHliOynD/kBOIJDgcpT+BMye9BNIIa3n5zucAQ78BxccVOQ0LgVyw+q7o
	 3GXmKanXS2jsouGHmPppScTVJ7lroB23hyc484g9cUUO3FdT4DfpyxlZ4pFH9PxX2COyB
	 lpbK3YnD85XDuGD9WU/kVpZ52ON6f1uNS3GIUCX6TXPNNjbvFmbYKi2BiCSVloQG7n0pi
	 FzjIZIAt2qVyujH3ejTz5vlIxd/vea1OfQbt1AJCsnpopXtJAEE2faxc0/WMZo3k8AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p8TmFGzW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 637C3606A31D;
	Wed, 16 Dec 2026 17:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p8TmFGzW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B74341F00936;
	Wed, 16 Dec 2026 17:35:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442516;
	bh=Lir40a/8pV10R/AdL55kYrhV8GTMOurZ7uIPpl86cDs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p8TmFGzW81CvClw1wILx1DdEB/7ZEVJ1MWzT9ZvVq14OF7yKm3u9rmwnoI2IGrVZ+
	 RN6Vn8DgBW/QCs6rtnjfXSE8D0wPn0bDx6PXYTtjzsE5a8sQy3JVUbUzxw2bWWxyap
	 pxMMz6I7eNAGRLY5g9DGBS9l1Jc6abtuYmRANpKs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Zihan Xi <zihanx@nebusec.ai>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 063/631] xfrm: espintcp: select receive path by skb protocol
Date: Wed, 16 Dec 2026 15:43:59 +0100
Message-ID: <20261216145255.728989688@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
[ sashal: Adjusted the context for the existing ipv6_stub->xfrm6_rcv_encap() call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/espintcp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/xfrm/espintcp.c b/net/xfrm/espintcp.c
index a5c8d630eed53..d6fc455465552 100644
--- a/net/xfrm/espintcp.c
+++ b/net/xfrm/espintcp.c
@@ -50,7 +50,7 @@ static void handle_esp(struct sk_buff *skb, struct sock *sk)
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



