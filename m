Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434821;
	b=hYIdV+8FE3plq6apgeg1rfZNspG4TMJcdtacqKzyd2ZkVwwyUcdXJ6MzsVE3+nj+p6Ok
	 ZJYc1rGgGGetZq03sjDGG3Swp6GgMhwCXDJe85nvKFn0Xj2gp4D0lFp9iwmLbbA79n1P2
	 k2NxRu+1JxtSn1K3bNykoCMAV5FMB07X8TAQj8V9AzUAR4Oz9w2vdpA8Br65PhZ5+J6+J
	 s1l2zkCdYMz77W907dpx2d7XsHwiDgHu58KAlSUnX4B/gtxarfCJLsu5+R+kQ5WMT5E1a
	 LsMMzfzPacdarOE+HCZ2o8Y40S6938CsCceTvEVXSqoa1/Bil05APUeAx3dUSrFsTYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434821;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Of24j1PrDAoz+Piu04zVwBq37HuSjBicr1mxxY3bZjs=;
	b=rVuvkEmoBAV/7b3hxvYlta78riCq4tqUNWrbmKL5tOaOrM6oiYsq0ofm+0gzYMru9zOy
	 ltLJ1jTeNa7fPeuMaEEsiHhAok96EoqhFke4VFmDf7I9VAigzlHaGWocMJ2G8knLAeSAi
	 WNM+DhCkBGEWVb25EhGta3r+vXSUcID4TA6J7rJY5XMSTdZWvpnrruOG8xED6IR2nKHoH
	 86lBuEutoBrzduvs3W6iowpBNQxGp/c6lN6zjLbIzMvhvXH1kdVmsP8TZZyVIuk+iqMPM
	 XBwK5+gmW/vgffsrC/mafR98BmvgtQar8TN3iR6yxTJ2otnPijV+BTXn+zW+0YvZTSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cWtBQC4q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF9FB606A31D;
	Wed, 16 Dec 2026 15:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cWtBQC4q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 087E51F0156C;
	Wed, 16 Dec 2026 15:27:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434821;
	bh=Of24j1PrDAoz+Piu04zVwBq37HuSjBicr1mxxY3bZjs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cWtBQC4quTIq8sJQJSnPW8b1Ci/fZmvP4eBMN8Cf+Xezqk0Dy7pFg+51O8PIDLCLW
	 0jQUG6B4Z+wKvJarS+P11syZuJH4CavR9IYq/ClXP6lzH11uA/1yA6o/mlflgqY83V
	 DWM8isSVv2JThNUuanJ+oZnbfkY0zRGkiNLJhflg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Todd Freed <toddfreed@meta.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 0480/1124] psp: dont encapsulate ipv6 packets with extension headers
Date: Wed, 16 Dec 2026 15:43:41 +0100
Message-ID: <20261216145354.509520578@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Todd Freed <toddfreed@meta.com>

commit ad1ce01d218acbf1fea40c8d5e4abf6f2f57c452 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/psp/psp_main.c |   21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

--- a/net/psp/psp_main.c
+++ b/net/psp/psp_main.c
@@ -242,6 +242,24 @@ static void psp_write_headers(struct net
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
@@ -252,8 +270,7 @@ bool psp_dev_encapsulate(struct net *net
 	u32 ethr_len = skb_mac_header_len(skb);
 	u32 bufflen = ethr_len + network_len;
 
-	if (skb->protocol != htons(ETH_P_IP) &&
-	    skb->protocol != htons(ETH_P_IPV6))
+	if (!psp_dev_encap_ok(skb))
 		return false;
 
 	if (skb_cow_head(skb, PSP_ENCAP_HLEN))


