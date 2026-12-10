Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917766;
	b=tIepG8A4nF2ZcpkG1FDYSzpK1HjMNVUphK+pLIIpYSHoNg1WcAHyLYlHXlPWm6slpOZu
	 HGrVRGYVQdNOa0Ozi8DWsQyt83GXTnQpqxkyyJM1t718s0sSo/DLkZOmWMrImXAVjPX/O
	 YHspyKM1R2pkDq0Or6MUGSLMzFIZsXGMh1/rm4Ir4wz7TU5ncxUSt+kViuiNE7XJXqlUI
	 FuGa6aSaaa9OnGRt/328DuSQ99827kECD5R7vLEwJizh3oAuF5urROFDMhJkJ2rUGXthz
	 cahHmSTCqbaiepYYxZmm3mPHGhml3FFHzy8uvf/bgYFhSFAkuoEPbSUHbeu4LP/9mjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917766;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uN8CAoVwykekJUmF30JzbFRPiokAgwZFa7+hfi1gmAA=;
	b=JjlZvZ5UbkpnMrREysiw0c8AyMplvjKYkip3Fb8ACPzu5R4LpgDXzrbmlyczxpo8S9yW
	 cwoY7Ulq5WJzxRZh6Yb6LSXor6GxKxpo7EnEEql4DsAmwF/M8LLD36wD+4e91tg7GOlRS
	 0/INI6LBQK42X04SFAPYxi7x3OzXM5zHBlVzqkGi75b2D8KC9e+ycPvO77m7F3j7HWGbZ
	 fVkdf+2SDmMx1YhxpVm1mOwmoMxjl4m+pQ84saDvt/vFIqF4SUT/Y14jB23rsIz+eXrZV
	 no/Vo8kJko53tg4SocuvRynd0lZhBkNBVVjmoUs91aYn4oZvg6k3jYIcKZg/dJsnH5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UD6nU4im;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7FCD606A31A;
	Thu, 10 Dec 2026 15:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UD6nU4im
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 006971F0092B;
	Thu, 10 Dec 2026 15:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917766;
	bh=uN8CAoVwykekJUmF30JzbFRPiokAgwZFa7+hfi1gmAA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UD6nU4imzrMhOPhEcBLnDEV5zyOJZ0WIV3rT/fOYFwNKKs2pY1qxMlF14u+wiEYck
	 YPHCZdIXH9Esxx6dvvxNARFbGPoRLzMMRdJyJJcRFN9uou02bzJIrrzk615NL3Drkz
	 OLNWEXkDcgFj+dkOBgh1g9Kr0v3pP+3Dlk7jTpeU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 345/443] bpf: Take a neighbour of the L3 master in bpf_redirect_neigh()
Date: Thu, 10 Dec 2026 14:39:08 +0100
Message-ID: <20261210134029.269090330@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit c1b5decc73149f69db0b8d28ebcea204249e3b0b ]

bpf_redirect_neigh() takes the neighbour from the route, the skb gets
the device that the program has named. They are not always the same for
IPv4, and the queue of a neighbour is purged with its own device only.

When a L3 master was named take a neighbour of that device, as IPv6
does. Its driver drops the header and routes the packet, one entry does
for all.

Fixes: ba452c9e996d ("bpf: Fix bpf_redirect_neigh helper api to support supplying nexthop")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-43-alexei.starovoitov@gmail.com
[ sashal: Retained the existing skb_dst(skb) and container_of() route lookup in place of skb_rtable(skb). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/filter.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index 08bea559f0136..8b8da8eefaa45 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -2332,7 +2332,11 @@ static int bpf_out_neigh_v4(struct net *net, struct sk_buff *skb,
 	}
 
 	rcu_read_lock();
-	if (!nh) {
+	if (!nh && netif_is_l3_master(dev)) {
+		/* The route leads to another device, this one looks it up again */
+		skb_dst_drop(skb);
+		neigh = ip_neigh_gw4(dev, htonl(INADDR_ANY));
+	} else if (!nh) {
 		struct dst_entry *dst = skb_dst(skb);
 		struct rtable *rt = container_of(dst, struct rtable, dst);
 
-- 
2.53.0



