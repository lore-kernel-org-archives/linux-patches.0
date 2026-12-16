Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441536;
	b=Yuvdj6VyMA7cpH5lO2FgZkwvuK6iJSvs1FuCsu6kQ9csuCHxBe6e9MoxoJmEQrv/Ox9g
	 t4NiW4L2WI32hWnw0FigoJIwQ2eIIP2JW5FOoZmb9n8bm+MMXf6zFzFKTG/JdyE4TanTb
	 HkqZSqBLgQ3fYKgL7CJgNJETNtcNUrz3ATCLSww0qB7rtuW9P7bnfioXr19PaSIMBlWah
	 xWsmnpYilzLBJRrA+ulD7z0x+1Qnwa8vbhNWdpg+P7UuLZOxijirholQKuRM+kTgEOJ7e
	 ZHurFxiWm81iRw+o5ZoZKh6AARqdrG97BaoMlDg+4MJBfFK4WncMaFurAuA/g73t6CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441536;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HtCh5e9YHzNIbZ9h6sQrx/GyjiZIUxqRbQBt6sAI6xI=;
	b=cCMY9tLBXzFGJfVyDeU5GqyKNu7tD4BAfay3a4CDe8T7IY/lVxFvPbAo0S7KzI1nbAVg
	 Jrsc2HSqHy/5oRxCUqd5QrjUPFl3BeOQdbC5D+fCzKfWhW1i/7WhAoTt37Rm9BMj/7x39
	 Ke8BsOQSh1mKFS0tGzd7NYZqk+9P8qk4BME8/8crQRmamyFKFIBf4fSZPn3kC4V5c9ZqX
	 +DK2BJzGZOMrE1rYUx0URmu8QzT9DSqfXisx5Agp047vmnJ861LWDRmfLCDUUdCss+B5n
	 PzUTU4jzgY0xOVnRNTYgOZ5yqDpP7tzREACr2aiNnIfjVsK24azk4UxTUdXcGDXZatg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ll51aEj9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01234606A31D;
	Wed, 16 Dec 2026 17:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ll51aEj9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 564021F00936;
	Wed, 16 Dec 2026 17:18:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441535;
	bh=HtCh5e9YHzNIbZ9h6sQrx/GyjiZIUxqRbQBt6sAI6xI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ll51aEj9lDxrnhc6zjL4vR+rnx39sqJ/aZ0Qy+XHkZ+6c09S2cMYyEq1TgvJzY92D
	 U44F+yy+WJo9eGFL2BH4c+2RY1zvKY4t9gPJE7y1RWiXHSSXj/1qmBjRFVOjuEm7qy
	 jL1GtmeAtebvKRj3LtV8gEVUneRmiJZoLRPq22iw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 458/747] Bluetooth: hci_h4: Ignore the RFU bits of the ISO data load length
Date: Wed, 16 Dec 2026 15:48:48 +0100
Message-ID: <20261216145318.465106948@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
[ sashal: Applied the change to both copies of h4_recv_buf() because the shared Bluetooth core implementation is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/bluetooth/h4_recv.h | 5 +++++
 drivers/bluetooth/hci_h4.c  | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/drivers/bluetooth/h4_recv.h b/drivers/bluetooth/h4_recv.h
index 28cf2d8c2d48e..674b12054f622 100644
--- a/drivers/bluetooth/h4_recv.h
+++ b/drivers/bluetooth/h4_recv.h
@@ -124,6 +124,11 @@ static inline struct sk_buff *h4_recv_buf(struct hci_dev *hdev,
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
diff --git a/drivers/bluetooth/hci_h4.c b/drivers/bluetooth/hci_h4.c
index 9070e31a68bfd..de689ed62679b 100644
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



