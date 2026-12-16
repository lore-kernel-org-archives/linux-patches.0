Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438333;
	b=KL4NU8IzRaGQrhWta5u1NmFOGlY0MLaoGOzFvxlhjt/oX+ZBrtPzkRAi775eE241SHmq
	 gN+MKaqEDutpi/zsp++sS372d3KnFYS4keUQneaM3wB2YbJSJEEMKCXZJrSNSZxQKskFe
	 rSKVqhIR85SNWq4+T8mCzKkQiT/V6w3lAnGqRSSkR0fytTo7Hzjf6VtI9Ns9REQNGM2/z
	 5k0LHZ5MBYKe2yZ1RI8GixOLfYljAhQ8bdiHEYFmZIvQicawHwiAwYIsVuIf2gkuqZ7Ad
	 urCV26iNXcQumERLc+bTGOqJtWiNR7cKlkxbU73mY/uuTbuZOXjNOCV0++P8M/X8CZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438333;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rgeeSXudmLJ1WsdqPDXuEuhB9AVpdt+yuG8jGz/snm0=;
	b=1rL68JAuaoZ/UKX8diJik6khO19c6LGbKWdHBix4+jPjWnUAdvLhmoutLzO/tgKhkS8d
	 8Jobpiqu1xeNXXrnKXs6NAM/oxYhjPJAKp6LSChtN13qCB2mMDg+4/9TYrKNVaOXQN4QQ
	 kzeOvYlX575gvpzm6IMS7TRGaROKrZMDO4J5Yv7ekf0ibdLBL4RVwA3An35Gb+y4yVstC
	 hnBfzcLYKRvZjCGqFQdRFYZWPZvh7N0CKMP6HSSsTRyEdKHlC2kDorBiUMVLygoCozZ89
	 kURwFTUTsI544vHVxBIL0aEvTCCMJIRvff5bjzbyPro0EjP0QS+1fYGITl+h53ZwNVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2Wl53SrL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81AC5606A31D;
	Wed, 16 Dec 2026 16:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2Wl53SrL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96F811F00936;
	Wed, 16 Dec 2026 16:25:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438333;
	bh=rgeeSXudmLJ1WsdqPDXuEuhB9AVpdt+yuG8jGz/snm0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2Wl53SrLzyBRey4wz37uwIfGEnO08VGD9LdrKOngoKigi0liU6zh85wZyrETDq7FC
	 KDW5qlPIUNieSl+pOyNGkk7qTs+vzaJ0q2lDfQUgtOwdbcevkcVKIwwOL50aYM7bE3
	 FEtnXCroSsUNRO214ShODP7U4W823E8Cu2AEqAUw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Ali Tariq <alitariq45892@gmail.com>,
	Muhammad Bilal <meatuni001@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 304/986] net: spacemit: Fix TX timeout work deadlocking on itself
Date: Wed, 16 Dec 2026 15:42:43 +0100
Message-ID: <20261216145336.648406062@linuxfoundation.org>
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

From: Ali Tariq <alitariq45892@gmail.com>

[ Upstream commit 0dcf21648f258d2be36def2aacc8c7ee5e15e2ee ]

emac_tx_timeout_task() takes RTNL and calls dev_close(), which ends up
waiting for the work itself. The function call hierarchy is as follows

emac_tx_timeout_task()
    dev_close()
      emac_stop()
        emac_down()
          cancel_work_sync(&priv->tx_timeout_task)

The work never finishes and keeps RTNL held, so after a TX timeout
everything that needs RTNL hangs.

Remove cancel_work_sync() from emac_down(). Disable the work in
emac_suspend() instead, and enable it again in emac_resume(). emac_remove()
runs before the devm-managed unregister_netdev(), so use
disable_work_sync() there to stop the work from being queued again.

Found by code inspection. Not reproduced on hardware. Tested on Orange
Pi RV2 (SpacemiT K1) with suspend/resume cycles and kselftest, with
lockdep enabled.

Fixes: bfec6d7f2001 ("net: spacemit: Add K1 Ethernet MAC")
Reported-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Closes: https://lore.kernel.org/all/DMO74K2MG3D7.15UUOU1O66K6N@linux.spacemit.com/
Suggested-by: Vivian Wang <wangruikang@iscas.ac.cn>
Signed-off-by: Ali Tariq <alitariq45892@gmail.com>
Reviewed-by: Vivian Wang <wangruikang@iscas.ac.cn>
Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
Link: https://patch.msgid.link/20261113132435.434615-2-alitariq45892@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/spacemit/k1_emac.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/spacemit/k1_emac.c b/drivers/net/ethernet/spacemit/k1_emac.c
index 170e657e1de07..b73e5acd4ad3d 100644
--- a/drivers/net/ethernet/spacemit/k1_emac.c
+++ b/drivers/net/ethernet/spacemit/k1_emac.c
@@ -1841,7 +1841,6 @@ static int emac_down(struct emac_priv *priv)
 	napi_disable(&priv->napi);
 
 	timer_delete_sync(&priv->txtimer);
-	cancel_work_sync(&priv->tx_timeout_task);
 
 	timer_delete_sync(&priv->stats_timer);
 
@@ -2122,8 +2121,9 @@ static void emac_remove(struct platform_device *pdev)
 {
 	struct emac_priv *priv = platform_get_drvdata(pdev);
 
+	disable_work_sync(&priv->tx_timeout_task);
+
 	timer_shutdown_sync(&priv->txtimer);
-	cancel_work_sync(&priv->tx_timeout_task);
 
 	timer_shutdown_sync(&priv->stats_timer);
 
@@ -2136,6 +2136,8 @@ static int emac_resume(struct device *dev)
 	struct net_device *ndev = priv->ndev;
 	int ret;
 
+	enable_work(&priv->tx_timeout_task);
+
 	ret = clk_prepare_enable(priv->bus_clk);
 	if (ret < 0) {
 		dev_err(dev, "Failed to enable bus clock: %d\n", ret);
@@ -2163,6 +2165,8 @@ static int emac_suspend(struct device *dev)
 	struct emac_priv *priv = dev_get_drvdata(dev);
 	struct net_device *ndev = priv->ndev;
 
+	disable_work_sync(&priv->tx_timeout_task);
+
 	if (!ndev || !netif_running(ndev)) {
 		clk_disable_unprepare(priv->bus_clk);
 		return 0;
-- 
2.53.0



