Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443007;
	b=fXO1g3tYnAJmp1hc0HAH+USDj65Kml5Ne1cy87bW5TqVvTuuHN1wQlAmSe5UaOnx3wnP
	 NoEWlJyBN+JcAfQ2J9lcdxqbi2UvviqALURWIBVDAgOq3AkN3NPyWI0sNfQTViC1Z2VDv
	 Ng1zV0Q+kpuIgTXuDdjupI4oyMt4CBYiC2n5wk7hC24YB/iiqw4CZ5asoi434skAgq8wb
	 4SDwSFj0MFuxa3KSva55/Tphr/eppzdjJ25ggtAE+SGxguS61UzRnO/hbSv3ADGFWczKA
	 JstsJwqzEF+BGTJH2AcCBncYYJVC6aBV3znkbmeYA5HbxhsgChiiHGy75OYF+8R3CTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443007;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0SkyJ8dmIzhzC0s0ZwXSUt0I/zptPfwgTZVZGer8K2g=;
	b=gVEAzh7G6sX7oZxUkdC+HjlQkMmlXlGTYghXQqiO3r9cxImqE72x5QUSMsE3auEhB/Ao
	 L0O74YSwaEVqQNb+z9vUiTzZ9Y9J5/lrvRlV6PlA8KVc71tNgdJjf1GsNbxKuMSOQxkZK
	 kXysRgzS8gtbm3yW4AlCvycFczMqccUCSnhd6qSUcGIGEGZko0uyGfOjdE1i2iDDW3yoy
	 GJg1IL+SvgSRU8UfuK316U0fuveO8QrSr7Mfw30CftLwcL+lm/F2jt6g0a1ePiAsoth4f
	 lhEFc+NHLIiF2sGPdl/+fjiIDhzICzniDVNIrQs53g8AaLnF/rDUrteYmX4H/IXPpYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qy8KiVC4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4801606A320;
	Wed, 16 Dec 2026 17:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qy8KiVC4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 058711F00936;
	Wed, 16 Dec 2026 17:43:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443007;
	bh=0SkyJ8dmIzhzC0s0ZwXSUt0I/zptPfwgTZVZGer8K2g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qy8KiVC48vpI1UYZj/tBE7Tj03wNAnmcr84YoR+uuu3T5wyrAz0GNdNlXQe8d4z46
	 /onSrEu2w0xlvWicfbM7P1va4oszQjgwTXbdxvsKmoaZY5Q9RAdiGBLBVZbo8bFZac
	 YBiKHBvWy3l+2XQGmyjFAz2Ne3GvjxO2oOVe1pfw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexey Charkov <alchark@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 237/631] net: via-rhine: Stop the NIC on platform device shutdown
Date: Wed, 16 Dec 2026 15:46:53 +0100
Message-ID: <20261216145300.432652211@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 3e09e50364907..79ae5e2d9b040 100644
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



