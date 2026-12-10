Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913530;
	b=kuXzVpEdIQKqcU8TdiItSrmTQvBDMCHraH8C+RtTHmyzDvJ+TBcKNy1cT0iZzs4ln04s
	 vZOSsL+fO+DMy4FOEr1lvSkvbi2ANHtzqHTdkgnS3UowVphRspWBMicR0AT5oYiBLn4NS
	 8qL+wbFkKgR1hp4C/BUShB1elqvXzp2C+j9jdyQEs7xZksjNTuL5ivrd3hmtopn3xcAfh
	 tpCsm/ODJJ9W57Qk8x0kReZFSRvFhv9xpoAi4AGv4Rfh0nuM4vpKGHwSnS43e8vo4iOTL
	 qBl+zNCYBuQPkAjRCvWcIFwn9zYtJFSwgatJrmw2iagZynj5hoQ1Jp9UfIwnKGtgAYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913530;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ooa5gomi+tg5xRXqs1BNYFsfSNDrPm7AI683FHwqOOo=;
	b=SCdiygm98ThpEDYYvMYrQemuqGP3oQUnK4ssHSRCwB1RHf/+OsT+Sxe21j3tFnWU9WeH
	 5H2Cw+VZW68BIH7L8lz2Rs4xQ2Hi+hwbLYguXKZtq3sgkm8Pm5pBnOdN/dROA/L6PYH4J
	 cVpw+iUJYXaRvmgKMldeFMTuuKHCyhFoUh7zCyAiOTHPx/CReiwTwvpE7fPfExanSaNIZ
	 nxNszOdI7aJxTHubFUY5JL4nPoa93G0RDPaoISJkCxzfMu8jn4BHYdjR9nZPYSZ/kXZU6
	 I/IzcAcIIxNox1G+xbYRwn1XtnxHjOz6N0Db/jl1TihluoFUyjfs2yMKIRgKZFnEmUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=meEQNqZ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57258606A331;
	Thu, 10 Dec 2026 14:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=meEQNqZ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB5E81F00936;
	Thu, 10 Dec 2026 14:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913530;
	bh=ooa5gomi+tg5xRXqs1BNYFsfSNDrPm7AI683FHwqOOo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=meEQNqZ2NjAcaDmwfengYitA+uAKvuSspgDKlC+2xGWr99nbOxfffHGQWPe74D7k9
	 2NOEuKdXLHelP0wsk7iBCtsQ6xMsQnvSCdgmNji2wfAkCVBUoT2YxWQWoqgk8k1lXg
	 giXisptN4nAgYJWsR9aghpd+IWjHthojWdpBk/oE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Maciej=20=C5=BBenczykowski?= <maze@google.com>,
	Lorenzo Colitti <lorenzo@google.com>,
	Sewook Seo <sewookseo@google.com>,
	Steffen Klassert <steffen.klassert@secunet.com>
Subject: [PATCH 6.18 531/588] xfrm: check inner family via skb_dst for small_ipv6 DF clearing
Date: Thu, 10 Dec 2026 14:40:03 +0100
Message-ID: <20261210134045.404196666@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -276,11 +276,14 @@ static int xfrm4_beet_encap_add(struct x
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


