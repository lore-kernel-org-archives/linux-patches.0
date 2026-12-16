Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433822;
	b=pgQJzAS/Ri1/4R8vx669LCVMgXyFRKaZA4ecYaPSE99nfluTJTsMF3qlRkTvUR6HSDPY
	 yhZt6pciAEhRH6yx/V0UytXMf7xCoIwzUydRZC9hK6CCWsarTil5+sEQaF6XwqoPhOn6S
	 WOGVrgVdvkhhDy3qKFuQ77eV1nh4qN8xzI9S7CTdI1ghnMfUkE/awq9O0ZXACIxpX4zQB
	 2GPkMSa8M1iwgfywoyUnd4FUcti86I9FlknSxdnwbKWWa3YfwjWbnQadwTcPGEfOlDobu
	 Yte18dbsFPOmb+Vd0IiMp9VMI6FtunZe4fsp3s52be+ToEbc9h3Sv06ulUSPbyZIhaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433822;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dlEvcDmZYcrQ1dpJNBAY7dTukpmVquNQzGtVUvTW/tc=;
	b=yESQsrHRPugNS1SHJI5h+ZKFscWrgtOr33gciGO8X4bQ8v1V6+Hr2t/HPTtPkp8S4ky/
	 pxqVThD0345U+4sKj57+c6GqMw8nhkmMdh71EXZMx0I3Fs3HYQQRu4FCwocUPWmqPDH3s
	 qJU+dCAQytBHc4yfMHXzjxOXPG8deqGw6XcxAwuy1FqnzMWDo7zGJ8z9GeSv3H9NFZWg2
	 KZ56PH1wJKa5fKWLIL3ZV/mIiuvbAEKzhRon4lQkvfJaOlJxGzg349rygvGeTIG0q98ET
	 DDAVOAopsmfncd3tK1ZVcaTI9WuOxAcsDscZzjbGm7kXQNUuK0ZnpiOePrHMEopLL4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QTcqjJNj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6FD606A31D;
	Wed, 16 Dec 2026 15:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QTcqjJNj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 927D51F00936;
	Wed, 16 Dec 2026 15:10:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433822;
	bh=dlEvcDmZYcrQ1dpJNBAY7dTukpmVquNQzGtVUvTW/tc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QTcqjJNjYNt0pBDi/vj7xli2goeVl1vTkG/H3Vr8fqXRhjGTmKxK6O+0HaRBTtdim
	 Nc7jt9zPJ84TaTR8Mk33krxwDpnSPX1cFHAUX2fAb6Cnu0WGgA7RDQlD6JpRvgTjdN
	 OAfJ1UhZWRaVs0bIAlyQR83tlEuKN29+TD7xZtcU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ali Tariq <alitariq45892@gmail.com>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Muhammad Bilal <meatuni001@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0324/1124] net: spacemit: Hold RTNL lock in emac_resume() and emac_suspend()
Date: Wed, 16 Dec 2026 15:41:05 +0100
Message-ID: <20261216145350.561311056@linuxfoundation.org>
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

From: Ali Tariq <alitariq45892@gmail.com>

[ Upstream commit f60eae61466cca9b50690bd3f2b5b4b2397d9376 ]

The emac_resume() calls the emac_open() and emac_suspend() calls
emac_stop() functions directly without holding the lock through
rtnl_lock(). These functions rely on phy_disconnect() which reads pointer
with rtnl_dereference(). But since no lock is being held,
rtnl_dereference throws a suspicious RCU usage on
Orange Pi RV2 (SpacemiT K1) warning when lockdep is enabled.

WARNING: suspicious RCU usage
drivers/net/phy/phy_device.c:1831 suspicious rcu_dereference_protected() usage!
Call Trace:
phy_detach_internal+0x490/0x5f2
phy_disconnect+0x90/0xc0
emac_stop+0x114/0x626
emac_suspend+0xac/0x126
platform_pm_suspend+0x72/0xe4

Take RTNL in emac_suspend() and emac_resume() before the netif_running()
checks, so the interface can't be opened or closed between the check and
emac_stop() or emac_open().

Found by CI suspend tests on Orange Pi RV2 (SpacemiT K1). Tested on the
same board with lockdep enabled: 12 suspend/resume cycles without the
warning, and kselftest with no new failures.

Fixes: bfec6d7f2001 ("net: spacemit: Add K1 Ethernet MAC")
Signed-off-by: Ali Tariq <alitariq45892@gmail.com>
Reviewed-by: Vivian Wang <wangruikang@iscas.ac.cn>
Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
Link: https://patch.msgid.link/20261113132435.434615-3-alitariq45892@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/spacemit/k1_emac.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/spacemit/k1_emac.c b/drivers/net/ethernet/spacemit/k1_emac.c
index 9601e9b2e59f7..d9bf029da667b 100644
--- a/drivers/net/ethernet/spacemit/k1_emac.c
+++ b/drivers/net/ethernet/spacemit/k1_emac.c
@@ -2031,11 +2031,16 @@ static int emac_resume(struct device *dev)
 		dev_err(dev, "Failed to enable bus clock: %d\n", ret);
 		return ret;
 	}
+	rtnl_lock();
 
-	if (!netif_running(ndev))
+	if (!netif_running(ndev)) {
+		rtnl_unlock();
 		return 0;
+	}
 
 	ret = emac_open(ndev);
+	rtnl_unlock();
+
 	if (ret) {
 		clk_disable_unprepare(priv->bus_clk);
 		return ret;
@@ -2055,12 +2060,16 @@ static int emac_suspend(struct device *dev)
 
 	disable_work_sync(&priv->tx_timeout_task);
 
+	rtnl_lock();
+
 	if (!ndev || !netif_running(ndev)) {
+		rtnl_unlock();
 		clk_disable_unprepare(priv->bus_clk);
 		return 0;
 	}
 
 	emac_stop(ndev);
+	rtnl_unlock();
 
 	clk_disable_unprepare(priv->bus_clk);
 	netif_device_detach(ndev);
-- 
2.53.0



