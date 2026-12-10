Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912028;
	b=rEsZF9ND+l0PTt/EvR/uXi+wDiYhwe6HWP3WvfODyB55bvQ1xwmM8c2z7w93sdeZQBmA
	 yGOLoISByGXSPPUFg1UKr41q8IAX/9kHyrV58+vZHSELX/ATRx3/oiumbTlzsJOo4Cf2X
	 DR3ORsxrdWBp4yaCk7VSFGzzWUpzxQFKGKB8dh9JPECx4HKXMXlAnTgRy+IOMMYy9FfV8
	 CbP3i8UBSGpHLWynD9WD453goXuQcGkmWPWYvVLTZ09zmYMwWodQ7KQE6iMaTsOCo1T9D
	 kZYVMjwgw3cV2KI/M0l5P1JGCn86FqSaV7jh1BCnB64R59aOu5bQY42plPxOcDA5ZRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912028;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=moklwQigevEuA3FqWf5xPwxOx6Zvbf5yOWgs10mct/Q=;
	b=m1qIM3IuoD5+gBunMVy0dIa0ywmGjxfm07yFacNuVs98e/LNvGBXOQkPrL8H0JkR1J2B
	 jAcKGUNOhQwcqrfvP51/4uXhjkb7fZN5HC/PGV7xAXO/9YhRiJ4VSX2bpC3dF2cDehdZw
	 5EqoPEud7J3u2jCj/r4UB1D+Zk72ft1zpO/c/yWRA3xNrshHMuYmrTidzEzJEIKKhsTMA
	 7fUojIMwuXoTXihA0i5MYWs7iLxwHtBY82eE6F/KMTONF1h4zB8IVs3P8Kyy7b/e3TC68
	 tpVCYuAUdbs+WG4FghRYYHLO/RSd8FanPe6TN9U8Lo25IBWes2DrdrbH+4I74uw66pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="MdoeznO/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BAC606A325;
	Thu, 10 Dec 2026 14:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MdoeznO/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B01881F00A06;
	Thu, 10 Dec 2026 14:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912028;
	bh=moklwQigevEuA3FqWf5xPwxOx6Zvbf5yOWgs10mct/Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MdoeznO/rNbKoDWd2c/2OwGvQlqxj8GqFkBluM+U1971xcwDhjSkfKMR7UK3VNPYf
	 qXVAKegwVwOFKwUtF5tAgVObBJHJpwlpNXhFwlzw8v4olBAYKl3YcWc/CNDcFUV8LK
	 RtMKZ+Xk7OT0beJFKcmNI9jd76bQaZisBuGaWg3o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 169/588] Bluetooth: hci_h4: Ignore the RFU bits of the ISO data load length
Date: Thu, 10 Dec 2026 14:34:01 +0100
Message-ID: <20261210134036.451937285@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_h4.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/bluetooth/hci_h4.c b/net/bluetooth/hci_h4.c
index 86f809018062f..ae0224b36aceb 100644
--- a/net/bluetooth/hci_h4.c
+++ b/net/bluetooth/hci_h4.c
@@ -120,6 +120,11 @@ struct sk_buff *h4_recv_skb(struct hci_dev *hdev, u8 *alignment, u8 *padding,
 				/* Double octet variable length */
 				dlen = get_unaligned_le16(skb->data +
 							  pkts[i].loff);
+
+				/* The top two bits of the ISO length are RFU */
+				if (hci_skb_pkt_type(skb) == HCI_ISODATA_PKT)
+					dlen &= 0x3fff;
+
 				hci_skb_expect(skb) += dlen;
 
 				if (skb_tailroom(skb) < dlen) {
-- 
2.53.0



