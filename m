Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436271;
	b=WmDlXCq5hxNYqst/Bo7U+X/RUU9AtHjM9vFv5ESWzk6At4jftPDdmZPoy8KZMi1aRo3L
	 R7Gn16aUbZ6NVDDuxsGP3+mhOnR1UwJ1LQ2YaTuziYcRSwqS3d8z5DSV78vFSGhRSEgve
	 cV8ZXBfacxJmcEcaNE4d8aQrDDZyt8R5mXJvsknxJ3DGZrsqjMpf+Qx7Tqft/lA+Y9cWo
	 sz9/rX4jKVbO70Zt//KoHLGuH7/D05XYj+98mH93uPKSyCJnXE4Si7wt4PCunBpsyTcXy
	 NmBjpiDml60w96lAR6zpN+SlWxHts0Urug7Uj9/k7Y7LVukeJQbjfkS+tMkmycgXqGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436271;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=92pqA/URtGYu5L+YSCdMyyTW9F124be3uLeI9brIwFY=;
	b=cB59BuRAmnxvrYpNzzLuGu4sE9bjV6iNr6Hf2HTWGHByJVZE1W5YyZ+pZQUpEM1+QrHv
	 yclEF4K+a3fCqwfMrgG+L8lPzy6UeDKz1StcbonHNFBc3sNlZQHZ+BQnMzpdaeMj9rxId
	 K7+pwXY00HHU6ywNpTCL7qlu9awVhHn4iZyipye8jh1H0OOzaksHtxcEHiSNrSSuJO3Jb
	 Vg5qrGL5Sy/OtosFrw4DRE+Q5sSEuXn88tpyGDCepNgYMVfbbXLxcyuwEAB+bWLNfWluI
	 fUsqY4iiFbt0g3MiJCp6QafitewCNvZCi/mPzrtp25pEYSruAzbrDUkrlbDmEF7j2qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2SpxtZV1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E4E9606A31D;
	Wed, 16 Dec 2026 15:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2SpxtZV1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A27481F00936;
	Wed, 16 Dec 2026 15:51:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436271;
	bh=92pqA/URtGYu5L+YSCdMyyTW9F124be3uLeI9brIwFY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2SpxtZV1eY66PMVzsE5jNo0kAFkzUp9CK9fo6YwYdmyIrGzjgkjRSe0ewQ6wieZ3+
	 lwoFwkcM1fcMOQmIdMCzkxizwQE2hqK76l9FH75N7ffKhYYsp4NywOeu2P/bnFtN0R
	 xmRJG+UH/VZ6hrbIcU4VdcnySFpnoVt8ruYDhiYQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0997/1124] pmdomain: imx: gpc: remove all initialized power domains
Date: Wed, 16 Dec 2026 15:52:18 +0100
Message-ID: <20261216145407.758516882@linuxfoundation.org>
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

From: Guangshuo Li <lgs201920130244@gmail.com>

commit 13659f7901f2fb0e0651708f0bd6fda8db72b2fe upstream.

imx_gpc_old_dt_init() initializes all power domains described by
of_id_data->num_domains, while imx_gpc_remove() only removes the PU and
ARM domains.

Use the match data to remove all initialized power domains in reverse
order. Release the PU clocks after the PU domain is removed.

This issue was found by manual code inspection.

Fixes: 5a42d1198901 ("soc: imx: gpc: fix imx6sl gpc power domain regression")
Cc: stable@vger.kernel.org
Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/imx/gpc.c |   28 +++++++++++++++++-----------
 1 file changed, 17 insertions(+), 11 deletions(-)

--- a/drivers/pmdomain/imx/gpc.c
+++ b/drivers/pmdomain/imx/gpc.c
@@ -502,7 +502,9 @@ static int imx_gpc_probe(struct platform
 
 static void imx_gpc_remove(struct platform_device *pdev)
 {
+	const struct imx_gpc_dt_data *of_id_data;
 	struct device_node *pgc_node;
+	unsigned int num_domains;
 	int ret;
 
 	pgc_node = of_get_child_by_name(pdev->dev.of_node, "pgc");
@@ -519,19 +521,23 @@ static void imx_gpc_remove(struct platfo
 	if (!pgc_node) {
 		of_genpd_del_provider(pdev->dev.of_node);
 
-		ret = pm_genpd_remove(&imx_gpc_domains[GPC_PGC_DOMAIN_PU].base);
-		if (ret) {
-			dev_err(&pdev->dev, "Failed to remove PU power domain (%pe)\n",
-				ERR_PTR(ret));
+		of_id_data = device_get_match_data(&pdev->dev);
+		if (!of_id_data)
 			return;
-		}
-		imx_pgc_put_clocks(&imx_gpc_domains[GPC_PGC_DOMAIN_PU]);
 
-		ret = pm_genpd_remove(&imx_gpc_domains[GPC_PGC_DOMAIN_ARM].base);
-		if (ret) {
-			dev_err(&pdev->dev, "Failed to remove ARM power domain (%pe)\n",
-				ERR_PTR(ret));
-			return;
+		num_domains = of_id_data->num_domains;
+		while (num_domains--) {
+			ret = pm_genpd_remove(&imx_gpc_domains[num_domains].base);
+			if (ret) {
+				dev_err(&pdev->dev,
+					"Failed to remove %s power domain (%pe)\n",
+					imx_gpc_domains[num_domains].base.name,
+					ERR_PTR(ret));
+				return;
+			}
+
+			if (num_domains == GPC_PGC_DOMAIN_PU)
+				imx_pgc_put_clocks(&imx_gpc_domains[num_domains]);
 		}
 	}
 


