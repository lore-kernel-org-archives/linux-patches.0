Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379990;
	b=Ht3gDAwzMBHjiBYoJBbDTRHPX1fmddQPXvKrJWJe1ougo6fcO8FDJi+OP96vzoNdzT9Y
	 0UGMPFi6IPo/xDKzKwdQvJLw4blUvg12KR7HPzOEtIHCHLSUi/1wOxYmkDU9XNaLjtqYe
	 CjSIBJbElQzdK7dqCu1QvWbpStZmBVb/e9PfP1eaQ1qMhzMt4ZCStTl4RM8Y3uXoVMpMl
	 i7wAq6mnSSQ2CMUFeCLmSczM0UXZVGj2zOfvj22leWDR5hOBe1IFLU/XdxkFsaRdjJVq/
	 wcRXmD9f0YM32V7raL03yI0KfQ7OIGq0OVkrNgaznuyZeWR/5He69a6L2uU3PUdwYYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379990;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6fyhI1EY290FShtpybLIE/Uui/ueUn0heUwJky+0Oeo=;
	b=5X6a7IgOBljjHwAMu74Lt5aoTGeJx6HyaxZ73C0HE4/V4DBjZ4PYpIyZUaoYq6yfUCG9
	 qijpYD8w05d9VpXwS45dFvFNY27TbisQYVKIDSR0QicTvR9l3bG9nd35q8hvdxYM4VVbe
	 8JdM0qAAX4r+9AcMMY8vsy5hSFyRqUgscxYNPmIs4bMdtQ0wR9YcSyfkRrXTLVJFFzDu2
	 SBfmKuZWVVRW6cYXUmgCtnzH5DXmlllVv6X2ZVWx4Swd/LmPWlH4CL5SRqQznDuIS3XJj
	 RBMvSOazdch44Y6FQ+uVFJsEGcTRH9/gEPit+3hQd+GZFJKf90Ce+zpElzsSDrn8N5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=deE0XqAs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F3B606A322;
	Fri,  4 Dec 2026 10:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=deE0XqAs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72A601F000CE;
	Fri,  4 Dec 2026 10:26:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379989;
	bh=6fyhI1EY290FShtpybLIE/Uui/ueUn0heUwJky+0Oeo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=deE0XqAsBXO2mYRYZPn3PIc8N+LfsQDtHHOOGea1CVY43A6Cmfa8GJJ7w82M+vROa
	 l/BOt2v5EUeu4gNnMYKoUY8tKyeNP0+wOj5uLdC46Ucp8H+CeF4g24nWfkJbdkj5W7
	 RmDcwyH4qBrFG13req0d9EPavpIetpo9x1HwZ79Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hongling Zeng <zenghongling@kylinos.cn>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 080/742] phy: ti: pipe3: Fix clock resource leak on probe errors
Date: Fri,  4 Dec 2026 18:59:04 +0900
Message-ID: <20261204100637.219434195@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
index 0e3bc92187338..021657cbce481 100644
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
 
 static void ti_pipe3_remove(struct platform_device *pdev)
-- 
2.53.0



