Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868816;
	b=wXDLyqG2LT55PVqG0s3k2ssvqoxYyoUu5XInJUx5tXJmgoNEtwPd/PgiuxsB6jsE9l9V
	 y4fSq75niPtysSEF04wyCBFJOw2xurXpSyejPCvgVs2SJXcrcL92uQv8M9sEexthiE1hA
	 VU1Cj9lVe0S53DeEmnYJFDJ9f+a1jI118U+1K7VllINAdVGTK4m5eAhRnR+HuYdf7kPQR
	 73Se37PXL7+DCUdt0JdLgC+KoWk03k2Sk8pjxarndETeB2yaKIMihg2r0DrS8ZrmOVAvk
	 Ws2dlxb0uzrgyg2A0hXn9UFzUgnOI9r7zCz6/YQ8QohZEapHsmoKHhhhUg2ayTacUag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868816;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=thHLj/9+/ipjF+4Nkvn7QLnrzBtjSGmECdlz76z1dRo=;
	b=3IJKBRlZ38DX7rwb5g5AD8OCzjHuXhv5RjG4+kd3zzs1BLQiN4Hjvz8Dt65AE2QVSPyq
	 8uT20EcpIabDwzFvOXdABl6GIv+Pz/ufrAey/H+TDkr9F503KXKhuH7+FgCcx9q/ldcLu
	 R5fYNYrhw34+dvTQmuGrQl4wG0aVTLbYS+kdo3Z1J5iXGyJPYZwuUBoSJe2xVSFjG8dus
	 sqyqjLNIdj3i+LerCz154jfK7WSXOVPUTrgwqTiZvXxr+dXLsLoXeq0AVaFxWgN5OQTpy
	 PhjH6R8ewRXQfZmqIOBwL0Vta+aLvIbjYKKgixOV7Usu+bL067IcWjCQS8bMYsDPlEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yH1N2S3R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D21D606A33A;
	Mon, 21 Dec 2026 16:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yH1N2S3R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 097001F000D9;
	Mon, 21 Dec 2026 16:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868816;
	bh=thHLj/9+/ipjF+4Nkvn7QLnrzBtjSGmECdlz76z1dRo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yH1N2S3RTjuO4+xB9F87mFt8A1QPW30pwsejSw8c9T3huawpqtszv4+2kx+pB5eM3
	 jc9Rze01mjbK1yy2Av48+mPaWXbq9luA/0zOgOW+EM0x04zpx7x/iduec6hIPhDg/6
	 T+hyFAdn1g0BVBfk4tifUxGR/xFMQ9umrmF5VyNI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 148/359] pmdomain: sunxi: Unregister D1 PPU domains on driver removal
Date: Mon, 21 Dec 2026 16:50:48 +0100
Message-ID: <20261221155109.514842245@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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


