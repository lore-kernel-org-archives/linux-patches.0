Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444754;
	b=JwIeHUg+ZpNqbDG7vO/92iV+B0MzmnkII9SOiFZFr8+SUzHsCwLMSzhWnunugcAI2WWA
	 KjLyRjpQ2MKhF6cZQWYUbI59uupZ0euHDVG/lP1FrgPjDEkQLVvqLdVIUHfr1gZNMzED+
	 FRtbDAuo+8FIfmFXMN0g1Siwp3wXJJ92BnaelBXD+qL770ov/XuqwbSeSxVQfShSS1lMs
	 Iu3cftgifFYwqsRzDblXsInVuCm4e1oHADZn6dBJTB4B+eHgZgcI1MbuOc8teadt9D7UO
	 3VNlyRC+qHVLD+nCKEP86VVBTR1dGH4KeZfy6DOkP7e/gcRIr7Xc3i6mwygR8+MgO4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444754;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FCZkJeE7YgVmHEwQ94dZuXkcelyN0LqCV3gzep9eP9k=;
	b=prDLbR5Hi6I5GrtF2d/GA6IFGWLw2aLfxG8tz89qBOz/hBixhUC4mbUSbiwX247PyXeD
	 O1fS/MME96kIh3DH71Ab421NG+cN+yMYb0bO3EHzGxqZNJPHgvKQyiUdC2+QCTqh0xmXv
	 D2MzrI+xwij0DwnFLBWknI6iay0WkhRWIfJvaXyEFotLVt64YM6g4H3VOJrFDLdgfFIpf
	 ecRcJU1khGrOtBILwoIGZ/x3tu9IVkMHPlOeRK3uyiaVGkKNJMVL71x3IBkQ/NVBJGK+j
	 YZ0GguF6FOw9v8VtVVMw9FZYcmU4fMt669BMGO/1g4LmXw5VrfPLFBrLUJyqzb1Vi0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GEx3JU5G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234B6606A33B;
	Wed, 16 Dec 2026 18:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GEx3JU5G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FAA11F00936;
	Wed, 16 Dec 2026 18:12:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444754;
	bh=FCZkJeE7YgVmHEwQ94dZuXkcelyN0LqCV3gzep9eP9k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GEx3JU5GJZNVImnFULXYvYz60eYRvZkL59xcSp/KEg4rtSGCTeYrs9wYQNjiY0/cy
	 3CJZZ1Lv/qhYM22fXw90eiQGWC/66TY/fkCoBqgYToOl5c3BdvLJJD+NXdiOQtNyOd
	 k1Va2LzM96DKawn8sM3LyV9ShGFDPrfeIgCxDvoY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexey Charkov <alchark@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 220/540] net: via-rhine: Stop the NIC on platform device shutdown
Date: Wed, 16 Dec 2026 15:47:57 +0100
Message-ID: <20261216145252.257394838@linuxfoundation.org>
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

From: Alexey Charkov <alchark@gmail.com>

[ Upstream commit 3d10dc3ae1f7c85375fb25f5e32bde0adb75089e ]

Close a running interface on platform device shutdown, so that the chip
stops its receive DMA before kexec hands its memory to the next kernel.
Do it in the driver, as the platform (OF) variant lacks a .shutdown
callback and nothing else stops it, unlike for PCI, where the core
clears bus mastering ahead of kexec.

Keep incoming frames from landing in receive buffers the old kernel had
allocated: on a WonderMedia WM8950 board, broadcast traffic alone
corrupts the next kernel at random points as it decompresses and boots,
hanging about a third of kexec attempts early on, e.g. with
"unrecognized/unsupported processor variant".

Fixes: 2d283862dc62 ("net: via-rhine: add OF bus binding")
Signed-off-by: Alexey Charkov <alchark@gmail.com>
Link: https://patch.msgid.link/20261113-vt8500-rhine-shutdown-v1-1-9448ea9548ec@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/via/via-rhine.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/net/ethernet/via/via-rhine.c b/drivers/net/ethernet/via/via-rhine.c
index 0fb15a17b5472..edd5d3766204f 100644
--- a/drivers/net/ethernet/via/via-rhine.c
+++ b/drivers/net/ethernet/via/via-rhine.c
@@ -2457,6 +2457,17 @@ static int rhine_remove_one_platform(struct platform_device *pdev)
 	return 0;
 }
 
+static void rhine_shutdown_platform(struct platform_device *pdev)
+{
+	struct net_device *dev = platform_get_drvdata(pdev);
+
+	rtnl_lock();
+	netif_device_detach(dev);
+	if (netif_running(dev))
+		dev_close(dev);
+	rtnl_unlock();
+}
+
 static void rhine_shutdown_pci(struct pci_dev *pdev)
 {
 	struct net_device *dev = pci_get_drvdata(pdev);
@@ -2573,6 +2584,7 @@ static struct pci_driver rhine_driver_pci = {
 static struct platform_driver rhine_driver_platform = {
 	.probe		= rhine_init_one_platform,
 	.remove		= rhine_remove_one_platform,
+	.shutdown	= rhine_shutdown_platform,
 	.driver = {
 		.name	= DRV_NAME,
 		.of_match_table	= rhine_of_tbl,
-- 
2.53.0



