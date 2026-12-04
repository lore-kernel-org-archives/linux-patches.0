Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387192;
	b=F9hmNeYM5WDi3zFs7WQNtlsMQ7kaxyldhqL93EQefIVc02ob+XC8Lytc37gMWgymexuj
	 peVdJ7nYXogSseiIk86XSylyXyUk1+rwFjqOgzbHHlKAeaG5AHLN+qPNhHK/txtk0Ap/I
	 XA5CgY04x+H3wjkON6IFPyt0BdNEA1efDQN72QoMNwf4xA1nDKhfUj1q4iQsBMSCT4Uqb
	 V8bthScppNNcgqPyhK8uhr0tKglZd4qwG8eFvn3j5hlIeh3ZP2GoIG2VHbyi27E38XHrr
	 qD30/ljz2ip9sOs2rIxbhU8ex2lMD/xN19Y9IhZ+e5O3JawZDS+NqHzrqzs33S1gbSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387192;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w3c4Pz5Lk+r5B9xpDGLoGRjey1ED1Gq+6BfQlAtJE6U=;
	b=OVDQUypi2FsVZXbmeIzGYeIeclHT1UxxZfryui/Q17hbb9HIFodxqVoGjVntajiaVkCX
	 EmY/g6csS4xTp6uyaPnsHJZmr3LiFlj8Wn7awtYCtHoXPXdlw3HeCXMnay1P0BTrzCzJa
	 /YSIFYYg7OAkd8aW2AmXBUYElTAd/7//hWsNKznPSOilZX71k8mU2QnzFisqqs5hAsy8x
	 xOewJmmUwkhmL1SLrSP6OaDsXecMta+2DN9XZXJABtJ7d6qptdBHUiSNqm9YmV2VKB6tN
	 A9+riUD6GAsAKpptEYiMikTwP383z6w1tgYWgCHhZ4JF1WuBINOQm9a9Tpbnn0hMkDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Sse9fxQV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5470C606A322;
	Fri,  4 Dec 2026 12:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Sse9fxQV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C57051F00931;
	Fri,  4 Dec 2026 12:26:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387192;
	bh=w3c4Pz5Lk+r5B9xpDGLoGRjey1ED1Gq+6BfQlAtJE6U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Sse9fxQVjju+g7Zt7ruIISlAoGBrTKH5jqBeToRRjKIdeJsHcQP8ily/tDD4vna8E
	 K78taaYcQI8ZqAc0OZ3Qd3Yr/yTNljln0zhHijiIRkctUjZ09A8RM9aKqHYj97wIjv
	 +5f0l6sO8b6CM9HCwxrBYZP389iMFR8frXjiY0xQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Goodkind <alex@goodkind.io>,
	Simon Horman <horms@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0104/1059] net: ethernet: mediatek: preserve sibling PPE bindings
Date: Fri,  4 Dec 2026 18:53:55 +0900
Message-ID: <20261204100646.896687196@linuxfoundation.org>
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
index c64211e22ae70..baf9754999fd0 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe.c
@@ -645,8 +645,7 @@ void __mtk_ppe_check_skb(struct mtk_ppe *ppe, struct sk_buff *skb, u16 hash)
 
 	hlist_for_each_entry_safe(entry, n, head, list) {
 		if (entry->type == MTK_FLOW_TYPE_L2_SUBFLOW) {
-			if (unlikely(FIELD_GET(MTK_FOE_IB1_STATE, hwe->ib1) ==
-				     MTK_FOE_STATE_BIND))
+			if (entry->hash != hash)
 				continue;
 
 			entry->hash = 0xffff;
@@ -655,7 +654,7 @@ void __mtk_ppe_check_skb(struct mtk_ppe *ppe, struct sk_buff *skb, u16 hash)
 		}
 
 		if (found || !mtk_flow_entry_match(ppe->eth, entry, hwe)) {
-			if (entry->hash != 0xffff)
+			if (entry->hash == hash)
 				entry->hash = 0xffff;
 			continue;
 		}
-- 
2.53.0



