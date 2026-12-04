Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387698;
	b=HUwm+2OUBMt+jVjK/IAHysKD+jFzZZT8eLffTNfaZ/nuucsXT6ToDbyQ2M56MleWNTRt
	 RAXKhpmpoDWdpjHLOZLMvp/gxHHt1VXk2b0V0nnBpyM466ZbOFr0gPORVLQMPUpu0Em+S
	 mjUInlKtV2M8vxtF1gL6xpoSPaHez6o4dlLF1yYqUB94GqsnHdsq3z6r7/1c78pK36Di+
	 ad9xj4rhNGmtEt53UBrOn+Bgv0SA11VPhzhKgt16Y4PGXaOEiaPK23/8P/Rcpn0NvEqwH
	 2gVbzduHl+5j/ogNWyYUo3l/1YG7JYewqqz3Xeu/cJ2pU5NMbw009mPeOK93BYlJqwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387698;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2l3ajOqZvsEJp/KxEiCV4esRvrdDW5fVc7fUSYF6lYM=;
	b=uuPPKZUyWkpcLUuJw0clDKlA7uW5ANQrP0A9zKQGvFgU2sbPAVKXHDYx7DIA4uUvb0Qx
	 i4RTVHFJ9l1nZUWrroGX17zgJQO/3YlQyynK3d/sPAOb8KD4rpEzG7QbjjeUQga1fbyV6
	 UZiNLh19ogWljohywW6rx9ulDBXw5KAQq+vfP1JazZVB7ZI1ScC6qNXZmtaSPXcaegYu5
	 s7erxA9BGgsLSgMol5t4Yfwu9SqeX9zXviWJyEgOroSGgrryKtSwnOYEjMRjqF/n3DEJD
	 l++3ZQZEThPQcPmzRD1KZo80Xm94D9ctdhXteGgl5OoomgLE0cYbUVl1lF7MkIUTLdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mY20NIaR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0DF606A322;
	Fri,  4 Dec 2026 12:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mY20NIaR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BCE21F000CE;
	Fri,  4 Dec 2026 12:34:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387698;
	bh=2l3ajOqZvsEJp/KxEiCV4esRvrdDW5fVc7fUSYF6lYM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mY20NIaR9P8O+XYCPzBc0nkle3Ohu/OJspqoakMnanV4qQaIeqHQQKryIA/Z9oPyP
	 pJNtZeY2lub88X8W+G9vSEZUWjysF8wUndMaZpm3PQ8kU+PwDaVP3huCc/sGsi6vV2
	 loWtJLn4Wjfkt5NLgb2pP5pNdHensnnD/roaXmts=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Willem de Bruijn <willemb@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0352/1059] ipv4: reserve one IP ID per segment for UDP GSO packets
Date: Fri,  4 Dec 2026 18:58:03 +0900
Message-ID: <20261204100653.382771836@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

[ Upstream commit 852c08d6a99149dc71c51cea125b5083f555237e ]

__ip_make_skb() reserves a single IP ID for UDP GSO packets, but GSO
assigns one IP ID per segment. Following packets then reuse these IDs,
either from inet->inet_id or from the shared generator.

Unless IP_PMTUDISC_DO/PROBE is used, DF is not set on UDP GSO packets,
so segments can be fragmented on the path and IP ID reuse can lead to
incorrect reassembly.

Reserve one IP ID per segment, using the same test as udp_send_skb().

Fixes: bec1f6f69736 ("udp: generate gso with UDP_SEGMENT")
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: Willem de Bruijn <willemb@google.com>
Reviewed-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/20260930144018.1174068-3-edumazet@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Adjusted context in one hunk because the older tree lacks the pmtudisc local, so __u8 ttl; replaces u8 pmtudisc, ttl; in the declarations. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/ip_output.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/ip_output.c b/net/ipv4/ip_output.c
index da0707f5fb8bd..588f0a96ad306 100644
--- a/net/ipv4/ip_output.c
+++ b/net/ipv4/ip_output.c
@@ -1519,6 +1519,7 @@ struct sk_buff *__ip_make_skb(struct sock *sk,
 	struct iphdr *iph;
 	__be16 df = 0;
 	__u8 ttl;
+	int segs;
 
 	skb = __skb_dequeue(queue);
 	if (!skb)
@@ -1572,7 +1573,19 @@ struct sk_buff *__ip_make_skb(struct sock *sk,
 	iph->ttl = ttl;
 	iph->protocol = sk->sk_protocol;
 	ip_copy_addrs(iph, fl4);
-	ip_select_ident(net, skb, sk);
+
+	/* UDP GSO packets are segmented later (see udp_send_skb()):
+	 * reserve one IP ID per segment.
+	 */
+	segs = 1;
+	if (cork->gso_size && sk_is_udp(sk)) {
+		int datalen = skb->len - skb_transport_offset(skb) -
+			      sizeof(struct udphdr);
+
+		if (datalen > cork->gso_size)
+			segs = DIV_ROUND_UP(datalen, cork->gso_size);
+	}
+	ip_select_ident_segs(net, skb, sk, segs);
 
 	if (opt) {
 		iph->ihl += opt->optlen >> 2;
-- 
2.53.0



