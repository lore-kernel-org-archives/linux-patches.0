Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384427;
	b=F41yce61EXLkGT1+QJCzdO+M9axdnTAj2u+n8TAH81kuExpzSmT7gsj6P+DU1fHnErzp
	 lj3w6+PYIRtu+2Ll/G89Z7QK0X1A3BrCUK73fV89BaBJPPyVGmY3aSf74UA20P8dyp42N
	 cCrt3J3j2a82foqGbgi76SwwgSoW6ca9C/lbUnMEu/hweIqJXMWDKjoRedqLqdH8sx5d4
	 G5Tq2RbOQzjc+BlW7kAzUmpcyvGA10PDrV+F/fnwXlICRErUG7mqirNbGqfykhmR7ftcE
	 eSD72Ye/fZEfGPUqJiWDz4yq6SmuVkw1ljEG3PcDss20MCBnsF3IaI0RvsQgAySTayg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384427;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xSMAxDPhwe1woDeIfdPHQtYt8f4O8TIaZkawLD1vizE=;
	b=0i2/YC+V0oAmJMyMtcAkUs7WEa2NXhhoc4X6nFA84lu5mIueyE/ZrZkdlyD9d5062/H0
	 gGUZDS0m40laX3sU/5oqD4p9oECtq62jEQkWmMGlLJfB1l8dvTgtvHU3SX97Yt3fww9v8
	 zUKc3VOQ2DCmq9fqiOPHbLa9b2BSUz6avXc+fe2HbgxXzTjXGwUqGu3jHGZIzUR6S7axo
	 0oBfNm/0hAGBkws6Eiu7qPb2GzfFm8/yQH/F+k7Q642KQWNAyr+vN4xDt53HBDMR0oKzx
	 wqdnXObEmIum96I1iBvzAJ7HwszMAxsk8wEQrnLQhorC7WZ4ta7o0vaI3ExmAI/5OzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h3YiPD8J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CFD606A322;
	Fri,  4 Dec 2026 11:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h3YiPD8J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EBC31F000C2;
	Fri,  4 Dec 2026 11:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384426;
	bh=xSMAxDPhwe1woDeIfdPHQtYt8f4O8TIaZkawLD1vizE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h3YiPD8JTVRIn2TbVv4iyEgfl1yudu8mIpX8yHrVKfjodSgWdhKJP7oS5kCEd0WA1
	 Gu+XLptFJRQkSlCNDCNaXVlShdykX3UCkLyWIdLNjKuxtVX+yCb9ZMJF+YA2ozP53B
	 Wv24gky4IdB14vI5tQj5guymy9smibDXhi9oOz1w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Goodkind <alex@goodkind.io>,
	Simon Horman <horms@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0143/1167] net: ethernet: mediatek: preserve sibling PPE bindings
Date: Fri,  4 Dec 2026 18:52:50 +0900
Message-ID: <20261204100705.810374217@linuxfoundation.org>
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

From: Alexander Goodkind <alex@goodkind.io>

[ Upstream commit 34cc22a9ce6ae0228dcd09a57df23aea62e22b04 ]

__mtk_ppe_check_skb() clears entry->hash for flows bound to other
hardware slots in the same software hash bucket. mtk_flow_offload_stats()
then skips their hardware counter updates. L2 cleanup also frees sibling
subflows without invalidating their hardware rules.

Restrict both cleanup paths to entries assigned to the inspected slot.

Two UDP trials reproduced the counter failure on a GL-MT3000/MT7981
running unmodified OpenWrt 25.12.5 with Linux 6.12.94:

1. Start a UDP connection.
2. Add a control connection in a different hash bucket.
3. Add a connection in the first connection's hash bucket.

AI code review of the original patch identified the cleanup problem
in L2 subflows.

Full ARM64 builds with allmodconfig and allyesconfig passed before
and after the patch using GCC 14.2.0 and W=1, without new warnings.
The builds used CONFIG_WERROR=n because the unmodified ARM64 kernel
already emits warnings. Hardware testing has not run for this revision.

Fixes: c4f033d9e03e ("net: ethernet: mtk_eth_soc: rework hardware flow table management")
Fixes: 33fc42de3327 ("net: ethernet: mtk_eth_soc: support creating mac address based offload entries")
Link: https://github.com/openwrt/openwrt/pull/26107
Signed-off-by: Alexander Goodkind <alex@goodkind.io>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/20261030010517.45639-1-alex@goodkind.io
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mediatek/mtk_ppe.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_ppe.c b/drivers/net/ethernet/mediatek/mtk_ppe.c
index eb4df95fe9d0f..b3e6006a0c035 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe.c
@@ -752,8 +752,7 @@ void __mtk_ppe_check_skb(struct mtk_ppe *ppe, struct sk_buff *skb, u16 hash)
 
 	hlist_for_each_entry_safe(entry, n, head, list) {
 		if (entry->type == MTK_FLOW_TYPE_L2_SUBFLOW) {
-			if (unlikely(FIELD_GET(MTK_FOE_IB1_STATE, hwe->ib1) ==
-				     MTK_FOE_STATE_BIND))
+			if (entry->hash != hash)
 				continue;
 
 			entry->hash = 0xffff;
@@ -762,7 +761,7 @@ void __mtk_ppe_check_skb(struct mtk_ppe *ppe, struct sk_buff *skb, u16 hash)
 		}
 
 		if (found || !mtk_flow_entry_match(ppe->eth, entry, hwe)) {
-			if (entry->hash != 0xffff)
+			if (entry->hash == hash)
 				entry->hash = 0xffff;
 			continue;
 		}
-- 
2.53.0



