Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869186;
	b=nbsjF7b+3bt6xlY6xDpbssb91L1GvkHJiNGgK3TfLKLO/jl836RyVHw9O42uod+egOb1
	 0ppNCLJRyB01GAFXK62MOpBd5Y6HiKnb+SV82z+fClpO0UWMOdbQJshhLlLWFwuz3M52L
	 yyCVTnz7KqddUcBLSnr6771jMwrtmYhj5oED79ngLt7dK/QpYRd3nEj8b8gqMSBpyMVof
	 7xfhA8DhBE7O4OArk4CUwQrKLxRbPy9K5m2KAwZyFoJHtvpDxnPAFOcwgBeIoFpeSTumn
	 MnczMtqBKxHeEeNjpIfKMvROXYe3UljPrEaqELaDO7jRzJ4lHGKMFpwIC0KtxA/u+4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869186;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MCddnsjnVcT6ZvdGbXoucMcISO8aPan6ANTN4KGSykk=;
	b=ZsW+vt2jsvyms4i1Y2Wfz4lQsI7eh8bxDYs/vd7qIyDisoOBrQM3VPv2xlHMXFnczMwR
	 sd+rYBvhUWQT+ah2C2b2VYYmjnRlYo7bf54ABEnjHJ639vYVHUgKM/bECLA+O3x8F3b/2
	 ifMy+wVq2R9xctdvPL+LwlOdnaFCZYzwhdZaY2glJ8p1gxkkvt09LJ7pPfbzmolrKroz3
	 mnHYXiNGNorxa8cctkHD/kWLZwL2mdsLhcHs+GzyIQnGArKgAAHzfzVofpqvjs7dYEAMH
	 BF4SKPkDMSPs8zOZZnKbW3aS6K6KlQpmrKvwTSu1spT9WuAF/Dx4loxEK1aKcWmGk2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="TO6+h/Xn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32EA4606A33A;
	Mon, 21 Dec 2026 16:06:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TO6+h/Xn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9546E1F000D9;
	Mon, 21 Dec 2026 16:06:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869186;
	bh=MCddnsjnVcT6ZvdGbXoucMcISO8aPan6ANTN4KGSykk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TO6+h/XnmcpSFv0s5V2tGWuWnkSWTscGosXxRZXsLC8Dz6e2i31bNPoM6uUQ4MkWk
	 00TYIDQwx4vFwfDwOb/cMCfl6qMKOhE/LFJc96QGC34VHkl33GBEeoeCIi0dZWW98c
	 +hCAfuzwzNk062+W9GQGC1WmnfbbbUIbeQsu/YzE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>,
	Kyuwon Cho <kyuwon.cho@skku.edu>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 269/359] macvlan: reset conntrack on broadcast delivery
Date: Mon, 21 Dec 2026 16:52:49 +0100
Message-ID: <20261221155112.295929161@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwon.cho@skku.edu>

[ Upstream commit 035e8551018552be3eb2fd78c886a0f09d24363e ]

macvlan_broadcast_one() forwards received broadcast and multicast
traffic to macvlan devices. Receive-side flooding passes a mode mask,
so bridge-mode receive clones take the same non-local path as private,
VEPA, and passthru clones. Only bridge-mode transmit flooding takes the
local __dev_forward_skb() path, which scrubs the skb.

The source-MAC receive path can also hand the original skb to
macvlan_broadcast_one(). In every non-local case, an unconfirmed
conntrack entry attached by tc act_ct can remain shared with another
delivery. Concurrent netfilter processing may then reallocate or free
conntrack extensions while another skb accesses them.

Reset conntrack state on every non-local broadcast delivery before
passing the skb to the macvlan device.

Fixes: b57dc7c13ea9 ("net/sched: Introduce action ct")
Reviewed-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Tested-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
Link: https://patch.msgid.link/179650126445.3819839.1650251654907234826@skku.edu
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/macvlan.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/macvlan.c b/drivers/net/macvlan.c
index b12fbeb7302f3..c46b1b36c523f 100644
--- a/drivers/net/macvlan.c
+++ b/drivers/net/macvlan.c
@@ -237,6 +237,7 @@ static int macvlan_broadcast_one(struct sk_buff *skb,
 	if (local)
 		return __dev_forward_skb(dev, skb);
 
+	nf_reset_ct(skb);
 	skb->dev = dev;
 	if (ether_addr_equal_64bits(eth->h_dest, dev->broadcast))
 		skb->pkt_type = PACKET_BROADCAST;
-- 
2.53.0



