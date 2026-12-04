Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383287;
	b=kDc0t24rt1EsczuSqnLqnzPL64mbsun5M9MuRHtFmy85POl15UNflJDvTgJwTSTnLl7z
	 4duad290HIAu6WjkcK4zM8mN5SSUBpNVbUC67xWpw2RCJejYOFUzQQZkvR1jHo0hBlPYB
	 X4I54Qf93xdwO8psTGirLmllL/GxX0LnHv1TDN8d+wLtVN6IhSr59DR/+egaZhEOrQrzL
	 Foro6GcywcZvXp/UJL7G705q3ZkExUnaLl2cwkhXbnuT5sGxM80WU5Rpy2NMAEjOo5kUg
	 EMzX25b6Y5bXp0g5FQsZH1053n+XSH19beFsB8eMZcBDcQ+BaDwu9I3ujjaS2tUe01g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383287;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HxbmJFsomS902rbRVk/AFr1MdzT4ShzQATZATFtNhU4=;
	b=k8bLerhrtRIl48AojTLhpqkfUo8gbUXGuCGsFTn7nfouW0RGuvY7Ax0xoWtWmWYkZ1AR
	 fUUo1FIosf57dcVyXB/ct//OQiNFf+Lbc+LJcyoN4dk8svoB9bjJw78f/BOXCXhHDtOs5
	 55HMZF0iDNHbCBw/KZUuJ69ywgwi8du6zTQQnKAPfUbW2uonkmpWhZ9kOpYP23JVzaKPE
	 0Wev4vBaH5rMhMekTj3c4KA1WbjgJTJugszjblMrBBeBwu6F1B+ket9oc8OLnZU+HjUkp
	 e9ZU/+6fszcnWC85YsF4PXRJmtQu9pOEJDScYHWeRBIFj+lkh5RhOkBTxhC+bfjZNCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CoemBqqM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876C4606A339;
	Fri,  4 Dec 2026 11:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CoemBqqM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 060151F000CE;
	Fri,  4 Dec 2026 11:21:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383287;
	bh=HxbmJFsomS902rbRVk/AFr1MdzT4ShzQATZATFtNhU4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CoemBqqMVbUWQoFrcQKeyl4DB4pzQrLl2yq+n5ka+P50xgXi2ajtXcxZN2yc/LmHF
	 k7yPGsiDr7btfQcuYhG2q0GtJrUEJt76b1jwEtgqrBxzp0o+oHwF+2/8G4rPbNfdQp
	 j5UEr48M/GvclLltO9sLlPAYu1HnDoDsXff8nyLc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hongling Zeng <zenghongling@kylinos.cn>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 161/555] phy: ti: pipe3: Fix clock resource leak on probe errors
Date: Fri,  4 Dec 2026 19:03:24 +0900
Message-ID: <20261204100614.363467631@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 91604c96f2294..de0c045f655c0 100644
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



