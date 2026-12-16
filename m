Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436495;
	b=jO5vr+cUwnvnRN/srkP03VJY7fUsJUyJLjOA72EsS7cAn1TrszxLwVFdoDJB+ex/MD9h
	 uYYlB2kujQIjLRQBNh/rUgSct3TG/q3VxcEu0Jyj63uEY2RKw0QaIHyZnM3duW4xoEFMv
	 ykVEW1eVW6/kkej1iBbS/ZZ2LSQRhqaIBWnteR/y5OJzsyf96XK0b1/LpQ8GsXeb2IgA0
	 98cdnMdN40537DwSSnCnFeZv7i6My8y+wsh/tMlnE76ZFPKKYyAxrcpB/gwKA4DapdFX0
	 p2EPwNfR+lG0E9Xiw/lTN4nV9kgJI3gdIbehduViJXjdaOsPvtwvPAxOuo/gUkH4lnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436495;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TJ3/x5VRdRykvmRWiEWJ2vpMALUDkbutTKnL8qIU8p8=;
	b=WKUacu/zOjAQ63NqBUCXjOpgtjV1Pz25corblDYgEIkvQVKQ+lnKYOOwgsBrXgs8uWgD
	 5+C9krnYOAXaQjxvxs5eescEoXO/YhhsimpMAmnVrZCQojAHXII20wuPWrPwmjo8LLDB8
	 DpE3RwqXBCxX033/9m8xqwSGZSVaciDV9oKJfMBXSsythDUqfa/rH2lUb6wQZgs+tWxIz
	 GuF7heM+j9dTp7tTDVhJcgvFrDsgB3fIicd2Krp1Pq3q6AnAvVqK1tDKnyO0fXF9xNqg6
	 STkWtd3ITu5GsPKeZ8rnLcOjJxHi81I3Fezb4ajCk2iNcboOT7WLb9bpKli8Pzid4WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xgT42Vdx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06D3606A31D;
	Wed, 16 Dec 2026 15:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xgT42Vdx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 019EF1F01562;
	Wed, 16 Dec 2026 15:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436495;
	bh=TJ3/x5VRdRykvmRWiEWJ2vpMALUDkbutTKnL8qIU8p8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xgT42VdxVASFYZ2hGeKIthQ5kJ9MNrGNYfru2vDAFAN5MB3rP3cPFdYVvRa6Am78o
	 ot0hnROAYfAPUCtceLnCAoeYT+TEE0Fx/j+2NEBDGI7Qmhdwk8Dv93BUQzVS8b9efs
	 25Y9mTfEUp+TQSY2uBJ78ZanlOsfJB5qEl8/UZrU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhao Li <enderaoelyther@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1077/1124] Bluetooth: hci_serdev: serialize flush with transmit work
Date: Wed, 16 Dec 2026 15:53:38 +0100
Message-ID: <20261216145409.779079602@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Zhao Li <enderaoelyther@gmail.com>

[ Upstream commit ee43bade37c4578b52a76cf0cdb199d3c0019506 ]

hci_uart_flush() runs on HCI close and reset and frees hu->tx_skb while
write_work may still be sending the same partial frame. The worker can
then resume with a freed skb, or both paths can free the frame.

The tty flush has stopped write_work before freeing the partial frame
since commit 1b0d946d6f08 ("Bluetooth: hci_uart: clear HCI_UART_SENDING
when write_work is canceled"). Do the same in the serdev flush: disable
and drain write_work before releasing the frame, and hold
HCI_UART_SENDING meanwhile so that hci_uart_tx_wakeup() only records
HCI_UART_TX_WAKEUP. Then re-enable the work, release SENDING and replay
a wakeup that arrived in between.

AI assistance was used.

Fixes: 82f5169bf3d3 ("Bluetooth: hci_uart: add serdev driver support library")
Cc: stable@vger.kernel.org # needs adjustments for <= 7.4
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Stable-dep-of: 62fd917f6d2d ("Bluetooth: hci_serdev: stop write_work before closing the port")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/bluetooth/hci_serdev.c |   19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

--- a/drivers/bluetooth/hci_serdev.c
+++ b/drivers/bluetooth/hci_serdev.c
@@ -97,17 +97,26 @@ static int hci_uart_flush(struct hci_dev
 
 	BT_DBG("hdev %p serdev %p", hdev, hu->serdev);
 
+	/* Stop write_work and hold SENDING so wakeups only set TX_WAKEUP. */
+	disable_work_sync(&hu->write_work);
+	set_bit(HCI_UART_SENDING, &hu->tx_state);
+
 	if (hu->tx_skb) {
 		kfree_skb(hu->tx_skb); hu->tx_skb = NULL;
 	}
 
-	if (!test_bit(HCI_UART_PROTO_READY, &hu->flags))
-		return 0;
+	if (test_bit(HCI_UART_PROTO_READY, &hu->flags)) {
+		/* Flush any pending characters in the driver and discipline. */
+		serdev_device_write_flush(hu->serdev);
 
-	/* Flush any pending characters in the driver and discipline. */
-	serdev_device_write_flush(hu->serdev);
+		hu->proto->flush(hu);
+	}
 
-	hu->proto->flush(hu);
+	/* Resume TX and replay a wakeup recorded while it was stopped. */
+	enable_work(&hu->write_work);
+	clear_bit(HCI_UART_SENDING, &hu->tx_state);
+	if (test_bit(HCI_UART_TX_WAKEUP, &hu->tx_state))
+		hci_uart_tx_wakeup(hu);
 
 	return 0;
 }


