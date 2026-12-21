Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868806;
	b=nyie4mw7CkAfVoYF74ZKDbaeo47zPts53oBuB0GvuNokPefI8buILXoBSQoFPFFVWp3G
	 jGnFhM2YnE5pl1oduQKBHTsgrwf1RpAhhve4KcjxfjUQoBUz+7aL1i86qKW9MxXnxSm9s
	 Z9PGdQZSZ8b2qTDhLdwuudckAT+KsKcCcyKdSvCmarkJHbirSE7h5r514lPLe9Jd+2qrY
	 Ie72JqJ5luA6rdgMnWRKzoXv3LEBuRoXycfqnXP7dwsoQaZwpDna8HebKOP3gMKqDfV61
	 TEq32kWpdUferj1bG4MFAgdpFRBdcRLdLuFhBNwcFh9FGfgyHknWgCjeAcZOcbrmc2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868806;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1Bb+UPDU2ewa6cADH+/SYDPYTW43dfWGA4dyIAqPaHI=;
	b=4xL0p6NbpS3eVYaZaK06tJzxI1TTSTxNDn13c8MC1N6INSFbYCNVcu9riChczWlq4dbo
	 Ogb2krDtIvn4bVXQvDUzifTMNNV23cOl99CWFb5McM2XSm11XB1us0NaznlcNf2szUEa0
	 CIIRIK1PuVXXhENlN971XWDcRKwBwbG9G+Lay31QI2phSJnjRkh3+tStKkEk7CRbA4bCA
	 Qn15hAWHEEsrtzrUke2wtYoM+AN842lKOc9i0RgVDHMXhmPQ8FJKoS9Ffx+Qg91ccIq2I
	 TZv3FfK+AgWNs1BbWSeqPY7jgJjhDBW9o8fwk32cGMNrXS+q/aWKQ+ClrI/9NvG17TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UmvQ3DPn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53BB606A31A;
	Mon, 21 Dec 2026 16:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UmvQ3DPn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10A051F000D9;
	Mon, 21 Dec 2026 16:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868806;
	bh=1Bb+UPDU2ewa6cADH+/SYDPYTW43dfWGA4dyIAqPaHI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UmvQ3DPn4FVvjAUYoa+0e7nueULraBNwzqt1NyTWEPRcANJZbc9QsERJ29uXnSFeL
	 10Dx7H9jd8aovmKOb+b/yzKWR4Nuiqbt4iD0IDAzhu7D7BV1BsWKByh6/msJbwCjrb
	 5/M3KwvGBLnFI7sJ/LZehTYZgpitopir7kVptynE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiawen Liu <liu1298662399@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 144/359] pmdomain: mediatek: mfg: Handle MT8196 EB clock enable errors
Date: Mon, 21 Dec 2026 16:50:44 +0100
Message-ID: <20261221155109.423451058@linuxfoundation.org>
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

From: Jiawen Liu <liu1298662399@gmail.com>

commit b04f713a9e00297db9f43b9714a3e5f9789d0033 upstream.

The MT8196 variant can fail to prepare the EB clock if its provider is
removed after lookup and no managed device link serializes removal
with probe. mtk_mfg_mt8196_init() ignores the error and reads the
revision register without acquiring a clock reference. If the read
returns, the unmatched release can trigger the clock framework's
already-disabled and already-unprepared warnings when the respective
counts are zero. Variant initialization then reports success.

Return the clock error before reading the revision register. The
existing dev_err_probe() path reports and propagates the error. After
a successful clock enable, release the temporary clock reference after the
read.

Static review verified the error
and success paths, and the driver object built with arm64 defconfig.
git diff --check and checkpatch.pl passed. Runtime and hardware
reproduction were not performed.

Fixes: f08e7a4e8d6a ("pmdomain: mediatek: Add support for MFlexGraphics")
Cc: stable@vger.kernel.org
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
+++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
@@ -597,13 +597,16 @@ static const char *const mtk_mfg_mt8196_
 static int mtk_mfg_mt8196_init(struct mtk_mfg *mfg)
 {
 	void __iomem *e2_base;
+	int ret;
 
 	e2_base = devm_platform_ioremap_resource_byname(mfg->pdev, "hw-revision");
 	if (IS_ERR(e2_base))
 		return dev_err_probe(&mfg->pdev->dev, PTR_ERR(e2_base),
 				     "Couldn't get hw-revision register\n");
 
-	clk_prepare_enable(mfg->clk_eb);
+	ret = clk_prepare_enable(mfg->clk_eb);
+	if (ret)
+		return ret;
 
 	if (readl(e2_base) == MFG_MT8196_E2_ID)
 		mfg->ghpm_en_reg = RPC_DUMMY_REG_2;


