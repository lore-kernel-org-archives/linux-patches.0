Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444136;
	b=4X6z++MOm1MIwCeLz1ifJvis+LJVGzdA+zXfr0yJ0ftLuxNg5sBqqHR1X6oEO7XFfY3i
	 pYYO923Dsx33Q75W9o6Wx+S/nrq04Hcs/Bkoc43CtYC0pnee0pOnKj81oHPH2vl2KW5Dg
	 jQnTceOO9NtVON4Rd+szCb+kRRuiaSYYOBgJDEx6NnOPs3JBxJf0LbrCDmdyKE05BscBY
	 YIF8JKf7BLeveIb6csRy401tuOitLhkp3wK7ZfHFz5DrDUwADydgDkBuh+mxLnpDMNw00
	 yPynh0E/9johMr+4LwjL7/xvnY1xCmIKoMoZ+6OUHSOXuHRGH4+I5xPIaYsNSu7Q4fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444136;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mrfK69aF8Alic4c013BhBaetn8tOuTNb/7O6F6YTfCQ=;
	b=wr/+S95n7p7ffZCmwLWH+QnLS3srKJTU0KjWFmTvefyqGPFKxT+rFm5Ko49uPr0NH7mK
	 mLY0QY/hST4B6mRViTwNLzJ5+pQ4MccJJiwImY3Upy9opxR73zINuaoLRk1tl1oI4DGjD
	 zd7StaQiN/+9rZbFEdWsvHQwP3YVJvwaeF/qiqy9Ab0S2PxmKxNdQL696m7q7iBBi9gBZ
	 r2yebwaDwfgjoxCJGtcK7YNQTncohmBVbfeeHQvukbnN/jqNnDhOoZdBT28/usVl92RxG
	 mDYBtOH/KS7IN+sVRLndQkFKngMN/Arvh9lP6qLGLIodCjL7ykEA+R1qkVRUA5Aw6ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GOe9VQtn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8E5606A31D;
	Wed, 16 Dec 2026 18:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GOe9VQtn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BD391F00936;
	Wed, 16 Dec 2026 18:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444136;
	bh=mrfK69aF8Alic4c013BhBaetn8tOuTNb/7O6F6YTfCQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GOe9VQtnDYojRSYKSMFgr1/pezCsZSh9rLWVSuFd0VVQ/hdldl39cGV07E0YUMZqc
	 WV/SR8DIsZvCAp4vOkrI8AzfskckEtsKrYJC2oBXg9GM34YgLVl920Qw+KLqIqStIi
	 etLh/sk9Lcu9TSN8c0jZsUJQOrPOF8X1X/m916AA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.6 613/631] pmdomain: imx: gpc: remove all initialized power domains
Date: Wed, 16 Dec 2026 15:53:09 +0100
Message-ID: <20261216145310.556741053@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -512,7 +512,9 @@ static int imx_gpc_probe(struct platform
 
 static void imx_gpc_remove(struct platform_device *pdev)
 {
+	const struct imx_gpc_dt_data *of_id_data;
 	struct device_node *pgc_node;
+	unsigned int num_domains;
 	int ret;
 
 	pgc_node = of_get_child_by_name(pdev->dev.of_node, "pgc");
@@ -529,19 +531,23 @@ static void imx_gpc_remove(struct platfo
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
 


