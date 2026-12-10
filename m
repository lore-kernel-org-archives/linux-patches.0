Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914758;
	b=KxkJbX+RfsWMOtzFuw2Eu5vLYGDkJ/wXCM9/FT7o7A5d56BSBjkm2ANwZ3htg+rDfZ5q
	 cZoGqaJA0H3bVnrnzaC8ozDEgKVIDPBxi/WtiTcuzaHGniuxpZN8O1chYON9RT61m6Zet
	 nZt4Ettywaq/wTLCKciWV3yA3TkGQ4d9S981sx7aPtmehrEDYce1RE4jz92r+EyAIGpKU
	 ed3RRlq8eSr7Z9+VKbrfGMGcAHk7Z1Sc0vDV8QxB00PkcCLeKH2tUBeoZBGubfwkrTScY
	 V2l69zOagB3ZhdrwV7GqYfrYBkhVhFA3XoGRR1NJgm6Ak0NXfcTIXZ1lMsDzE/+Ko6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914758;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=huc63hCAhxQExPljWzqR0DPZLfrryIqcB0f+7K81p2U=;
	b=ev4WmYl9gGTOtpsWL2fis3JvqIpvQ90WLp3uJGTAZOfqaSb6evQmJBEHuplwuqTqm3yZ
	 1mQrlkgARDrK+xoQjWps6+b38VRewfp0Ak9VIfO6bXWYKODl1giEXP2dY8p2vEjNlwn7L
	 vpB2T1RHJoJkdyutZA5yhhU+CyZ44GFsrhi/sBis5zlBcTWRsNKcfPvcNlEZVhOp8iivj
	 +/SQ3U8r/GGzdhx6/NtKULqolUVRiAxmHvyUU20vjikiEm8SGYS7S0RgHYTKgvHJ2zxhn
	 dvNTCZ+qn+wBvoe6M0e7nSiwuVCbyEeB5XJ0QBibbOpBVHxx5s7o5Lx9CXLcD58BYag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FixJGufE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9951560A380F;
	Thu, 10 Dec 2026 14:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FixJGufE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B33971F00A10;
	Thu, 10 Dec 2026 14:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914758;
	bh=huc63hCAhxQExPljWzqR0DPZLfrryIqcB0f+7K81p2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FixJGufENVxoKDlwBu+A90MOw3raRRwPuaYr16wkBOtPy0PdN63lvPMjjegEKjKcQ
	 v+88n2nEzBNcF+O3uD4Jxzs4YOEQcAs8+nMH2nEDgbiGsjqrqqt/zbjZzXAm4G2ec+
	 Lpuhc00sCLdLKyt4NCvosDxdMQrljEvb9iclqoVQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 381/592] net: raw: fix ICMP unreachable sent when receive queue is full
Date: Thu, 10 Dec 2026 14:37:32 +0100
Message-ID: <20261210134041.988377582@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jiayuan Chen <jiayuan.chen@linux.dev>

[ Upstream commit 45441a94d50200f1478c52857725e6df624bf2ad ]

It's found in a raw socket application. When the application doesn't
read packets in time, the client receives ICMP Protocol Unreachable,
which makes the client abort the session.

The reason is that the server hits the sk_rcvbuf limit, and
raw_v4_input() skips the socket before setting 'delivered', so it
returns 0. Then ip_protocol_deliver_rcu() sees 'raw' is 0, thinks no one
handles this protocol and calls icmp_send() to send ICMP Protocol
Unreachable.

IPv6 has the same issue, ip6_protocol_deliver_rcu() sends ICMPv6
Parameter Problem instead.

Also, we'd better run icmp_filter() and ip_mc_sf_allow() (icmpv6_filter()
for IPv6) before we check sk_rcvbuf, otherwise packets rejected by
ICMP_FILTER/ICMPV6_FILTER or the multicast filter are counted in
sk_drops. So move the check right before skb_clone().

Fixes: d721812aa875 ("ipv4: raw: check sk->sk_rcvbuf earlier")
Fixes: 026763ece881 ("ipv6: raw: check sk->sk_rcvbuf earlier")
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261104115732.322151-1-jiayuan.chen@linux.dev
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Replaced sk_drops_inc(sk) with atomic_inc(&sk->sk_drops) in both the IPv4 and IPv6 raw receive paths. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/raw.c | 15 ++++++++-------
 net/ipv6/raw.c | 15 ++++++++-------
 2 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/net/ipv4/raw.c b/net/ipv4/raw.c
index 3352d42c2bcdf..cf69419bffcc3 100644
--- a/net/ipv4/raw.c
+++ b/net/ipv4/raw.c
@@ -176,18 +176,19 @@ static int raw_v4_input(struct net *net, struct sk_buff *skb,
 				  iph->saddr, iph->daddr, dif, sdif))
 			continue;
 
-		if (atomic_read(&sk->sk_rmem_alloc) >=
-		    READ_ONCE(sk->sk_rcvbuf)) {
-			atomic_inc(&sk->sk_drops);
-			continue;
-		}
-
 		delivered = 1;
 		if ((iph->protocol != IPPROTO_ICMP || !icmp_filter(sk, skb)) &&
 		    ip_mc_sf_allow(sk, iph->daddr, iph->saddr,
 				   skb->dev->ifindex, sdif)) {
-			struct sk_buff *clone = skb_clone(skb, GFP_ATOMIC);
+			struct sk_buff *clone;
+
+			if (atomic_read(&sk->sk_rmem_alloc) >=
+			    READ_ONCE(sk->sk_rcvbuf)) {
+				atomic_inc(&sk->sk_drops);
+				continue;
+			}
 
+			clone = skb_clone(skb, GFP_ATOMIC);
 			/* Not releasing hash table! */
 			if (clone)
 				raw_rcv(sk, clone);
diff --git a/net/ipv6/raw.c b/net/ipv6/raw.c
index 27bb9443c8848..fb6b5b2b9df43 100644
--- a/net/ipv6/raw.c
+++ b/net/ipv6/raw.c
@@ -161,12 +161,6 @@ static bool ipv6_raw_deliver(struct sk_buff *skb, int nexthdr)
 				  inet6_iif(skb), inet6_sdif(skb)))
 			continue;
 
-		if (atomic_read(&sk->sk_rmem_alloc) >=
-		    READ_ONCE(sk->sk_rcvbuf)) {
-			atomic_inc(&sk->sk_drops);
-			continue;
-		}
-
 		delivered = true;
 		switch (nexthdr) {
 		case IPPROTO_ICMPV6:
@@ -197,8 +191,15 @@ static bool ipv6_raw_deliver(struct sk_buff *skb, int nexthdr)
 		if (filtered < 0)
 			break;
 		if (filtered == 0) {
-			struct sk_buff *clone = skb_clone(skb, GFP_ATOMIC);
+			struct sk_buff *clone;
+
+			if (atomic_read(&sk->sk_rmem_alloc) >=
+			    READ_ONCE(sk->sk_rcvbuf)) {
+				atomic_inc(&sk->sk_drops);
+				continue;
+			}
 
+			clone = skb_clone(skb, GFP_ATOMIC);
 			/* Not releasing hash table! */
 			if (clone)
 				rawv6_rcv(sk, clone);
-- 
2.53.0



