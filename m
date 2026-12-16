Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445135;
	b=gaPPcfe304k66GTNIzXR4sIzX1H5W7iW6Johvk41A6QfVQutHSHQwXrnkYmfzC4lleP5
	 6okDAMsYMm6VMVuAISYtDgV4komnaf3G138M/u0URbbe9pqOz+41MJBhV3mbpRndQVrby
	 OUjaXtl3mzFq00JL65HcPJY1kSPdfMKLGHdTHSzdDjPmYz63DBk61qfNA4FdpVnimvJc4
	 UYtz/Jd82SDonXJssQ/OH21e1eHCY1S+W1k+e47HmjmJsYT1x+OfdA7wzGYJKu45Qo975
	 f11MjZYGRmxu4VW0BjCdzEI5Nb+lachPpHL7ae+yKjrRM78NSO8APkpB78LtOR2lOKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445135;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6J/rX6m/eiHZEMd0iAepHEMdPv4Fbe1JvGlOltgr6fU=;
	b=SKmLLOUphWUMUNT+5qlKIneHZ7+JLM8Jq5JO5/FlhXkdGhmnX2m1nzBAQ2+QMvfiLB3f
	 S/ysY1bw5WZTw4JsAoAvT8GlHfQmTYw0WGJI1Fc4yr2Mun2pLtwvsLqEl/KvFPdAq7Qoj
	 SxrQWL2NiPRgKYx51ZIeNAmpXqT2q+4iD1LoRZdwUUERr4kJQQ4PLz7pctP+Gyy3ODOyI
	 G4I9hZRMyv5AjH8qFJqTYyeMe1EHMsLXrZGYbRIdg+vgr7nrnZSS26Cor9/Oo455Z9aHT
	 Z84WEdQg7EBuHjcDE2LLv8i7IZ2Gkr+ebqB0/v+kigVGeQExjGuiimt6gKuaTUrPzxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=syO1XHvl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B686606A31D;
	Wed, 16 Dec 2026 18:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=syO1XHvl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C547F1F00936;
	Wed, 16 Dec 2026 18:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445135;
	bh=6J/rX6m/eiHZEMd0iAepHEMdPv4Fbe1JvGlOltgr6fU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=syO1XHvlrH3UWo1Og7xHHD3odcYc+Xj8AwacDVjTDCJcGJXoNxeX+024YySyc1b11
	 LsLNQlSF7WLKf7X2MvOef9PZ+OyKcan4eATVErNlhWGRJhr+efZFANq1wF4WGdGs9U
	 wKtyrhOHvB9XbTuxmUNsrQ/a72Nu3/AKFlHjMeLU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 350/540] Bluetooth: hci_h4: Ignore the RFU bits of the ISO data load length
Date: Wed, 16 Dec 2026 15:50:07 +0100
Message-ID: <20261216145255.992838128@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
[ sashal: Applied the unchanged patch to the UART driver's h4_recv_buf() instead of the Bluetooth core's h4_recv_skb(). ]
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



