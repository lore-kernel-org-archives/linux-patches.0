Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439431;
	b=4CQ7URN8DIHc5j3r0Ac1rkmUBCyiC1SbZ4k5M3RfxxgXf71Xmj4cO5VQ4iYfmIagc2a2
	 P3JQ1iDlGpS+GtIKFDYSNhKTc9kIc/qGmDDgOXOcZJBA6yvJ5yUaKBSeM1/P+X3vWmnYS
	 qE+Yo9y8saxOyZ924Q3zHdccMOcAXySWYy1Pf/E3Kf0Bw2ukkwujypKOthDjIzE1xLTN4
	 YQeqps99Jo6VjPINdoy3S58QpihJTxNV5hbDOgJr/PK3SEAOSXTA1swWDCg70U4kQ8Ld+
	 z59EdpFfN05k1iLv6ExZwoVemYYqlK0nGtzyrTYFny1vEuEE7i966sIdvcOidndX2iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439431;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bs30OWU3xNnlZXZsDxmYW+XKxkea91x4nnRRux2vlPc=;
	b=V3C9KSF2+x3xmszAKKj/3Ebxp4ca4fFYHzUM+hLDmZauHcQjePmeZqdha6w8sGyuRP08
	 r2Lsr05nNMNC8l5tKYJp1Dv3WncmMuISq98D9J5oX8NOGkcXw/raXQPAzS3VhXU2Jzq/J
	 Nn/qI6TEZONrZxmX4J/E9h1E2bEeyX9qnEncSbp7ojQUfcXc9dYkBCiMT+AaCjsgQNbqz
	 pBfOOwL2zTyetMN038QvKLalE7zYF01WxosfY8SixECD2eVGOcuMRgZbzVjJQ5cjtvuf8
	 FrwDm40iJeqY3YDkph5qD6C22LEueAvT0W0gtqXt9OnakAC6Xw1deMEyL0N6Re8uRww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DAc60NzK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D163C606A31D;
	Wed, 16 Dec 2026 16:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DAc60NzK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32DB91F00936;
	Wed, 16 Dec 2026 16:43:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439431;
	bh=Bs30OWU3xNnlZXZsDxmYW+XKxkea91x4nnRRux2vlPc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DAc60NzKh2MwxRE0IvrynUbWlP+mOaDEFh3StUTDo3jTtN1Zb0SNtAXZSTyYGq7aL
	 1O250CJ+EG2nBjO93yjHuUT1AQf3BjcB3r0WJzVegXKmLoA66/GCqVxEBJDO1kFeYt
	 LJrenR3Y2FanqN/twG4L7ptHLhF6TApDrUJUYMwk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Zahka <daniel.zahka@gmail.com>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Todd Freed <toddfreed@meta.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 695/986] net/mlx5e: psp: tso: replace only the length in checksum seed
Date: Wed, 16 Dec 2026 15:49:14 +0100
Message-ID: <20261216145345.569127903@linuxfoundation.org>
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
@@ -187,18 +187,15 @@ bool mlx5e_psp_handle_tx_skb(struct net_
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


