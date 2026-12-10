Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911365;
	b=Qa5FhBxqSdjxsudcliPrDPqfs4MeGz6j6bnJRLmAzg8+9Q3p2gbCAqWWRNRYLZOUWhaY
	 9biL5W8G2AX5SQGJEbGykHkuEvyFeyNI9vo7Y5tNfc1ajJHEySZzvEZ1IUVPCGRCKQA/h
	 btaMjJboVTld+/PZ9875xvAbGMl3FeqxpyX1kDjgv0+n836Lg83l9rFii6JiLf+mzGyfj
	 JCnk3h9ot5+qfmQOXXyxHqlOWIjY8qn/QamP+7MoE8dZtoMNYTJ4MxriUK4BT6+K5ERrL
	 cmoXwoi251DATdpf+n2Hj+DQc2s2PY8jwXaAJAEWQy3eUqJE8+AU1L2eSZ44JVWKYGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kUNBQFd2PZzkRmsBgSN1Qdrc88+pNUSPoizAN6gSb8Y=;
	b=BCjSBL8onM64+PnOtZGC6lRdmSJzVvpQFIp3NiuwTj/5H8GiWaDbJEVBM3gz4t//ECuE
	 xzFuFqQAcMj+tr258/G8daSIcYa/Mrhj/KX4o+6upqXZgZ37bW0Tz0Wr8CObEraPUimJI
	 W9IXY74SdOk1w2GDnQ6rqw2FZ0VN8lzVPmlk32v0v6NlcwLtXRdOwneTBRjaiee+9BpI2
	 4xENjF0G6NM5GWCjgdePOOuEdy+Ly2zLujOkBTTFCnXoBEK+Lbz6cV/GxTFJIrZDD0q+H
	 QiKfhyPjDG+qe5H2vTjB93sqx1944/PjKajU5yyqlynxUOkRmShO1toLeYI5OfV+YbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=weYhnHhe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B21B606A31A;
	Thu, 10 Dec 2026 14:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=weYhnHhe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 878211F00A12;
	Thu, 10 Dec 2026 14:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911365;
	bh=kUNBQFd2PZzkRmsBgSN1Qdrc88+pNUSPoizAN6gSb8Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=weYhnHhePV7gskOU76WZtg/kc7D1BapIhpaOHgdHuy0QJNIKC5dIRdWuGdwICkuZL
	 m0ghGYhgDbxbF+EWJw1ZJ2PQNGibgxzhVzK3kFB8fV7awgM0DzVrOTKQ0W7YCfIdrt
	 Nqdk+t7hOsV7UCF/3SCjc+1WljzJ7U5zWkbh4Fxg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Maciej=20=C5=BBenczykowski?= <maze@google.com>,
	Lorenzo Colitti <lorenzo@google.com>,
	Sewook Seo <sewookseo@google.com>,
	Steffen Klassert <steffen.klassert@secunet.com>
Subject: [PATCH 7.3 439/509] xfrm: check inner family via skb_dst for small_ipv6 DF clearing
Date: Thu, 10 Dec 2026 14:39:46 +0100
Message-ID: <20261210134034.986197826@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Sewook Seo <sewookseo@google.com>

commit fdec80191ba24cfa4f6f374156efa2dab3828bc1 upstream.

Commit 6821ad877034 ("xfrm: do not set IPv4 DF flag when encapsulating
IPv6 frames <= 1280 bytes.") intended to clear the outer IPv4 DF bit in
xfrm4_tunnel_encap_add() when encapsulating inner IPv6 frames of at most
IPV6_MIN_MTU (1280) bytes, by checking skb->protocol == htons(ETH_P_IPV6).

However, its caller xfrm4_prepare_output() overwrites skb->protocol with
htons(ETH_P_IP) before invoking xfrm4_tunnel_encap_add(), since
commit 0c620e97b349 ("xfrm: remove output indirection from xfrm_mode").
As a result, small_ipv6 always evaluates to false, leaving IP_DF set on
outer IPv4 tunnel packets even when encapsulating <= 1280-byte IPv6
frames.

This issue was observed on devices in production use over IPv6-in-IPv4
ESP-in-UDP tunnels where an intermediate IPv4 link has an MTU smaller
than the encapsulated packet size (e.g. < 1362 bytes) and ICMPv4
Fragmentation Needed errors are either filtered or not actionable below
IPV6_MIN_MTU, causing encapsulated <= 1280-byte IPv6 packets to be
dropped instead of fragmented by the outer IPv4 router.

At the time xfrm4_tunnel_encap_add() runs, skb_dst(skb) has not been
popped yet and still represents the inner packet destination entry, as
already used a few lines below to set top_iph->protocol via
xfrm_af2proto(skb_dst(skb)->ops->family), while skb->len still holds the
unencapsulated inner packet length. Check dst->ops->family == AF_INET6
instead of skb->protocol so small_ipv6 works as intended.

Tested on User-Mode Linux (ARCH=um) with a four-namespace IPv6-over-IPv4
XFRM ESP tunnel reproducer across a 1300-byte MTU router link with ICMPv4
Fragmentation Needed filtered (verifying 1280-byte inner IPv6 frames fail
before the fix and pass via outer IPv4 fragmentation with the fix, while
larger frames still preserve outer IP_DF), and verified all tests pass in
tools/testing/selftests/net/xfrm_state.sh.

Fixes: 6821ad877034 ("xfrm: do not set IPv4 DF flag when encapsulating IPv6 frames <= 1280 bytes.")
Cc: stable@vger.kernel.org
Cc: Maciej Żenczykowski <maze@google.com>
Cc: Lorenzo Colitti <lorenzo@google.com>
Assisted-by: LLM
Signed-off-by: Sewook Seo <sewookseo@google.com>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/xfrm/xfrm_output.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -275,11 +275,14 @@ static int xfrm4_beet_encap_add(struct x
  */
 static int xfrm4_tunnel_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 {
-	bool small_ipv6 = (skb->protocol == htons(ETH_P_IPV6)) && (skb->len <= IPV6_MIN_MTU);
 	struct dst_entry *dst = skb_dst(skb);
 	struct iphdr *top_iph;
+	bool small_ipv6;
 	int flags;
 
+	small_ipv6 = (dst->ops->family == AF_INET6) &&
+		     (skb->len <= IPV6_MIN_MTU);
+
 	if (!skb->inner_protocol) {
 		skb_set_inner_network_header(skb, skb_network_offset(skb));
 		skb_set_inner_transport_header(skb, skb_transport_offset(skb));


