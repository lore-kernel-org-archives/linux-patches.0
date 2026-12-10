Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912022;
	b=btglRr5fXunGAKrVTGgkiRqid5LZOEdREVrSXnkjEIZyK4wpLCFMru808FGmImJC2ltV
	 IqMe5rX0NZqx2CH4bcyfA+3U/rXkDw5nf/GVuzOOmOChv2ADaArNorXV1v1nSo/1aMOKm
	 369OYlrrdTFcD2KjhKb2IvHRvC0GLiZeMumtUPFenVuoHI68ZBv7ixQ51DyzPPCCM00VS
	 aa/7FxaRX2RiioMT0FP2ln5JP27rn8c6b+hn3Vgb9Wzo1pbucjGS6m9OGzb/9WZj1xr48
	 UJjOseFcLHj8EVQMTSsTm04TixB86+ojnvO/KxWkKgZyUIVlEV45lEwjB0dHVwY4RjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912022;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HBB9cAyGytunveeFXzRXY7QQQQkgmg82iy8n9Qew6pc=;
	b=l3y21IVU2Wln73kIqCk32/t5Hi5AZsfzy0TBeHwkMMr8ZhErXKc1TeUtQABznO6kSbpv
	 cFmhgOn/z6xzeLyOgMbmBAzxiBUTloxD0g18vfnCFYDxVNpkmNXn7nKoEHJ7eEa2zo3vy
	 D08LTsaMc3qeknFzOHnZY//JPdfxbBcf3POOcLDuUTb9tMsDKEHlWoikZRGPLkExKyV+q
	 Sms0PiVXn3qUA86mlQg03VztC5kxVWwC78/84rooVGObYx7vUfRWekhcFn7MpKDTW1571
	 Xo+cYCAOPH4nzz+uivL/gqDIO1aChqA/gwEgsjKecL7AUDRS6Jh3V0iKACwL52ty+4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bvkRCJgk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA8F606A331;
	Thu, 10 Dec 2026 14:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bvkRCJgk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A45F1F00A11;
	Thu, 10 Dec 2026 14:13:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912022;
	bh=HBB9cAyGytunveeFXzRXY7QQQQkgmg82iy8n9Qew6pc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bvkRCJgknLdZkDyHzUWyRHBIZVo0CDg6LZzeeZYkOhAl3sRvoZhTNHzMThiXLeNEw
	 aMqgs75tLW4X5wKDc4ZrapL0Hu7YHLq/YLlDw8eVnrwCs5f97Q3+w9akWAqn3s1mWh
	 Zn6f7hm5f1+5+kXaqTN0TDbj5Tqav8Q5brISpTOI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+ff30eeab8e07b37d524e@syzkaller.appspotmail.com,
	Aurelien DESBRIERES <aurelien@hackers.camp>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 167/588] Bluetooth: hci_uart: Fix NULL deref in recv callbacks when priv is uninitialized
Date: Thu, 10 Dec 2026 14:33:59 +0100
Message-ID: <20261210134036.398460689@linuxfoundation.org>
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

From: Aurelien DESBRIERES <aurelien@hackers.camp>

[ Upstream commit 902fe40bce7059722f7ffa1c378e577675cf1918 ]

When a fault is injected during hci_uart line discipline setup, the
proto open() callback may fail leaving hu->priv as NULL. A subsequent
TIOCSTI ioctl can trigger the recv() callback before priv is
initialized, causing a NULL pointer dereference.

Fix all four affected HCI UART protocol drivers by adding a NULL check
on hu->priv at the start of their recv() callbacks: h4, h5, ath and
bcsp.

Reported-by: syzbot+ff30eeab8e07b37d524e@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=ff30eeab8e07b37d524e
Signed-off-by: Aurelien DESBRIERES <aurelien@hackers.camp>
Assisted-by: Claude:claude-sonnet-4-6
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Stable-dep-of: 59d19fc7eced ("Bluetooth: hci_h4: Ignore the RFU bits of the ISO data load length")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/bluetooth/hci_ath.c  | 3 +++
 drivers/bluetooth/hci_bcsp.c | 3 +++
 drivers/bluetooth/hci_h4.c   | 3 +++
 drivers/bluetooth/hci_h5.c   | 3 +++
 4 files changed, 12 insertions(+)

diff --git a/drivers/bluetooth/hci_ath.c b/drivers/bluetooth/hci_ath.c
index 8d2b5e7f0d6a3..b4a1bcb23218e 100644
--- a/drivers/bluetooth/hci_ath.c
+++ b/drivers/bluetooth/hci_ath.c
@@ -191,6 +191,9 @@ static int ath_recv(struct hci_uart *hu, const void *data, int count)
 {
 	struct ath_struct *ath = hu->priv;
 
+	if (!ath)
+		return -ENODEV;
+
 	ath->rx_skb = h4_recv_buf(hu, ath->rx_skb, data, count,
 				  ath_recv_pkts, ARRAY_SIZE(ath_recv_pkts));
 	if (IS_ERR(ath->rx_skb)) {
diff --git a/drivers/bluetooth/hci_bcsp.c b/drivers/bluetooth/hci_bcsp.c
index 6461492cf653b..72b71448c4104 100644
--- a/drivers/bluetooth/hci_bcsp.c
+++ b/drivers/bluetooth/hci_bcsp.c
@@ -588,6 +588,9 @@ static int bcsp_recv(struct hci_uart *hu, const void *data, int count)
 	if (!test_bit(HCI_UART_REGISTERED, &hu->flags))
 		return -EUNATCH;
 
+	if (!bcsp)
+		return -ENODEV;
+
 	BT_DBG("hu %p count %d rx_state %d rx_count %ld",
 	       hu, count, bcsp->rx_state, bcsp->rx_count);
 
diff --git a/drivers/bluetooth/hci_h4.c b/drivers/bluetooth/hci_h4.c
index 1e9e2cad9ddf6..6b5383bd22b3f 100644
--- a/drivers/bluetooth/hci_h4.c
+++ b/drivers/bluetooth/hci_h4.c
@@ -109,6 +109,9 @@ static int h4_recv(struct hci_uart *hu, const void *data, int count)
 {
 	struct h4_struct *h4 = hu->priv;
 
+	if (!h4)
+		return -ENODEV;
+
 	h4->rx_skb = h4_recv_buf(hu, h4->rx_skb, data, count,
 				 h4_recv_pkts, ARRAY_SIZE(h4_recv_pkts));
 	if (IS_ERR(h4->rx_skb)) {
diff --git a/drivers/bluetooth/hci_h5.c b/drivers/bluetooth/hci_h5.c
index 9da2be1f3cc9c..2b871a6dbd653 100644
--- a/drivers/bluetooth/hci_h5.c
+++ b/drivers/bluetooth/hci_h5.c
@@ -563,6 +563,9 @@ static int h5_recv(struct hci_uart *hu, const void *data, int count)
 	struct h5 *h5 = hu->priv;
 	const unsigned char *ptr = data;
 
+	if (!h5)
+		return -ENODEV;
+
 	BT_DBG("%s pending %zu count %d", hu->hdev->name, h5->rx_pending,
 	       count);
 
-- 
2.53.0



