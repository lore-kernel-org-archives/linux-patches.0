Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443411;
	b=Hs2lbgVRPGeF/OQHiubyVU/m+PuwvkErVBDCgzYhkVfyAxvS9ZMNeElFTvv81Rseya8b
	 ddoejXNb3/TWtRxp8jw4q63cKt7k+u/SjIBnNWhqxqSJHsfQc11nPAuDRwXs30J2v2qqk
	 sR1bY7AgWVS50IQZtp+8NJP2YUEqQIXA376wp9/1sKic1VycUIu2Z6lWTn6m5xKBmIa1X
	 F6pI0Rgq4EOqR1nFuc2HU6HTaQJPTgzM2M+sU9s3JqsweY6pPPM2qR+ayD8aRnObZ3jaX
	 34af/dpZh0HZgIANgmaHhrFIbXQ7pu+8rCGyhRgZ2hmYZtePrzeIDdPkulTskg2PAig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443411;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T4cu+EcL2/Jt6Gu9qI3wP2jXz5XiMc777f+7kyZQRRk=;
	b=f/CmlG4UKzENySUr2zfADRJR7iDOJcfpr5vMuyjDclq8GtfqTzgnn929raLMYmNZmfpB
	 nNNGUoqQe833HL01OrPGeir6p0Vw/DDs4TUrq0Hkx00PD8pTkEk/fYlWVdrVoDEIwI6cO
	 tTu4B5NV0fERQ6YkXdVj4uFmvMXWSl62HLcZYK2Yd+pBbDIAluYEhE8Kzd0LV2XcsNNxa
	 9OaS2/3L1osnHFcOaIQSH25UrLCI0ti78zI8oE66zfo4jzWl/CzVtaJMZSm4wf/rEC2R+
	 wF4UXmMNAaSPCRMI2vrxTqKyRrrBiKb8erzxNyC7Sc+3ODkvvgWi6ZrCOPat0EMvSTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I2uK3OD+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D0AB606A31D;
	Wed, 16 Dec 2026 17:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I2uK3OD+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFEF11F00936;
	Wed, 16 Dec 2026 17:50:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443411;
	bh=T4cu+EcL2/Jt6Gu9qI3wP2jXz5XiMc777f+7kyZQRRk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I2uK3OD+8Gzl6INZJBE3TmBFFxC9Pz7D5llvu6Qf6aFId/Fq5onoAHF3DPzWlvYWf
	 wK9UsGL83PxOF+y1MG+z++48Gh67lZ7zi1xvHWdZUXbMqQVuIkm9Qo9LeYAdVaWwYb
	 db7jQJjOFA80QGjHn+vmeH9AGrMInuZ2TJOj2C4A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 377/631] Bluetooth: hci_h4: Ignore the RFU bits of the ISO data load length
Date: Wed, 16 Dec 2026 15:49:13 +0100
Message-ID: <20261216145304.069740012@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Simon Mikuda <simon.mikuda@streamunlimited.com>

[ Upstream commit 59d19fc7ecedc1156af8f27e428c16076b20977b ]

The length in an ISO data packet header has 14 bits and 2 RFU bits, but
h4_recv_skb() reads all 16. Some controllers, for example an NXP one,
set the RFU bits in the first ISO packets after a BIG sync, so the
packet is rejected and the rest of the receive buffer is lost. If that
holds the Command Complete of the second LE Setup ISO Data Path, the
second BIS never gets ready and its channel stays silent.

First bytes of such packets, handle 148 and 149 with length 108:

    94 60 6c c0  (handle 148, PB 10 and TS 1, length 108, RFU bits 11)
    95 e0 6c 80  (handle 149, PB 10, TS 1 and RFU 1, length 108,
                  RFU bits 10)

Kernel log of a failing join:

    Bluetooth: hci0: Frame reassembly failed (-90)
    Bluetooth: hci0: Frame reassembly failed (-90)
    Bluetooth: hci0: command tx timeout

Steps to reproduce:
1. Start a broadcast with two BISes on another device.
2. Join it with such a controller on H:4. Often there is no sound or
   only the left channel.

Fixes: ef564119ba83 ("Bluetooth: hci_h4: Add support for ISO packets")
Signed-off-by: Simon Mikuda <simon.mikuda@streamunlimited.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
[ sashal: Applied the unchanged patch to h4_recv_buf() in the Bluetooth driver instead of the core. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/bluetooth/hci_h4.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/bluetooth/hci_h4.c b/drivers/bluetooth/hci_h4.c
index 1d0cdf0232437..c11db649b3acc 100644
--- a/drivers/bluetooth/hci_h4.c
+++ b/drivers/bluetooth/hci_h4.c
@@ -238,6 +238,11 @@ struct sk_buff *h4_recv_buf(struct hci_dev *hdev, struct sk_buff *skb,
 				/* Double octet variable length */
 				dlen = get_unaligned_le16(skb->data +
 							  (&pkts[i])->loff);
+
+				/* The top two bits of the ISO length are RFU */
+				if (hci_skb_pkt_type(skb) == HCI_ISODATA_PKT)
+					dlen &= 0x3fff;
+
 				hci_skb_expect(skb) += dlen;
 
 				if (skb_tailroom(skb) < dlen) {
-- 
2.53.0



