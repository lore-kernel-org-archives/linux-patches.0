Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435795;
	b=AOH6uuuou2bvJTygrKCjfTll/GOI1ipv95o48j5s+5clP2vUsWhojQSoPXaE5WmITZxs
	 TF5JF4rF6qqhTOxmrcMyqiodS8MfCwQZqj00WpTlFBOc0rmiCwDiurhx/iPHb0wln56sS
	 zW5kRr61GVDPRCOQvdVt73dGaqtdAfCWkhLHwJIAB+cSz5Jb5Y8bQ7dliqeVZGtd3/7vw
	 O6oHVcvpHyYK2IbsptPILDouwf0ZdM/zVRO/AwoOo/bmnpbywVMHTHb8IkIbEZWqswql1
	 yjxHRfdnU9TvZKruCSEtE1hyZMU431x/odqk319BHrOfEJy54DsO6SBQrBACo7zqHEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435795;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mruak8rD74CTz/8pXbplxHQNVdziBMCKLaMNCMTE5fI=;
	b=f1WMT2fu1jMLnxlGwu30xJ76CmQN8ScMwJ0jmDPxakUP9B/QgP6GpOOWV4Bu5unDYUSx
	 Jaadq+SEqtW57PeVa7DghsX5NtxQpPaiT4wu4IWwwBEJbvcOZpk8wdGF4nszLPz/0jw9Q
	 BGL5+eMP6gEEmSTE3Z/YGE9myDOMdh7O9l07VD8vrGyl/mjs7P7DhyrVKipZSioo7tSmg
	 kSef8BtnffH+hfcL+Ha1uplXSr0cZqSQab88x29tSxREg4RtTvBPf4yXrXn7Fp5Zdfga+
	 ggkFCIv4OEym1B+0sOHo7sk2IBti6S/Jff4Tt9JykO1Te414Fuw1BrE2nNJDmi1hiTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QnrOQ1Ri;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE6F606A31D;
	Wed, 16 Dec 2026 15:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QnrOQ1Ri
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8A331F00936;
	Wed, 16 Dec 2026 15:43:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435795;
	bh=Mruak8rD74CTz/8pXbplxHQNVdziBMCKLaMNCMTE5fI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QnrOQ1Riv4GsXPdzdSm0MDbF0i+TE+9TYeLoHYpxB4TZSNMw4jWJAhcobqdpGC1gd
	 QoxFl16kdUyB01+z7YgJfFRi5+2OGTgj0lsVy1mXz+2f8JEVa18EuC/xCaRmWEQPC1
	 WLfpL3vtK1eYA0Dz7HVZk1JVaZUnCFEk5OhljWtY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Zahka <daniel.zahka@gmail.com>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Todd Freed <toddfreed@meta.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 0827/1124] net/mlx5e: psp: tso: replace only the length in checksum seed
Date: Wed, 16 Dec 2026 15:49:28 +0100
Message-ID: <20261216145403.549119465@linuxfoundation.org>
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

commit 2e45e2a99a7e93fcc48d679c13824f028f411f48 upstream.

For PSP TCP with TSO:

 - __tcp_transmit_skb() -> tcp_v6_send_check() or tcp_v4_send_check()
   computes the checksum seed using the addresses on the socket and the
   total length, then

 - mlx5e_psp_handle_tx_skb() recomputes the checksum seed using
   addresses from the packet's L3 header, and the length of one segment.

The length difference is expected by the device. However, the difference
in addresses is incorrect in cases where the L3 header daddr is an
intermediate hop, for example:

 - IPv4 source route option (IP_OPTIONS with LSRR or SSRR)
 - IPv6 IPV6_RTHDR header (conceptually; IPv6 extension headers are not
   properly supported on this path yet)

In these cases every segment of the TSO packet goes out with a bad TCP
checksum.

The fix is to replace only the length in the seed which TCP had already
computed. This is also what tcp_gso_segment() does.

Tested on ConnectX-7, with a PSP TCP socket whose IPv4 loose source
route's first hop isn't the final destination, and the peer checking
TCP checksums in software.

Fixes: e5a1861a298e ("net/mlx5e: Implement PSP Tx data path")
Acked-by: Daniel Zahka <daniel.zahka@gmail.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Cc: stable@vger.kernel.org
Signed-off-by: Todd Freed <toddfreed@meta.com>
Link: https://patch.msgid.link/20261124010601.3995693-10-toddfreed@meta.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.c |   19 +++++-------
 1 file changed, 8 insertions(+), 11 deletions(-)

--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.c
@@ -177,18 +177,15 @@ bool mlx5e_psp_handle_tx_skb(struct net_
 		return false;
 	}
 	if (skb_is_gso(skb)) {
-		int len = skb_shinfo(skb)->gso_size + inner_tcp_hdrlen(skb);
-		struct tcphdr *th = inner_tcp_hdr(skb);
+		u32 seg_len = skb_shinfo(skb)->gso_size + inner_tcp_hdrlen(skb);
+		u32 len = skb->len - skb_inner_transport_offset(skb);
 
-		if (skb->protocol == htons(ETH_P_IP)) {
-			const struct iphdr *ip = ip_hdr(skb);
-
-			th->check = ~tcp_v4_check(len, ip->saddr, ip->daddr, 0);
-		} else {
-			const struct ipv6hdr *ip6 = ipv6_hdr(skb);
-
-			th->check = ~tcp_v6_check(len, &ip6->saddr, &ip6->daddr, 0);
-		}
+		/* update just the length component of the checksum seed
+		 * tcp computed the seed with the total length, but mlx5
+		 * devices are expecting the segment length
+		 */
+		inet_proto_csum_replace4(&inner_tcp_hdr(skb)->check, skb,
+					 htonl(len), htonl(seg_len), true);
 	}
 
 	return true;


