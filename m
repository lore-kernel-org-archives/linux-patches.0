Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385324;
	b=OI2FqCIfzW3FJDelt6Z6DHhD+rJjzUlor38Lk/JDEe84RY7TDacgtDpG2nLoI/sBBVKl
	 +ArP6+mcJR+krlKw9J3vOvaFsI09sXoXPP0KnrzT/nJZXhwMfYa6qtkOthvjdl87+zqvA
	 o7LNnPIPIroLeA1E0riKrOv/Y7VHAY15PKU/VwE/14k043sqYEdgI9gstxTr1tY/4m4Pc
	 uZfdU2kPfDlugZKJAu8ba19h3rVxBCNWo28cY3HSJzaPz+JvgEqdVTyqQm3jBhjjKYZix
	 jmDqH2XVWwFA3klOAmtnBbE6B7poD8vUfgm4jL2DGoS3AnQ65dFo55GuGTdcyiPlf2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385324;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BE2+UArS8JjZRWMMVXMuESvU+6NU6VBC2NwwUsppKsg=;
	b=PCcAY+zkcYdmXqnLJ5kjUofnLhhMAGmYHQ/CpEGErLd6dfY9TOZI0vdAFLUXY+r4PWSZ
	 2C7ws/4cwUM1m9tSp0AXvJsBwpSqt3N91/PyFucMJ10DrsPWfEitYLtRsj5aUu1MmV/Tz
	 MqKtAc2Mg1n6DEUi2NqtksfigFn/LMJz5unbfTxi5MWuGhrSgPEabJFKI6jsyQeiuceeF
	 pYf6ld7sAiqZ3WF8/yeiYHXLI9ytp56pgkRqM0OuX36UkAaDidSZL5ko5dQbe33zcIhdn
	 Kp4bF88UvcA8psx8EB516Aoxxla21SxpCPUtrCCTQF8gAIPyeFJF4VxULvbODh8Kh6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iiPiH4dg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50144606A322;
	Fri,  4 Dec 2026 11:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iiPiH4dg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C48E31F000CE;
	Fri,  4 Dec 2026 11:55:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385324;
	bh=BE2+UArS8JjZRWMMVXMuESvU+6NU6VBC2NwwUsppKsg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iiPiH4dg8gyaVV1ig/wnurcm4nAxGED1gsaqayUBiv8+LkYbHk/fqM2Zt/qAQ3rxv
	 soNfU0j2Wfe8i5vM6Cs28S+uWBUCVA55aqJjgIuz2E60WrUbhkLd5Q5/KQOmsHZOfI
	 051mhjfGhOz2Dac7U7ouoh2kN+wcnPhctljer6Iw=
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
Subject: [PATCH 6.6 0510/1167] net: bridge: use one headroom snapshot for ND replies
Date: Fri,  4 Dec 2026 18:58:57 +0900
Message-ID: <20261204100715.348435031@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
 


