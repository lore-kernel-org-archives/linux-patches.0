Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384995;
	b=G+qwEBRQIgmuLPnnRtZV8aa0fA49OCH909yDg0UGNXKSnoNzMzuoWLTGjQym0TPSoXP7
	 0MN1kpu3wOYrXSiRT882AiD6xRTfc3B+D2JiUbrksAbBpm12PXw7OQI0etCf4brTff4js
	 I5Ie+fy3LqdAqUL8BXUn+QbDNvUSGnyDYV24/jgabuQxU2Q1knUfXZwoZJy0kU4TDPP/X
	 CeenlqffM8Ks2/NiDeiKd9ROqKgPEDfDk/KIY9741HcUEMMt8yEUe3E8V5xsAfXIJMjHO
	 SPkaNrYbTZyA1U32Rmk7tJtSpTuTjixJSqGaejWTwZm5lvdXguF174M/Pt8YKrBsOyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384995;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fVpljNg2c5T7kXh7u/n/FH491qdRM2A7nIi0yln9uuc=;
	b=drfSZ/8vTugiDKbqW43EEUJ4h/II1crhe6CGtRW8ScDRqN85343X3i0IGF+/Ab7zo6U3
	 A/D9x+C8+mdMIHUSL6AIGLagi8OLhJaxgoWar38axkNTN3SuYz7leFWqLypmaF2fxSFDL
	 ZQknX69o3sQbqdMcv7/Frjm367CpdBhqRN4+k41QmKtSrq+n/Q49aLZiBUP7QcTCSAbkf
	 22J3hrYMrS69/fev31uZmN8dcF6fIAxKT5TQwrEQJiup05PUf+/tVgcTCWxU3fWlNCvCA
	 ZPXLj1fwiwbIL4sgbFsucTWJ2tOm1b3Rtg276lvL4IkZwECajM7eChKy0NlO6pYjQ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dRX1CQ4S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66185606A322;
	Fri,  4 Dec 2026 11:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dRX1CQ4S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 496AE1F000CE;
	Fri,  4 Dec 2026 11:49:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384994;
	bh=fVpljNg2c5T7kXh7u/n/FH491qdRM2A7nIi0yln9uuc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dRX1CQ4Sml9dnIcE62ONnxnnlsdzDoQcbjl6rqMSgMN2Mo71/cQz3Qu1EAHbXpPeV
	 oWvKDEX/AQTETHBSzx9s0sk7vXGLF+k6XUL9z8Ow3sdWDGDv8M/vjhf7LbvQDDOMlA
	 jrTzqMsd4nRjQ8kVbqS/9FU7U3/LGhwdB63qKSCU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aamir Ahmed <elb12345@hotmail.co.uk>,
	Felix Fietkau <nbd@nbd.name>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0377/1167] wifi: mt76: mt7996: validate TLV length in mt7996_mcu_ie_countdown()
Date: Fri,  4 Dec 2026 18:56:44 +0900
Message-ID: <20261204100711.818566533@linuxfoundation.org>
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

From: Aamir Ahmed <elb12345@hotmail.co.uk>

[ Upstream commit e75897e6cb8b900d095acf6fbff1ffb026c86c35 ]

mt7996_mcu_ie_countdown() iterates over TLV entries in the countdown
event but only checks for a non-zero tlv->len.  A malformed event with
a TLV length smaller than the 4-byte TLV header advances the cursor by
less than a header size, causing misaligned reads on subsequent
iterations.  A TLV whose declared length exceeds the remaining buffer
is also not caught, so the cursor can overshoot the end.  The band
field of the event header is also read without checking that the event
is long enough to contain it.

This is the same class of bug fixed for mt7925 in
commit fc7801b7f11d ("wifi: mt76: mt7925: fix infinite loop in UNI
event TLV parsing").

Fix by checking that the event contains the header before reading the
band, and that each TLV is large enough to contain the countdown notify
payload and does not exceed the remaining buffer.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Assisted-by: Claude (Anthropic)
Signed-off-by: Aamir Ahmed <elb12345@hotmail.co.uk>
Link: https://patch.msgid.link/AS8P251MB0001CCE8D1BEE1F330D9E57AC8B22@AS8P251MB0001.EURP251.PROD.OUTLOOK.COM
Signed-off-by: Felix Fietkau <nbd@nbd.name>
[ sashal: Replaced the upstream payload-size check with a bare TLV-header minimum, because this tree has no countdown event struct or omac_idx read. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
index 276264c950a09..80f30ff796323 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
@@ -434,6 +434,9 @@ mt7996_mcu_ie_countdown(struct mt7996_dev *dev, struct sk_buff *skb)
 	struct header *hdr = (struct header *)data;
 	struct tlv *tlv = (struct tlv *)(data + 4);
 
+	if (skb->len < sizeof(*rxd) + sizeof(*hdr))
+		return;
+
 	if (hdr->band >= ARRAY_SIZE(dev->mt76.phys))
 		return;
 
@@ -442,7 +445,12 @@ mt7996_mcu_ie_countdown(struct mt7996_dev *dev, struct sk_buff *skb)
 
 	tail = skb->data + skb->len;
 	data += sizeof(struct header);
-	while (data + sizeof(struct tlv) < tail && le16_to_cpu(tlv->len)) {
+	while (data + sizeof(*tlv) <= tail) {
+		u16 tag_len = le16_to_cpu(tlv->len);
+
+		if (tag_len < sizeof(*tlv) || data + tag_len > tail)
+			break;
+
 		switch (le16_to_cpu(tlv->tag)) {
 		case UNI_EVENT_IE_COUNTDOWN_CSA:
 			ieee80211_iterate_active_interfaces_atomic(mphy->hw,
@@ -456,7 +464,7 @@ mt7996_mcu_ie_countdown(struct mt7996_dev *dev, struct sk_buff *skb)
 			break;
 		}
 
-		data += le16_to_cpu(tlv->len);
+		data += tag_len;
 		tlv = (struct tlv *)data;
 	}
 }
-- 
2.53.0



