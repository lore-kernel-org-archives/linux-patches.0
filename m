Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388120;
	b=GCm1GujMlR6VeLFuGl0Y5bFllzo12IRsDHbkSXMlVHMjsnqjElcdDJjwp0u7MuBShG61
	 SLggWe+fOLD0YPRHvlnE1jM/eomQCbh4+tcVJtKQBTxyTF9QdeHLDwN3/+74e0Z+Z1zb8
	 /0hsjIIKAC07ITltCLixaWPLaxThKdNoDjXRV7ySIt0ItyW3mh/mjRsUirG7tzY2NH2Je
	 ugqeIWLhI8BXc7T0WmLuazFHE8amO1QiY16HOnFtmgVB4pgxFVkgH/Xrj9v+oO66XTLe3
	 kDXg2lm24WG13Of2SkiGtgHtgPulIj7SyLItqJgXQ6nHKYd+rS5uX3lC82VjzC/IY+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388120;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UGCzvomjw8XWPQSH0064EYIIGLo6iGrDOt5E+/8nAmY=;
	b=oTdULmwuiiXvQ0k9GXfbVIpvLcATI6v1gzNqjqzYXIVx9gQwjXhvlOW088Z0yIf3v+uf
	 FuW5GxQOypfxUV0PTxnao9dL7Iiv/FrZGAj0Eug+WqoWKB9hzAVcd8zy7ptgYZI1u/9kZ
	 qg4PSUpzaPmnw1b+iz7rSabslwSxuxlyEzqKEVmyEMr7a8c0W55V63yzub24pBs19nTGt
	 YkNAJkcglVpV+6TT/OphJCmPyYsB29tPDGely02nVfLt5YUXpMk7w4RAVe42WQBC0Bhji
	 nJ4GQjSruoH9Zhtbxq9PPCIkFK1DrkW3aoEZZfEXN0iuDCLgOYyTk32iHMCf9orqwoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kT3eWC5U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8963E606A322;
	Fri,  4 Dec 2026 12:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kT3eWC5U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73B0E1F000CE;
	Fri,  4 Dec 2026 12:41:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388120;
	bh=UGCzvomjw8XWPQSH0064EYIIGLo6iGrDOt5E+/8nAmY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kT3eWC5UYjzXQW+a0F9Ynpai4V06E3TbGJKFUvIXqSjuHBfEchnXOlItzhC8Vehr+
	 YPIcIa9JzPuRrxxrB2bjZydjWIKpG38+8qVHCk3ElcJTQITntxIxfoOrNljP7NOnYK
	 xacnkmqyj+lt51gUVjWGXmyiDBXMkYJtfkSBDA4M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	TencentOS Corvus AI <corvus@tencent.com>,
	Jun Yang <junvyyang@tencent.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.1 0489/1059] net: bridge: use one headroom snapshot for ND replies
Date: Fri,  4 Dec 2026 19:00:20 +0900
Message-ID: <20261204100656.904389697@linuxfoundation.org>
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

From: Jun Yang <junvyyang@tencent.com>

commit e573df093ef849bb7c763aed591cb6556b110671 upstream.

br_nd_send() calls LL_RESERVED_SPACE(dev) once to size the reply skb and
again to reserve its headroom. When a port requiring more headroom is
added to the bridge, br_add_if() can increase dev->needed_headroom
between the two calls. The reserved headroom can then exceed the space
accounted for by alloc_skb().

Take one headroom snapshot and use it for both the allocation size and
skb_reserve().

Fixes: ed842faeb2bd ("bridge: suppress nd pkts on BR_NEIGH_SUPPRESS ports")
Cc: stable@kernel.org
Reported-by: TencentOS Corvus AI <corvus@tencent.com>
Signed-off-by: Jun Yang <junvyyang@tencent.com>
Acked-by: Nikolay Aleksandrov <razor@blackwall.org>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20261103075439.43644-1-juny24602@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/bridge/br_arp_nd_proxy.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/net/bridge/br_arp_nd_proxy.c
+++ b/net/bridge/br_arp_nd_proxy.c
@@ -259,6 +259,7 @@ static void br_nd_send(struct net_bridge
 	struct sk_buff *reply;
 	struct ipv6hdr *pip6;
 	int na_olen = 8; /* opt hdr + ETH_ALEN for target */
+	int headroom;
 	int ns_olen;
 	int i, len;
 	u8 *daddr;
@@ -268,7 +269,8 @@ static void br_nd_send(struct net_bridge
 	if (!dev || skb_linearize(request))
 		return;
 
-	len = LL_RESERVED_SPACE(dev) + sizeof(struct ipv6hdr) +
+	headroom = LL_RESERVED_SPACE(dev);
+	len = headroom + sizeof(struct ipv6hdr) +
 		sizeof(*na) + na_olen + dev->needed_tailroom;
 
 	reply = alloc_skb(len, GFP_ATOMIC);
@@ -277,7 +279,7 @@ static void br_nd_send(struct net_bridge
 
 	reply->protocol = htons(ETH_P_IPV6);
 	reply->dev = dev;
-	skb_reserve(reply, LL_RESERVED_SPACE(dev));
+	skb_reserve(reply, headroom);
 	skb_push(reply, sizeof(struct ethhdr));
 	skb_set_mac_header(reply, 0);
 


