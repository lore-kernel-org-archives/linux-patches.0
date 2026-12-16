Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439989;
	b=cXP0nuJm+UPA/GvcWy0F7u6nfgQIAvwkRsaBJpVFJa3Q+RioL1P6TQGurGiTnv9u6DWN
	 5BDLHj4ht5sSDa52Jf+jwipLs0aMFjLur4VzMkK/HsS8a9V0FUhzMIHASDsMGJtynTaHP
	 JG0tQF47gkAi2KCuuYRqJPjpNUn+RiQvwIVeZSOdCC4bWJlXdMuPDZ6rxJYjq+PDZGctM
	 L66XkZ+2+4oJ68JC7owKBVXQ1pEUUcxX0E99dPijkyf3TvhE2QFHxZUaVW7s8t6UEfNrw
	 r/kdhS8PXbQUoJY3AjhZT7j+oqbs6Ydd0FMcLgDxBCtS21JoVv7otcbpJw3oLMyVVDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439989;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3Em1BvLujGSF6H97XC1pibg1sN+zDUc8w0q36pARWmw=;
	b=fb6Raoq2nkdA6UAnrEo5D4vUFAK19fqCLyN6Cf7QWWY9v9sFaRAeBl+ywfPQRkZuCj3O
	 VomRTFwVeWyqxdxer4DhzH5L6fmESiBPZzMVVJX0WppzSQVvblxVqXiIE3KYVa/9j7r72
	 LRaOf2K1aM2W+pHGXbO4AqSfD7lGhPkyfvunltPHz6aln/Cq4lKjswbvmrdZfk+1+1wAd
	 c1msXpdpnTb98XkeLzprIJsWvZX3zJNTHNhZiMrmU5rgDF0XJlQPi11cPqqqmvnzvdSBW
	 ibm8IsQ06Ntc8DILVdkWDF8q2qgKoM4WFpwTHNnWWtAboOtIPtzKvph9vliYcAYE84A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sCOH4zwB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE7C606A31D;
	Wed, 16 Dec 2026 16:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sCOH4zwB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A5741F00936;
	Wed, 16 Dec 2026 16:53:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439989;
	bh=3Em1BvLujGSF6H97XC1pibg1sN+zDUc8w0q36pARWmw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sCOH4zwB6iv/uCHJDUYtO8G4Do4mLk34e+rZVYMt9tTWW+dgKAqSn1FGQjAFuNTND
	 h6wosagEMnBarm+Ml85AUePg3PlepS7CWJLIEwAcITDu4eD269W0Q0966MonEe7KD1
	 dl264bZyK5Ps2fevMj9M8YGy9a5kPSX2QLOTZhXI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhao Li <enderaoelyther@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 894/986] Bluetooth: hci_serdev: serialize flush with transmit work
Date: Wed, 16 Dec 2026 15:52:33 +0100
Message-ID: <20261216145350.393170293@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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


