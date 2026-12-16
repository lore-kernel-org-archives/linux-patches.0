Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442279;
	b=dYBd6aDEDDssnpgEhQfEBGBMZluohpo73yNjBZLiKYG4ZOHQT3J7DprivO4kqqVpBf7R
	 TvdD5o3Z1dfLjYnFWMT4K3lVFG3BpyGKHutcXtUYb5UwIfL2SC/8Q2AxBvojNHtrOLP7N
	 MCxZHF7+AfoCB4YJbkamyYjVrF8Pxy59iGg7gZlI0mZkqVXIIpL/9vQQ/v6fhEIAjXKCy
	 zXClbEJdSiLAmxMjNFLQMjoHTBwo1CJNyDmthTA/e3UmGVZkQM0eQtZuEvHcvceYUwbCB
	 QV2jSpd8pkXWTdWFy1dfxyRjM1uSSBGc9DNW0xKwJ8RsmAwr1Zb9AUbIqioZr0YEi4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442279;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SvME9eI9omgVTTujP0loVIqDkfQUCaD/Cz7rX4Ngo7s=;
	b=XCKbN3iMMuCIWkX22o2HQgMIkdUiSGj8ytLQnliI63wk9oRtjbYPRygzO2llJiBXQGKj
	 VEibD8kmRZ6kEzge9PC9aA4LRRiVMu8dYQn7B8BpR3rC+5BhQKkzcVfbRHbouQVAW/eqr
	 Gz6gtep+f0U4cVkA7cyiDNvVs++0c4DtxJk2Hjm5fmaUpyUtkW7p7+Zc4Din8wdLvFoxs
	 WFlyx4GoUB8xRZ3gdQVa9fuNt5bjKBOT9Of1CmY0BdgVmB1PPlQUxGi39TZ+PWBu4T2ti
	 OvTNK6UN3m8QhEQJiHAXOZM7E6RlfpgdxYl+kFCuBu02vtP1krEsdfPpBR3Dds59UtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o7So4BbO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DAF606A31D;
	Wed, 16 Dec 2026 17:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o7So4BbO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB3BA1F00936;
	Wed, 16 Dec 2026 17:31:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442279;
	bh=SvME9eI9omgVTTujP0loVIqDkfQUCaD/Cz7rX4Ngo7s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o7So4BbOcaiwTOO5ftkNN2zyYxR2PNEdw1B7D+XqCCEOTfM7T2DJ6OblTutzgiIIN
	 5C9fKfi3AyeBXMVax9C7GeWuTZ4bKUZpLbV8uHnHsLSttRjoPefE8I9ROR1yaOkFTi
	 H5CsiQvpwbj9jxrQy7oTIYMDUxTJNKFq7c4IG1Lw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.12 725/747] pmdomain: imx: gpc: remove all initialized power domains
Date: Wed, 16 Dec 2026 15:53:15 +0100
Message-ID: <20261216145324.738890786@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
@@ -504,7 +504,9 @@ static int imx_gpc_probe(struct platform
 
 static void imx_gpc_remove(struct platform_device *pdev)
 {
+	const struct imx_gpc_dt_data *of_id_data;
 	struct device_node *pgc_node;
+	unsigned int num_domains;
 	int ret;
 
 	pgc_node = of_get_child_by_name(pdev->dev.of_node, "pgc");
@@ -521,19 +523,23 @@ static void imx_gpc_remove(struct platfo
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
 


