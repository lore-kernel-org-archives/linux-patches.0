Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438363;
	b=sRhkLyU492YnqN+9QfqUTAWjamCm/iaT5guuUsPnwsTLxaRrOzEXiEfMW8bNDRsPcJpU
	 +H35RyDdfFLw32Qb0hHvqEWgKZSRGD4xHjv8lDltyNozt3+jREcCEugNKwAKXztafnRAN
	 0BRW5H0WR+fMSuZh8uEKNXBMOeJotNzrXGsdkgjCSrToOzgf+fuEa0AzJ47AIJX8GQxWx
	 /A5oNgofk3Oibrs4jijI03M/GNxROty+VRffAuUaOktXrdAGbXnROZSJHZzNk0/qtzNZf
	 m4AZOKRfj7OlcQXz1f4BpaluNOvrxyEcQzfFq0DA6YjZMP2PdWtiBWrCxxX+YNG17eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438363;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=geMXhnnINZ+3G/+pRMZo6Vg0TcDOuy34p8Ky2bV5rHI=;
	b=4qjSOwa0FR1D2Ve07Ju/M3J9dVnGudFy/7YrZeWEYtCEDQyGhXI9/Ey8/J/ghaI04A94
	 vRpnrb77QSwUit7dE/FMBAr6yy9x+ixMavb9k6+MRtKBRvH5TJorhfet5E69goRYj72DO
	 dTpKHBLJwslB4Tg82rPbuBdjm4/Qu4hL8+Ajw7lRnJ6fWwPjpmROUe6a0XrSvQBCdINHv
	 t/KSkn7+n17sfRXvEiJ2Zz8bF8oxDGSkgxH34PSmCTNbeEz7riDjtqvXtRUhabRTV3MOY
	 TBOaj0CymIxUR62S51c1pGGH2QJlm07DolHDGQ/PpAwZx9L7ydh7Ikik4Vj40rpvzjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Cuqk/cYW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEC8606A31D;
	Wed, 16 Dec 2026 16:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Cuqk/cYW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1C741F01562;
	Wed, 16 Dec 2026 16:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438363;
	bh=geMXhnnINZ+3G/+pRMZo6Vg0TcDOuy34p8Ky2bV5rHI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cuqk/cYWuCkOThvRjVS2UR89djOk9Kx7cAL8MUTJA0V65jShVXD8ZE229O9I6U8Q2
	 32VAGeeUJXhC035ylCfbjUKLcimwBlaQEoPB1Iu1U0ygEMx949gYQ+lPBKDGGdtmMJ
	 d0fALO8bgBagjCPabyCxcdhVZWrkYS2pTrVhXxnQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexey Charkov <alchark@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 317/986] net: via-rhine: Stop the NIC on platform device shutdown
Date: Wed, 16 Dec 2026 15:42:56 +0100
Message-ID: <20261216145336.935554541@linuxfoundation.org>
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
index e56ebbdd428d5..dbbbaf7f20ac9 100644
--- a/drivers/net/ethernet/via/via-rhine.c
+++ b/drivers/net/ethernet/via/via-rhine.c
@@ -2461,6 +2461,17 @@ static void rhine_remove_one_platform(struct platform_device *pdev)
 	free_netdev(dev);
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
@@ -2580,6 +2591,7 @@ static struct pci_driver rhine_driver_pci = {
 static struct platform_driver rhine_driver_platform = {
 	.probe		= rhine_init_one_platform,
 	.remove		= rhine_remove_one_platform,
+	.shutdown	= rhine_shutdown_platform,
 	.driver = {
 		.name	= DRV_NAME,
 		.of_match_table	= rhine_of_tbl,
-- 
2.53.0



