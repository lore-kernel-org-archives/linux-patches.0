Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914433;
	b=BVJIwZQcrwJrVcLGMFlKoTK/3znDkSIc0n2XqN2wcXHrrfI1STDJse/lqxXvidDDhjyf
	 pmw92A30Tl0UpsIdqVSdeuV2e7DbdBx0x7zB4PARzFe29tDbY8F2vqwHl7ssJmsvaAbhY
	 zEtTMv6GEa0n+9H36Qjumh5atmctW36ghaJz7Vg+sPHEx0zcBUrSTRYVxjWCfE0bFoTwk
	 k6HSeyBEtrqI40+Lr3VcYloi9P9+xyjH9Iwv2Ycg/zWN4GCzDo7TjpB4Hp46i0+7Hgv4E
	 +OpxmmbdR5iO64giCmt1ifSA2/GlzPXuEqjBftMOxE2mYoqT8JD5TnklLbyeJfExv/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vmXI03YSvfNmR26li3YtQ5wriPswroC/K3DxII5TBMA=;
	b=Hw9fE1ZqBmu12XZgX9QyEtWathGveDxDg23V6VoLsXc9p0Jt07jBL5P27a993n6C3FAu
	 CjU8iwULwyqYS+t3OQbRUzwrRW0G6ESoP/uYcUGVMssD02zwgg+LXYR3wz0t+K89R6iMf
	 M5hoe1QdLuCbNzuUnf3kd+NJGtHsgm/FAe7Aa/C+iiGKRsI4Zs1zrxFCH3f5dOX2Bq70A
	 UkiZOUisAfuwneL4/JLSrcv9ycP3v03RFAlyVVYG3CDqa17nmous+cb/v1HDEygz4hwle
	 xYP1DJ2tdNLmvQW2Sn4zqCmcydNi8sz2AEct3zHzXhh6tJp6g0rX12NClOA7jJw9UrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bWXm9wa8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E238E606A31A;
	Thu, 10 Dec 2026 14:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bWXm9wa8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2712C1F0092B;
	Thu, 10 Dec 2026 14:53:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914432;
	bh=vmXI03YSvfNmR26li3YtQ5wriPswroC/K3DxII5TBMA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bWXm9wa8ZsKvdln1OhcWe4kw55Zb0In/U4f++adE6F10Kam18+hCne2Rip+Hzshcu
	 xxTvfRcFBeAZ+4+XX3hMODgzH4XkLekL4tW2xEzdiPqO2h0eYeiwqgmCuLhUUdq707
	 ZpNOYqCxVvf5Gk/7XbdkqdJVxBIowWVz/WFj5LVw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Elad Nachman <enachman@marvell.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 227/592] net: marvell: prestera: Fix skb leak on error in prestera_rxtx_xmit()
Date: Thu, 10 Dec 2026 14:34:58 +0100
Message-ID: <20261210134038.225230586@linuxfoundation.org>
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



