Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869738;
	b=1IsCWUan+B6ITL9ghfbRgluomAOhCMtKnnvmm8fr57wNJwX/b/DBqinY/rY6KzJP8qOc
	 l8m1+i58T2ceIbltRvuQM/qn+E5mgS+FvHPbI34oZZzhA2kXhDUCOsErDKWbbyOx2cc3M
	 RsWFskDcBSjL4GHaRWig+9HqvCMFzhOHK2XQZjkm6y3C9kIZrBImwoGVfBNYJT/aAilAo
	 4yDV7d9dRnuSAQjn/znVt55mcHcc/FFWfGcrODwJVByljAyA40sx6e3CsnrHopdoT2IsJ
	 Ucp1hLfYue1kNEPf3zPwJeTwueX26hWz9/SmygcARYCVG/9Cfw/RnY4W+OCkGNjNCag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869738;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mdNaJf28SescYD2L8TA/WruzHdOgGxjWdaDioR/RyYQ=;
	b=5jzTzyzDSy4GM/vxCpJgJonGPpGbtJypdyJG+s4ZbdRUZf8wt9rc25X4tzYbVKb+0pRZ
	 CDaeH8R7Xf8CGdJKVgcAaMWo+lbZ+qBL1MApep358+l3izOS7oKPKDfRVgEL3Zjwm6BmG
	 uiQ/hrHVRnBu1j0b7kiaoFKy8dfuYS2BhUwPwmgaG+HyTv9AVZmwtEepjf1s92x+PUy48
	 0eH0GZUC4UskFrn1V28wt9lj/Q2N3d5CcVPrPyx1OoRe68pTiYX2Fo/cFz7ZLWF09sH5N
	 wiYKuenWARGjTJEV7j0H21jTxo9u/5yczO/2sJDVLhGa+C7FGBoSkw0D6hShhURL0dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M+5bePsH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 120DA606A688;
	Mon, 21 Dec 2026 16:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M+5bePsH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 745B01F000DC;
	Mon, 21 Dec 2026 16:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869737;
	bh=mdNaJf28SescYD2L8TA/WruzHdOgGxjWdaDioR/RyYQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M+5bePsH/fK8wVx6glNetvAa2HHKturK4z1O9qcjV47EZIovt5p1n7tj3nsbsJJxQ
	 +3WpKZoQ+gCoO9Lq0i0d6++dS87z6M985yI4qiTBQcSuoawSpBd7tREQEN+CmyJlNx
	 vDrUmLARjoGoTzWr5P3h8EVngp2sluUKVEFtar3I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 155/336] pmdomain: sunxi: Unregister D1 PPU domains on driver removal
Date: Mon, 21 Dec 2026 16:51:36 +0100
Message-ID: <20261221155106.944780411@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

commit 9b3137eb3d70b01eb1d8c75d26515232620d12dc upstream.

The D1 PPU driver leaves its provider and power domains registered on
module unload. Delete the provider and remove each domain that was
initialized. Also unwind these domains if provider registration fails.

This issue was found by our static analysis tool under development.

Fixes: 0e30ca5ab0a8 ("soc: sunxi: Add Allwinner D1 PPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/sunxi/sun20i-ppu.c |   20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

--- a/drivers/pmdomain/sunxi/sun20i-ppu.c
+++ b/drivers/pmdomain/sunxi/sun20i-ppu.c
@@ -99,6 +99,19 @@ static int sun20i_ppu_pd_power_off(struc
 	return sun20i_ppu_pd_set_power(pd, false);
 }
 
+static void sun20i_ppu_remove_domains(struct genpd_onecell_data *ppu)
+{
+	for (unsigned int i = 0; i < ppu->num_domains; i++)
+		if (ppu->domains[i])
+			pm_genpd_remove(ppu->domains[i]);
+}
+
+static void sun20i_ppu_remove(struct platform_device *pdev)
+{
+	of_genpd_del_provider(pdev->dev.of_node);
+	sun20i_ppu_remove_domains(platform_get_drvdata(pdev));
+}
+
 static int sun20i_ppu_probe(struct platform_device *pdev)
 {
 	const struct sun20i_ppu_desc *desc;
@@ -165,10 +178,12 @@ static int sun20i_ppu_probe(struct platf
 	}
 
 	ret = of_genpd_add_provider_onecell(dev->of_node, ppu);
-	if (ret)
+	if (ret) {
 		dev_warn(dev, "Failed to add provider: %d\n", ret);
+		sun20i_ppu_remove_domains(ppu);
+	}
 
-	return 0;
+	return ret;
 }
 
 static const char *const sun20i_d1_ppu_pd_names[] = {
@@ -225,6 +240,7 @@ MODULE_DEVICE_TABLE(of, sun20i_ppu_of_ma
 
 static struct platform_driver sun20i_ppu_driver = {
 	.probe	= sun20i_ppu_probe,
+	.remove	= sun20i_ppu_remove,
 	.driver	= {
 		.name			= "sun20i-ppu",
 		.of_match_table		= sun20i_ppu_of_match,


