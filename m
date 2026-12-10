Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910633;
	b=ffFiJmdZ1ECVL/3RbL/QF3dKsd4dk8lyrsZy01qwL+/mCxeTIFrws9NGBATEIOQvzcNC
	 Nl3u7MpSSjysvlsIGqs0F2N4mmDlrvqQBqOXThRBSzq2Zt7dfr4awBB8Jt9d4nKBATj74
	 TJ9XA4aWfNiivKdvQ94ZleDi30FUshVIbrF2XHSsTcS0eDb3NarenCmwxwjlHw5oFXjae
	 bpaCPGfUbaVYgusx7TevuTwQlwI6+QrFg4mFucvgVXrKnY0U/slr3YZGjr9jhl3RVIWzS
	 iXnenTWutgB+lt3V5awaCkWVy2EFzOtlVmeB+Eoog/XOoNoXuxVRILXCrvUjU/W+nNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910633;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+0BiqyvvZ/gNE5xSXLMS4l+uQzIN0eRElydszaK8JbA=;
	b=cHrvwinxhg9YzhWWaKFn7rGOOlACXrncKttVqIYQmnCRKs9k+j4dX+Qcj1IEtjVzxwDh
	 43FUlqHiguRJo9UmAtR8AbEMD4MPT6aY3sB+rlsHE1uaPVzss59Ln2W9uqoV2FOR3wmYD
	 a5BURoxbPITjn8gSviuIahkthVsSYqNaXHeO+NrgwmnCsNYabw5fJJiCu1JF+YIxrsCAS
	 R0jLznFX8hSnvU5tikvAAKDbr6lAWGtw48zuMUExLaVLNyuMV4hw9Rj0KRBuwrajhVVCK
	 mZZy6IyZ6VpqmaaLEQS5Ral2GveNXhY1V5FGIXF1Lk2mrWoHRAI9to2sGrxHy1vJJpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ppZ9o8oT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 871DA606A31A;
	Thu, 10 Dec 2026 13:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ppZ9o8oT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD80A1F0092B;
	Thu, 10 Dec 2026 13:50:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910633;
	bh=+0BiqyvvZ/gNE5xSXLMS4l+uQzIN0eRElydszaK8JbA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ppZ9o8oT8awtmVwig9i6Vn5egpKjIs3QT+gIryauCp6E8AFvr6KO45KxMAbohuGsJ
	 wPy21J/ml3PSUC5/n1SGZTMWmFt1BOW8XGTlVDZ2fxeNYl1b9g+ooH/vd3SOJyHgqW
	 KSDKLDM7cJ9siP2r5Ty+1vsKJp7dUo5MHQHPjgS4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 182/509] Bluetooth: hci_h4: Ignore the RFU bits of the ISO data load length
Date: Thu, 10 Dec 2026 14:35:29 +0100
Message-ID: <20261210134028.189715080@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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



