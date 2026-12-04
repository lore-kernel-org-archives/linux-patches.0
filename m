Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388877;
	b=asSuehQZ66DTnbM8lrVJuqGUWZpQdmChgdEAzgcZfA0iGBLwBEQbkNAX7cAwiRq4ZfJ5
	 XzM6jgDu96bYoQ1xruV/WGIGjTkVeaphXl9nhE+hu1liMQd0aTTK94ehcK6x7SRN/B1IM
	 ITHxFxSj3gz0jACh/6ul78sNEmG1MXJ6waEQ8Ivfh3lWXGBK7p73BhU/PMVZxIljhQvDt
	 1qNRMyA+KTEV7DK4N3EJjib56We+xl56Xu52vvbGu/1d71M/7p+fcdoVrqecvIhyowspP
	 njmLhZFsacd5To01bvn+Eo1NUN5xp8bWzfMTjZYN7wtIH/0iJ4kBIXrQRZBWO8NFrRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388877;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ROD1d8obifoFDQ7stuE7T2iX6gDfV9UxiMbFauL51Lk=;
	b=TrH2PBNeBOA/G5Z7TFSrTziqeZ3jMZrUFt9I9dT391deN0tZ+LhIRCXmjdZXjbmD47xe
	 yAagDb/COmuyl26Zg6FZG0aS4svx3K8F2iQvNBzuMQ4WrVtwp4G29VX0VMKKj9gNf8Gn3
	 8yX9lP5CBRGUUq6edps9fRdEaNd7+cELRsQ/DFDvRjJ4xT7MIBmL0Gs2Jwzq8TA5IBTB3
	 W/jxnff1Ba7XUJIUwFRqL32WoOuXndROxLDwi2DXZaRz9oLhw7jymm+hDzcthfCg56twO
	 f16YMHmbilwyF9TgbTC1gQo9DQsTa8CAZL38OfGWwyPWdo77N3vOangyLkvo6hhXFJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SztFWMrv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5DD606A32C;
	Fri,  4 Dec 2026 12:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SztFWMrv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FDD71F00A07;
	Fri,  4 Dec 2026 12:54:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388877;
	bh=ROD1d8obifoFDQ7stuE7T2iX6gDfV9UxiMbFauL51Lk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SztFWMrvUyXfDpEDJlWQ319ste8/C7Eop2qj7EwI/T696r8NGtVjGzKBcsM4s7m+y
	 6kvr4v5j/W1AiiPFOXq0lIllJdSKtMrwYIwheQBv2TJHeNR4yYA02ZdNBH8gQejAz+
	 6U3GGxOMtvRF4E0ns2UGkLVfUu1AAfhJys5r8zkA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hongling Zeng <zenghongling@kylinos.cn>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0784/1059] phy: ti: pipe3: Fix clock resource leak on probe errors
Date: Fri,  4 Dec 2026 19:05:15 +0900
Message-ID: <20261204100704.331371296@linuxfoundation.org>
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

From: Hongling Zeng <zenghongling@kylinos.cn>

[ Upstream commit 6dc01e3516d79cf4d690d892499a0bd08a14285b ]

When devm_phy_create() or devm_of_phy_provider_register() fails,
the refclk that was enabled earlier is not disabled, causing a
resource leak.

Fix this by adding an error handling path to disable the clock
when these functions fail.

Fixes: 234738ea3390 ("phy: ti-pipe3: move clk initialization to a separate function")
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Link: https://patch.msgid.link/20260909122630.1313205-3-zenghongling@kylinos.cn
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/phy/ti/phy-ti-pipe3.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/ti/phy-ti-pipe3.c b/drivers/phy/ti/phy-ti-pipe3.c
index e02030e8f8b9e..8f47981fb2109 100644
--- a/drivers/phy/ti/phy-ti-pipe3.c
+++ b/drivers/phy/ti/phy-ti-pipe3.c
@@ -834,21 +834,39 @@ static int ti_pipe3_probe(struct platform_device *pdev)
 	 */
 	if (phy->mode == PIPE3_MODE_SATA) {
 		if (!IS_ERR(phy->refclk)) {
-			clk_prepare_enable(phy->refclk);
+			ret = clk_prepare_enable(phy->refclk);
+			if (ret) {
+				dev_err(dev, "Failed to enable refclk %d\n", ret);
+				goto err_pm_disable;
+			}
 			phy->sata_refclk_enabled = true;
 		}
 	}
 
 	generic_phy = devm_phy_create(dev, NULL, &ops);
-	if (IS_ERR(generic_phy))
-		return PTR_ERR(generic_phy);
+	if (IS_ERR(generic_phy)) {
+		ret = PTR_ERR(generic_phy);
+		goto err_clk_disable;
+	}
 
 	phy_set_drvdata(generic_phy, phy);
 
 	ti_pipe3_power_off(generic_phy);
 
 	phy_provider = devm_of_phy_provider_register(dev, of_phy_simple_xlate);
-	return PTR_ERR_OR_ZERO(phy_provider);
+	if (IS_ERR(phy_provider)) {
+		ret = PTR_ERR(phy_provider);
+		goto err_clk_disable;
+	}
+
+	return 0;
+
+err_clk_disable:
+	if (phy->sata_refclk_enabled)
+		clk_disable_unprepare(phy->refclk);
+err_pm_disable:
+	pm_runtime_disable(dev);
+	return ret;
 }
 
 static int ti_pipe3_remove(struct platform_device *pdev)
-- 
2.53.0



