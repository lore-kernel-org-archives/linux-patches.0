Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912164;
	b=qnpLj0KEPFl0gaVKGxBx8hb1rfm3zB4vAxMQnhlbfAFQkBZIpRCvQxJEOCNM0OxyX9E6
	 sxmRFFsAb+arQYBZe7lfbgOayZhVI5W3Y6zAaqXgSyfaeDNyeUND/4zWKD3K1UbGRMd1z
	 x/wnAg0xYQVSkWoMydrM4/QSVJ8q3ueJ8V3s5mlB70WqWUjnVjMg4Qp46ngUddkfwXb6l
	 BRY1RWWaL2xvKZiYB0HHj8OnbxhWdEL2IwScCMU2IcVzE4qBGx6kAQhjyfbIwh/6Hc/WK
	 TTGV/hzUJ3T+vPAAdDXY9AtyfsFm4dm33Iq9fKTGgZEYryvycuHFProI3OjuHYf7RMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912164;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QgH9lUojMv1KoLkgX21imu5Tz+B6iu9BoDWt/Pxn1s8=;
	b=oYkrtSz8/I2YjlILvURikhhudgKPVBm7zcA6k/C5qfmEOjIfr9c2+/fnmI679XAyQy10
	 8HDj6FqBvux4xNDIiGNducNrHfMDvUd4hSmrTwcOQHglvM1uWdnhqvcCccRftDitDbEgl
	 rdZQ5V9u+enpkUzv7VPUDUMkaKQWMahcEDCnEREtybunf50ySLYsGBJXFdh0nQeO4URxf
	 0CSxNm56dAui5nSH/hgsEJOES2/789z/s2C6R8vAWMHRCEQJ4WjR0Zlcgv6XS0TqGqXDm
	 cpwRsFKHUJzQZSwqoniQWjyrAqU5Gx++lU2Oo3NFTS0D9OGuxvIY5Vt69osccX2ngZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mpzS+zy0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC95606A31A;
	Thu, 10 Dec 2026 14:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mpzS+zy0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1CDA1F0092B;
	Thu, 10 Dec 2026 14:16:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912164;
	bh=QgH9lUojMv1KoLkgX21imu5Tz+B6iu9BoDWt/Pxn1s8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mpzS+zy09X4kLKUx6vrPgmvon9z6EDIeu6xhBjrr6SDimDDHQtywaVnwF/A9dsdil
	 QirKUjIgSONCFqBR9SrRmpuPb4JXtr4RRCybB6Vj8S9H/VZmbxeSkWEfd5UKwLPTHl
	 0iVUmZjp1VK8WG2RqgQgAMo1N27bctur9ktUuvWE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Elad Nachman <enachman@marvell.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 216/588] net: marvell: prestera: Fix skb leak on error in prestera_rxtx_xmit()
Date: Thu, 10 Dec 2026 14:34:48 +0100
Message-ID: <20261210134037.665024434@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Ian Rogers <irogers@google.com>

[ Upstream commit ab65bae7b4d788b83dbe349ecc0b5dd7aa902b6f ]

prestera_rxtx_xmit() is invoked directly from prestera_port_xmit(), the
driver's .ndo_start_xmit() callback, whose return type is netdev_tx_t.
When skb_cow_head() or prestera_dsa_build() fails, prestera_rxtx_xmit()
returns NET_XMIT_DROP (0x01) without freeing skb.

Because NET_XMIT_DROP (0x01) is less than NET_XMIT_MASK (0x0f),
dev_xmit_complete() returns true and dev_hard_start_xmit() assumes the
driver has already consumed or freed the skb, leaking the packet buffer.

Free the skb with dev_kfree_skb_any(), increment the core tx_dropped
counter via dev_core_stats_tx_dropped_inc() (so .ndo_get_stats64 reports
the software drop), and return NET_XMIT_DROP.

Found by enabling Clang's -Wassign-enum on an x86_64 allyesconfig build,
with AI coding assistant help to audit the warning and prepare the fix.
Build-tested with LLVM=1 W=1 (-Werror); not runtime-tested on Prestera
switch hardware.

Fixes: 501ef3066c89 ("net: marvell: prestera: Add driver for Prestera family ASIC devices")
Signed-off-by: Ian Rogers <irogers@google.com>
Reviewed-by: Elad Nachman <enachman@marvell.com>
Link: https://patch.msgid.link/20261122045305.17511-1-irogers@google.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/marvell/prestera/prestera_rxtx.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/marvell/prestera/prestera_rxtx.c b/drivers/net/ethernet/marvell/prestera/prestera_rxtx.c
index 39d9bf82c1155..1855c264c9b79 100644
--- a/drivers/net/ethernet/marvell/prestera/prestera_rxtx.c
+++ b/drivers/net/ethernet/marvell/prestera/prestera_rxtx.c
@@ -817,13 +817,18 @@ netdev_tx_t prestera_rxtx_xmit(struct prestera_port *port, struct sk_buff *skb)
 	dsa.port_num = port->hw_id;
 
 	if (skb_cow_head(skb, PRESTERA_DSA_HLEN) < 0)
-		return NET_XMIT_DROP;
+		goto drop_skb;
 
 	skb_push(skb, PRESTERA_DSA_HLEN);
 	memmove(skb->data, skb->data + PRESTERA_DSA_HLEN, 2 * ETH_ALEN);
 
 	if (prestera_dsa_build(&dsa, skb->data + 2 * ETH_ALEN) != 0)
-		return NET_XMIT_DROP;
+		goto drop_skb;
 
 	return prestera_sdma_xmit(&port->sw->rxtx->sdma, skb);
+
+drop_skb:
+	dev_kfree_skb_any(skb);
+	dev_core_stats_tx_dropped_inc(port->dev);
+	return NET_XMIT_DROP;
 }
-- 
2.53.0



