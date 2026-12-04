Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387707;
	b=Tqd2tLEpZ8pRfVPAz91Diht7o9zDelXF/s/+4rDgDY5hDgP3NVGpY36NXcga0CpDofi5
	 AJfvWr11nTPTSmx0yLQGVr4+v96PTdLlrZfHlPy2eWwhwh1WbCz5Qmn96y3NbED4PbyOp
	 FZ4c1C0HJ5DwzCbwUsB4x7/5mhEZZ4CAiUn50SCGivBf4l68dijdoou4qwCa/GONj9X44
	 ihNnYvkt0XkGrN7bEmP5/WAXvW7S4bXaX2yYo+W5kLxXWrg6LP8esgqiUcicD0TqSUbOm
	 33k3tRenfxgf70YRoQFCGiS8X7TQtdPb1M2EPH3OJIfXzQwiVtQDJPWtmS6ZYXbz2XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387707;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YtJWrmoGlCZ5VQnXiDatXDIuyIql+t+COf6bKz0IZNM=;
	b=brGGcAqqJOtvjh1bjf+oTeRuzeyBFLOCLa4+TGylLprsJ4RKAZ0XGRjXz14eMttLDa0O
	 nlkejTeJKcyaelyQk4q9nHXgmWJRLFpnXQgM+ldYcjp9PtTIOs/AneWnVoKISxluZTKai
	 +FvU77LmLY0DaBwMzhGlO2jw8ta+mledcuQe4NDfzBL+cf60tUUGgWXChAoXJLs9mKdpZ
	 i0sXT3Tj25oRb8nm73mgCbmZKY0SeCBneB/GOcX2UxJfEeNOI0K11Mf7G/JbRsxl33X0V
	 eBsoCyF+sn3KPyRNJINWR5JW64BtBeE2U7gq+poMcBbvG0AbqMDgqYP1lyMqwQGnmJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yWMwmPnO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43306606A322;
	Fri,  4 Dec 2026 12:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yWMwmPnO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0B751F00897;
	Fri,  4 Dec 2026 12:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387707;
	bh=YtJWrmoGlCZ5VQnXiDatXDIuyIql+t+COf6bKz0IZNM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yWMwmPnOXCaRYKmSMj7CtvvPwIUoYQb/5iXDnPul5jmkNVWAFxV61NjTIIMaNT7Mj
	 AR73ZJGAhHCXK6/9eU/ee+FbKfkUlXUTeNGi8ROvIYDdcdVn24AadMY9esjfiwaXUp
	 iFKS1lNzqK4q6fhAZIG5I7/hJHxZObidkN6CC4XM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	moosager <moosager90@gmail.com>,
	Devin Wittmayer <lucid_duck@justthetip.ca>,
	Felix Fietkau <nbd@nbd.name>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0356/1059] wifi: mt76: mt7921: check drv_pmctrl return in the PCIe reset path
Date: Fri,  4 Dec 2026 18:58:07 +0900
Message-ID: <20261204100653.489498023@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Devin Wittmayer <lucid_duck@justthetip.ca>

[ Upstream commit 75673ab3c0e4186628e0a76b94443cddfbeca255 ]

mt7921e_mac_reset() ignores the return value of
mt792xe_mcu_drv_pmctrl(). When the driver-own handshake fails,
__mt792xe_mcu_drv_pmctrl() returns -EIO without reinitialising WPDMA or
clearing MT76_STATE_PM, and the reset carries on: it writes the
interrupt enable registers, cycles NAPI, resets WPDMA and downloads
firmware to a chip the driver does not own.

Return the error instead. The call is the first statement in the
function, before any teardown, so nothing needs unwinding.

Reported-by: moosager <moosager90@gmail.com>
Link: https://lore.kernel.org/linux-wireless/anG46qbvCqCHGF-f@fedora.fritz.box/
Fixes: dfc7743de1eb ("mt76: mt7921: refactor mcu.c to be bus independent")
Signed-off-by: Devin Wittmayer <lucid_duck@justthetip.ca>
Tested-by: moosager <moosager90@gmail.com>
Link: https://patch.msgid.link/20260809012309.43657-1-lucid_duck@justthetip.ca
Signed-off-by: Felix Fietkau <nbd@nbd.name>
[ sashal: Adapted the call to the older name mt7921e_mcu_drv_pmctrl() because this tree predates the rename to mt792xe_mcu_drv_pmctrl(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/mediatek/mt76/mt7921/pci_mac.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/pci_mac.c b/drivers/net/wireless/mediatek/mt76/mt7921/pci_mac.c
index cb20ddcad137c..120cc08ae7b44 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/pci_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/pci_mac.c
@@ -71,7 +71,9 @@ int mt7921e_mac_reset(struct mt7921_dev *dev)
 {
 	int i, err;
 
-	mt7921e_mcu_drv_pmctrl(dev);
+	err = mt7921e_mcu_drv_pmctrl(dev);
+	if (err)
+		return err;
 
 	mt76_connac_free_pending_tx_skbs(&dev->pm, NULL);
 
-- 
2.53.0



