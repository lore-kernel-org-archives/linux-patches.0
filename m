Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379839;
	b=lPOuLICPjW3FYhoZ6lXaE5aiOZsMdHxVidSRm0H8Z/e6V/4x43aAb99nnEwuL86kxDSp
	 6u9wEbUF3jIlnpJVdgH3yMREL77J5/QAej4hgDs/eYcyZMNqPgBrQddPhflCInHKNbkTR
	 rBp2EAq7HLeOEchyDznTZZLMhhqqDUa+2ay2jlT0rJPa/oBbI0TATEB/DokXKhzcPSVqm
	 TE48mUgSN254ecuStczuTDVLBx5XLgfcw8DnEdc4HxKYZxfpMdy0mIBvkYbYPD5qgVxCe
	 eAWkpS3K+BsOdQ91WKyCEscd9jXLo8JVxgQPoA6RRzWBWebQAl/Z6DLdPnqCR9aFSPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379839;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ycl+QFruqt3vESAfDfkXvr2gB5yLA5SsT4V186e3zoQ=;
	b=k+ayHwG/5vbnb7ElLWZw2ZNVEI7pTB+70B0utEZZOs5qtshlL9cKkgD5CchDRLY69+pR
	 CxhzF85GlgkKBNhpcRpkeKyNmqCN4nbb4arBdJCWeFmdPAmoF07+3GrPU4B8+niKQ6D/q
	 MwDGrdJKeYd4pGMtxZOKMKtYuMKMZswvuYOVFYAEXGoFSh8uBIVUY5oP0Cx6gq+2GrS5d
	 tM9hTm+oEn1hqV3Faj1tBgq3ZSfaW6hdWU5GPlMnnG8FBwrxLaBjE3BzHtxwP+cTMd2wi
	 P+EUkrhtBTLSjiaIBWasFlZtWrYBH2FFVFueeavfeu+yb5I+mgy51N7r03NAMI2LTug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="uy1jOox/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 452EA606A32C;
	Fri,  4 Dec 2026 10:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uy1jOox/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC7E91F000CE;
	Fri,  4 Dec 2026 10:23:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379839;
	bh=ycl+QFruqt3vESAfDfkXvr2gB5yLA5SsT4V186e3zoQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uy1jOox/3q+MaOSSY9/PRCbsklkJBiOgyoiDlisZkmkXPZGTdocRgWEPoFcoWFldH
	 g5TuLTrd6UVOm4wzWzW4/pA2lpXbRQdO3zAl/SlZFI5gjDg94gSvfKzEO02VeDNl9A
	 9LKfcn5y5wWwyYxSqAZctdoZwvtsMLaqxmID/MHg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 052/703] watchdog: rzv2h: Drop runtime PM handling from WDTDCR init
Date: Fri,  4 Dec 2026 18:59:11 +0900
Message-ID: <20261204100629.040341610@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

[ Upstream commit f00afd5d8d5dc03994cb67246543d5c70571ebbe ]

WDTDCR is located in the CPG region, outside the watchdog module, and is
accessible regardless of the watchdog's clocks and reset state.

Drop the unnecessary runtime PM handling from WDTDCR initialization and
access the register directly.

Fixes: f6febd0a30b6e ("watchdog: Add Watchdog Timer driver for RZ/V2H(P)")
Cc: stable@vger.kernel.org
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Link: https://patch.msgid.link/20261001165201.763882-5-prabhakar.mahadev-lad.rj@bp.renesas.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/rzv2h_wdt.c | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/drivers/watchdog/rzv2h_wdt.c b/drivers/watchdog/rzv2h_wdt.c
index 057b890de0b05..537c62c18a935 100644
--- a/drivers/watchdog/rzv2h_wdt.c
+++ b/drivers/watchdog/rzv2h_wdt.c
@@ -256,20 +256,12 @@ static const struct watchdog_ops rzv2h_wdt_ops = {
 static int rzt2h_wdt_wdtdcr_init(struct platform_device *pdev,
 				 struct rzv2h_wdt_priv *priv)
 {
-	int ret;
-
 	priv->wdtdcr = devm_platform_ioremap_resource(pdev, 1);
 	if (IS_ERR(priv->wdtdcr))
 		return PTR_ERR(priv->wdtdcr);
 
-	ret = pm_runtime_resume_and_get(&pdev->dev);
-	if (ret)
-		return ret;
-
 	rzt2h_wdt_wdtdcr_count_stop(priv);
 
-	pm_runtime_put_sync(&pdev->dev);
-
 	return 0;
 }
 
-- 
2.53.0



