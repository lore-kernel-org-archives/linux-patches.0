Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439975;
	b=Dckclo4I7dpt0tiBdnbAcuCKzNd3dWEW9nV00xZvx0GXpxU9CAhBJPozkp83doTBMeLj
	 LHaWVx8kBBA0+r6UqaVBMYbLakno3Og10zPNGWGU9Agw+eukF/ikoJ3XvFh/SH/xO63Eq
	 HN2y9/yuefsM07/SB9z2rmhsxdJ4Y3vXFt8Y3RqyOTtOw+JmSMHLCP+ZgSAcrsGPy5fya
	 1h4Y3pPa5GP0YKVtEdtP1VvFnJ/urOsPVt/ANsAtvz5lMQdXGLL7khILtyom66Caw1Zip
	 rM/QIbAA2Mekpe1p3RFOO9LgAxl4LJpM2Zfgra0smnyU4xvFhMizis3YBDaiQ7GILyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439975;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3t+UczdGTlOjzYL2WSFpRpdZxNuWmhBgBzMb1mYEoIA=;
	b=Olc3fuq6LzTUvL+hynqImsF7OJUkffssHMEw6rnIl+essSbNncOzkqwaR6u5qYvhCir3
	 v8pNyPVmm2Zs9Y43+4kTgrnHJkGnLROT0PaybtTXyQ5rUNNvabBl9KbvitbgJlhSf6gTc
	 buaEycRyNtJHCqguTMXZlKa0jwDmGiGy0F28RjQBBUIvg+nq7aK/rdArZHOlGhEv8mMcK
	 VhIXUHJdEyPlrX/j814LPSRCPK7ig5Me4X1GuwB6zt2Tk29s/WSAh+yS0/N+FWupk4QQw
	 iklb9LD0cifQQ+vyX/dlRs40N0TV3PVQn9k8t1xfdKlrztLxuc1PaTQ330oi+6ltFRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ao37s/Il";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38992606A320;
	Wed, 16 Dec 2026 16:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ao37s/Il
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DBBA1F00936;
	Wed, 16 Dec 2026 16:52:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439975;
	bh=3t+UczdGTlOjzYL2WSFpRpdZxNuWmhBgBzMb1mYEoIA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ao37s/IlZmt4e0rDR/ErylKW7BimUhGLJqftsI2UTsrHVdR+0ClTxTD91tffciGiZ
	 2ZImNcncrFTnDkaqXysYOXyyC3S76qXPl/yK+uCWyKXbTYoyehq2kdq3YsuYIqUPhU
	 BaDJ8quawwl/YlU/Uz9w1LwMrYZi+tZIyctpDy6g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Todd Freed <toddfreed@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 889/986] psp: dont encapsulate ipv6 packets with extension headers
Date: Wed, 16 Dec 2026 15:52:28 +0100
Message-ID: <20261216145350.266442637@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Todd Freed <toddfreed@meta.com>

[ Upstream commit ad1ce01d218acbf1fea40c8d5e4abf6f2f57c452 ]

psp_dev_encapsulate() inserts the UDP+PSP headers at the transport
header, rewrites the protocol of the fixed IP header to UDP, and writes
TCP as the PSP next header. So TCP must directly follow the fixed
header.

If the packet is an IPv6 packet with extension headers, UDP+PSP is
placed after them, but the next header indicating the L4 protocol is on
the last extension header in the chain, not in the fixed header.
Therefore this produces a malformed packet.

In addition to being malformed, with mlx5 this kind of packet goes out
unencrypted. Since the Tx association encodes intent to send encrypted
packets, drop such packets instead.

A PSP TCP socket emits such packets if certain socket options are set on
it (e.g. IPV6_DSTOPTS). Refusing the combination of such socket options
with a PSP association would be helpful but is not implemented here.
Since extension headers can also come from a route, the datapath check
is needed anyway.

The check also covers IPv4: the L4 protocol must be TCP, and the
transport header must follow the IP header and its options. Packets of
a PSP TCP socket always pass it.

Fixes: fc724515741a ("psp: provide encapsulation helper for drivers")
Cc: stable@vger.kernel.org
Signed-off-by: Todd Freed <toddfreed@meta.com>
Link: https://patch.msgid.link/20261124010601.3995693-3-toddfreed@meta.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/psp/psp_main.c |   21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

--- a/net/psp/psp_main.c
+++ b/net/psp/psp_main.c
@@ -217,6 +217,24 @@ static void psp_write_headers(struct net
 	memset(&psph->iv, 0, sizeof(psph->iv));
 }
 
+/* UDP+PSP goes in at the transport header, the protocol of the fixed IP
+ * header becomes UDP, and TCP the PSP next header: TCP must directly follow
+ * the fixed header. It doesn't with IPv6 extension headers, whose last one
+ * holds the L4 protocol.
+ */
+static bool psp_dev_encap_ok(const struct sk_buff *skb)
+{
+	u32 network_len = skb_network_header_len(skb);
+
+	if (skb->protocol == htons(ETH_P_IP))
+		return ip_hdr(skb)->protocol == IPPROTO_TCP &&
+		       network_len == ip_hdrlen(skb);
+	if (skb->protocol == htons(ETH_P_IPV6))
+		return ipv6_hdr(skb)->nexthdr == IPPROTO_TCP &&
+		       network_len == sizeof(struct ipv6hdr);
+	return false;
+}
+
 /* Encapsulate a TCP packet with PSP by adding the UDP+PSP headers and filling
  * them in.
  */
@@ -227,8 +245,7 @@ bool psp_dev_encapsulate(struct net *net
 	u32 ethr_len = skb_mac_header_len(skb);
 	u32 bufflen = ethr_len + network_len;
 
-	if (skb->protocol != htons(ETH_P_IP) &&
-	    skb->protocol != htons(ETH_P_IPV6))
+	if (!psp_dev_encap_ok(skb))
 		return false;
 
 	if (skb_cow_head(skb, PSP_ENCAP_HLEN))


