Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433842;
	b=OUT4+Qh4GGFOQJxG9wa1tDjR0h9+1hseoeExgVcEJlG321oY6+ZADTxzJutUBB1Jj6Qp
	 +UibqmFIUj8MejsRLcvkO+PHaL4ewX7uIfLXsLozAU7vVDY/N4SBtx/Zve+/ZBbNjrGeW
	 iYyzq8sOFUOcMJjLMwxmyenj7IXPdnV9nNiKF3h1Thy4jflj7aTWiJAk1ruIWA/Kw0BJJ
	 jTJXeqJ9d2xpftuiSmB2rrEzXczhZKjlAca5iZvhX6pdj2gxRUhYB6I8fyeOknW14HNEv
	 7bsM6/CFqjSyhUpeNX0Bm+qDWM+52SqiHUhKC5eA8Ez5RMT0P8WKqXs8LQ7GdCAeeNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433842;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qJjA8aQvmRFA9uBGLHo65JedOrXAHgCLtXhCw5GzBIw=;
	b=1FViDTu9eovIAUwQxyUmDN0XQOe4qF62IiFTS1O1kwKQxYT5dXKNqsexF5O7ZbQZzWfJ
	 I+JFXXTcHCMPif5n0ErCb5Yta0O7AVWoXDYqoAFFk6VEEdDJXMus1IBqnll1idozlx5g1
	 WNv/LT2MIYWYRfKVnfnSYG++s7RFNejr6Bg+Ci/bDkVLlRUuf4qc5X7/FRe7jmPwvWU+N
	 mSK1fObaDr14y3LN0JoEm5hmNIYmrfW/bNOHlglSX6Zi7CfGQ6BIMJGmAV6skYaS1vlWK
	 DUBX99mvhJ+44bloLadPR6V+1cBHtJ2T0hjKpjtW2I0bmyEvdXQR8Eux5GjhlV4JMPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OOhsKO+m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4421B606A31D;
	Wed, 16 Dec 2026 15:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OOhsKO+m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 901841F00936;
	Wed, 16 Dec 2026 15:10:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433842;
	bh=qJjA8aQvmRFA9uBGLHo65JedOrXAHgCLtXhCw5GzBIw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OOhsKO+m+4AqzADuQZ/GbGL5I2G5KrCP4jKw/Wpy3rRNTnrfFiGpVLZyuUU78QkN9
	 GJ8didGLM2Hk49ZqYSj7hGHG654VFuYj++gwf4INfz2FbTee8XFhthhYv0TP7Thehr
	 EDJviAkm636lHPgp5HRMoJdpe//uqtP0vVCn/VvM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexey Charkov <alchark@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0340/1124] net: via-rhine: Stop the NIC on platform device shutdown
Date: Wed, 16 Dec 2026 15:41:21 +0100
Message-ID: <20261216145350.955276655@linuxfoundation.org>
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



