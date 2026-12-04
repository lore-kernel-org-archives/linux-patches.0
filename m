Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382141;
	b=KggNCYywsZ7F+Flm0kayYgdgzsBKtZSFm1WZN1ggj3CSO0T9ekeMfHCo2zzcmWXR9WgP
	 8AjDbSOVFhVWGv8B6N3gDdWLTYbIgQ+tHlsN3Tv/ZVgOIl9NkE3ifg9GQFgDkLfoSEPfE
	 94Ch1ZHyZZb0WsAjCxr0LRowIAEmsEGXfDov4P/GJs1m+hRjXcLVMr6SJPZdM342ccufN
	 Wi9LDBlqQTWvePjKwgI/jtuahpIiDwN2FKZRCNERNvgbFaaDuuDE1tXlmmvWDo0/nut35
	 RpbcE5VhYtb3ST81Z6DU3I9LvlGCoQBzmnN1C5krvBxcbnG1kRifTnaPEiIpa2b1Bew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382141;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aWGpvLUUo3izV7iyvgMeyxAFupb+bJX+DmEos930RXk=;
	b=SU9mO26hx9H7bq41owZLqzevmVeIwniCDnLYnJ2eBQ7VP53LSucs5iS8ZeQ6neWNOFG/
	 S8t9mNQ32vnS4pygjXEd4OcopB+xx7p83Qply0eiEzmf/h600j+wuFO6uJI8rl9dtYgdu
	 OQ94GaeKHEcxa2yjM8X/giyh4WGdt3wZlZh8ROl3oxilxZbJopUQ5Ray2MsFjZx1FARj1
	 qYkai6Z92+KLqsFNDWUGM1nFoiGCU80qVx6cKZ4iAfjIBJgjGrdAep8KJk+5R+RzpVGs6
	 MuwsUm2ThHpW8kynq5Gj5sOEVMn38tjDJkMHZlJsSzRrnIgpV5MJT6+KqcAzXTkBLUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="APr/WueU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E91606A322;
	Fri,  4 Dec 2026 11:02:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=APr/WueU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 475B51F000C2;
	Fri,  4 Dec 2026 11:02:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382140;
	bh=aWGpvLUUo3izV7iyvgMeyxAFupb+bJX+DmEos930RXk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=APr/WueU11BuKBB46a7Jb8gTcglZBWZALrnF7+2lvq7CwAFWIxBOqk9uOoy3p6ZdF
	 bubIgQhtw1vr/hH53EK4ISmkEVhkQxZ3/TW1XO5KEWp2lCbV4J10b2UIZzcMt9nMSN
	 u3BgGrYqzqNzZUS+EDxuVOTQW1s+acrcasy7Xz/g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 327/703] net: dsa: tag_brcm: fix link-local detection with a prepended tag
Date: Fri,  4 Dec 2026 19:03:46 +0900
Message-ID: <20261204100636.484573260@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Florian Fainelli <florian.fainelli@broadcom.com>

[ Upstream commit ae8e5ef9fa9eeaf4ee0a9a9bde0fc63023d9b154 ]

brcm_tag_rcv_ll() checks eth_hdr(skb)->h_dest to avoid marking link-local
frames as forwarded by the switch. With a prepended tag, eth_type_trans()
sets the MAC header at the start of the tag, so the address checked is the
tag plus the first two bytes of the real destination address. Link-local
frames such as BPDUs, LLDP or EAPOL are then not recognized and get
skb->offload_fwd_mark set, which keeps the bridge from forwarding them in
software to the other ports of the switch when it is configured to do so.

Read the destination address after the tag instead when the tag is
prepended. Tags embedded after the source address are not affected.

Fixes: 762e7e174da9 ("net: dsa: tag_brcm: do not mark link local traffic as offloaded")
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
Link: https://patch.msgid.link/20261118184004.1916105-1-florian.fainelli@broadcom.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/dsa/tag_brcm.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/dsa/tag_brcm.c b/net/dsa/tag_brcm.c
index 9d2ea75dcb269..e8c8369b8d65c 100644
--- a/net/dsa/tag_brcm.c
+++ b/net/dsa/tag_brcm.c
@@ -149,6 +149,7 @@ static struct sk_buff *brcm_tag_rcv_ll(struct sk_buff *skb,
 				       unsigned int offset)
 {
 	int source_port;
+	const u8 *dest;
 	u8 *brcm_tag;
 
 	if (unlikely(!pskb_may_pull(skb, BRCM_TAG_LEN)))
@@ -176,7 +177,11 @@ static struct sk_buff *brcm_tag_rcv_ll(struct sk_buff *skb,
 	/* Remove Broadcom tag and update checksum */
 	skb_pull_rcsum(skb, BRCM_TAG_LEN);
 
-	if (likely(!is_link_local_ether_addr(eth_hdr(skb)->h_dest)))
+	/* With a prepended tag, the MAC header set by eth_type_trans() starts
+	 * at the tag, and the destination address follows it.
+	 */
+	dest = offset == ETH_HLEN ? brcm_tag + BRCM_TAG_LEN : eth_hdr(skb)->h_dest;
+	if (likely(!is_link_local_ether_addr(dest)))
 		dsa_default_offload_fwd_mark(skb);
 
 	return skb;
-- 
2.53.0



