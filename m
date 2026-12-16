Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433878;
	b=JHUdxIm2HC84ZSNOjb3SPNKd4XGSqqQBGb6WX1UzVqUMhLCDjINq5r2BrY0ttm/y/3hT
	 yC3qu1Mgn0t0P2q/GJepsC3qMOE8N8SXVARifkCYqhwv4HUkLRTYbQf3F0RuDIwtRM1eo
	 Mr+IBqIhHruk7LMkUz4SaAwFoI4vRcrWUyH7hfi3J17zAxngUxKh6mNOdJZayrz40lc/Z
	 +4mflny/LZl4FSNd/QUgFbFTjRhHMiXFtLFEAaiuD+y9x1XG1mxoBEiGJFfJKF/ZglpBR
	 f92pIqVgoWAWqF+rci0giGNUViNBLA9+C1igGCxESivWFomIbJocjidoiGQXIfx/sOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433878;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/iPQXm3m2i6PwGhLTO/L4LKd38fSbbidGZxeRkQ4g10=;
	b=YnFkyijZghrJXoDRBPVnlWQeB4vY1xikrqFDKjZ5s1i0Bg2iNWaDLDvMyWAD1phNoQVa
	 FBCjZBaWnITpoAakT1UXJGyvySgXba367fW7JfVApzHBZgSyT8eD87i586so2GFR+WoHT
	 yylNigm7+UzDj9A/3K/5mdXmGt8KJV1AQC3raBItfqQnMC5nVU2xm5mG10wgN1WR7T7Ol
	 P/KbD4j10XIQARh0b/P5tN1H3WuLw1sHvWG+Fk65GY+hQOxppaKEI3bLFiRrmS6rQM95/
	 ibgPXCnpqEiDCUDqjCmb7DR5LBSBugYRr2CYsAN1v7LVXo2jEB0OSXBsc8PoTBQvuTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EO+jWAnE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC374606A31D;
	Wed, 16 Dec 2026 15:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EO+jWAnE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E2391F00936;
	Wed, 16 Dec 2026 15:11:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433878;
	bh=/iPQXm3m2i6PwGhLTO/L4LKd38fSbbidGZxeRkQ4g10=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EO+jWAnE6MGI2tMdpdjarW5g2UjbH/sLikN0AhEYQcW4E0ueaAHhTeaUyFFalDP1o
	 nOLU4kPU1LafpNGxYnKzwbe+D4f2bTxuPyx0zg/fM1PlG6YahQrH9CqCS2+plFinX/
	 cMsoJfPcrxmviJKVO6BKMqF50ls5lVdRH2tnJksA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0353/1124] net: make room for the tunnel header in skb_segment_list()
Date: Wed, 16 Dec 2026 15:41:34 +0100
Message-ID: <20261216145351.270583253@linuxfoundation.org>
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

From: Julius Bairaktaris <julius@bairaktaris.de>

[ Upstream commit abccf171fa8e97954e74934bde811d76a5410cbd ]

skb_segment_list() pushes each frag_list member back to the outer MAC
header and copies the tunnel headers in front of it, but never checks
that the member has the headroom. A fraglist GRO packet forwarded into
a tunnel and segmented in software then hits skb_under_panic() on IPIP,
and on VXLAN the copy writes before the member's head (KASAN:
slab-out-of-bounds write in skb_segment_list()).

Call skb_cow_head() on each member before pushing it.

Fixes: 3a1296a38d0c ("net: Support GRO/GSO fraglist chaining.")
Tested-by: Henry Martin <bsdhenrymartin@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Link: https://patch.msgid.link/c976a72586cda383b3e42486ee3d0176033b973c.1794151759.git.julius@bairaktaris.de
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skbuff.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8c5d9cb0b1827..cd3e24a05d8b3 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -4775,6 +4775,10 @@ struct sk_buff *skb_segment_list(struct sk_buff *skb,
 			}
 		}
 
+		if (!err)
+			err = skb_cow_head(nskb, offset + tnl_hlen -
+					   skb_network_offset(nskb));
+
 		if (!tail)
 			skb->next = nskb;
 		else
-- 
2.53.0



