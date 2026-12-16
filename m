Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442627;
	b=HN5RATyN420BlVcX1HiCbWr5wRiYk7wuuZwygfy50wmtiQdzK7yoKbff9CNb61AI+rV8
	 waNj5lO8GxnngK6X+0WVgXR78IQWdvAmnbyDtF1rk+P3HBJ0z/GZPuEKH7Xt0K8W14SNM
	 bZYYrEb1ezhyzh7sTAQkFanhys0HPG6NiL6uUxZIfJV1OFfuUsxXdI3m7ld9PiIBRPuxq
	 +Z7TE0Zu3hAkMDKQODHNPhNG7FDjFbxZ7v2Fy7bEq1HUpJ5cUt+c2ULI54AyrImTFYJKW
	 eZYkbzjPxlDpiSKOhJxkLRIuOYszrogNNTzZSF4H6n3POa2jCMRTxOS3SiHDVTk9ugQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442627;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+yzHcPi1IfM6aqr/PZlrkCkcWoF0ZPJ63qghGiQ6Ho0=;
	b=3xB4F8IlTU69ngiHvV/WR6mDhvC2uYTcRF4T3Tzubst0pVYEDEFOi8bOXf3UbmXrl9uP
	 193GEVDezxWOw6h50zwJaffybduIWny1ydmURW6LnIt9eIbclA1e1nVx7cAA3veo7MN6S
	 i3XHphimZ5UvX+5W9kvFwO7C2+CFe++WR9JiPNhrOAQsuZ6S6U6yF+DHMJp3+dU1ypQr9
	 z4s2HxppedRislfyWmaFtdL6OMIpomC4uCE35qqOCYZxsNEddNHbNOc1uBIc8XEKATczv
	 OEfVyD3hlaYDEy8Cxq6H0Q5W/8PZFZ9iMnQRBpgX31FAB2amVUKC5v80kErLjtUlAKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lzEmlhPJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0128C606A31D;
	Wed, 16 Dec 2026 17:37:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lzEmlhPJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5564A1F00936;
	Wed, 16 Dec 2026 17:37:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442626;
	bh=+yzHcPi1IfM6aqr/PZlrkCkcWoF0ZPJ63qghGiQ6Ho0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lzEmlhPJtrDrXNxX31+xsqzFyw8HwH6Ob8AysNnspiAHQXHK4bFcO23T3+LwYx03O
	 7HzQsH8tXfZcO6k9P/r7qGNFn52dAt9cL6nDN4ncmkWhs+DqPmStZIQsBbfEr5VivM
	 br+ht5vHVgptO+ZJbQPBmAk/YsPyp+1UhjmqO8js=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 103/631] ip6_gre: return the full header length from ip6gre_header()
Date: Wed, 16 Dec 2026 15:44:39 +0100
Message-ID: <20261216145256.822234353@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwoncho18@gmail.com>

[ Upstream commit 52c4864252b005693930fad3b4596be78ccee930 ]

Since commit 76cc0d3282d4 ("ip6_gre: skb_push ipv6hdr before packing
the header in ip6gre_header"), ip6gre_header() pushes the outer IPv6
header and the GRE header, t->hlen + sizeof(struct ipv6hdr) bytes, but
it still returns t->hlen. packet_snd() copies the user's payload at the
offset dev_hard_header() returns, so an AF_PACKET SOCK_DGRAM send on an
ip6gre device with header_ops (remote any) writes the payload over the
outer IPv6 header and leaves the last 40 bytes of the packet
uninitialized. A packet tap on the device then copies those bytes to
user space:

  BUG: KMSAN: kernel-infoleak in _copy_to_iter (lib/iov_iter.c:197)
   _copy_to_iter (lib/iov_iter.c:197)
   __skb_datagram_iter (net/core/datagram.c:402)
   packet_recvmsg (net/packet/af_packet.c:3573)
   sock_recvmsg (net/socket.c:1176)
   __sys_recvfrom (net/socket.c:2333)
  Uninit was created at:
   __alloc_skb (net/core/skbuff.c:716)
   alloc_skb_with_frags (net/core/skbuff.c:6940)
   sock_alloc_send_pskb (net/core/sock.c:3096)
   packet_sendmsg (net/packet/af_packet.c:3023 af_packet.c:3209)
  Bytes 68-107 of 108 are uninitialized

Return the length that was pushed, as ipgre_header() does. With the
payload in place, the tap also shows that ip6gre_header() never sets
payload_len, so set it as well.

Fixes: 76cc0d3282d4 ("ip6_gre: skb_push ipv6hdr before packing the header in ip6gre_header")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Link: https://patch.msgid.link/d44228785f9c0173d8671caa36b9c551075e2c8c.1795755931.git.kyuwoncho18@gmail.com
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/ip6_gre.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/ip6_gre.c b/net/ipv6/ip6_gre.c
index 8f2983bc6e429..32b439db9f2af 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -1393,6 +1393,7 @@ static int ip6gre_header(struct sk_buff *skb, struct net_device *dev,
 	ip6_flow_hdr(ipv6h, 0, ip6_make_flowlabel(dev_net(dev), skb,
 						  t->fl.u.ip6.flowlabel,
 						  true, &t->fl.u.ip6));
+	ipv6h->payload_len = htons(t->hlen + len);
 	ipv6h->hop_limit = t->parms.hop_limit;
 	ipv6h->nexthdr = NEXTHDR_GRE;
 	ipv6h->saddr = t->parms.laddr;
@@ -1411,9 +1412,9 @@ static int ip6gre_header(struct sk_buff *skb, struct net_device *dev,
 	if (daddr)
 		memcpy(&ipv6h->daddr, daddr, sizeof(struct in6_addr));
 	if (!ipv6_addr_any(&ipv6h->daddr))
-		return t->hlen;
+		return needed;
 
-	return -t->hlen;
+	return -needed;
 }
 
 static const struct header_ops ip6gre_header_ops = {
-- 
2.53.0



