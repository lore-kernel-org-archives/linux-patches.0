Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868814;
	b=bCR+nGEcYbKCARqWejb3UzIicZ2sBC5akIUg6aDOOWAR4waNJVNJjYVpR7WGM1VjCl7b
	 AovKZoKJ3RUA8mnUbFBMkYnVUzzxWrgndOFqc6P6Y3V2F90oc4MJ20pTE8QsX1ThC1evi
	 wLIHNZiKIslg792E/neuru+CbUE5POQr3JpGoXrhytsHh6BtDm/mITLb9n/47EuNt78eW
	 lGl+Ah5N4BMCsiY7qcPvYIYwq8ROBo8ut5/whvnLKVSkb0CbORAgRX/nQ71eIiVdSXfdz
	 vkf6QcFYvEmu/HFUa4Bu/ha+/zcfxt/cGTMzpvtdrNrQcCZIs2tFIaz9SVhUK//THvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868814;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cNO7ea1H8dCC1cxN0ZC0GIbw93ddkysZI6iufP/N9Zk=;
	b=mFYaVHBcb5xFB+UYVdkvLFn6qfBM0mTXpg1W81FpQho8WnDDM8qDlTBZthVaZg7HHV0L
	 ASTLfCrOe7ueRz7SkGkmTtZmhmf/VurcN9536nVFs4JdO+gsJGZAHIz5vfV3F6jLmX7DT
	 WmWuMRoOJH3jJ2Fxnxz0azv5Ow04HcramTWmr2Rc13RaavStwQCcm0K91j5tDnSMQisgj
	 TEdHNB07bYCB/WsDmcpPUOaSDqXZDi55+9kienqN5Z/7ITk+9f9rvjdm9V+eVWxzFD3D2
	 I/iTChojH4mHeWPD9uNLTiI9AZHie/Qe09vVjAztafZFFUTk4f/CdaOwRxmmRQqeoaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lvp26BkW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211BC606A33A;
	Mon, 21 Dec 2026 16:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lvp26BkW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 838BF1F000D9;
	Mon, 21 Dec 2026 16:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868814;
	bh=cNO7ea1H8dCC1cxN0ZC0GIbw93ddkysZI6iufP/N9Zk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lvp26BkWKodeFEhRr8FEdT/h4cGlEgW1fXIH9hQ4A/tE+5ZHG9XgotbWXDgDn0dTg
	 GhuBiF8oYJzioyW/TiKt6fLh5wBec/SAfq88Y8fgNRggUYUhAAFnFH7fuOeeSY4REZ
	 RY8s4NdlUgqcgTKfAJrxGrd+W8lqTmpivP1KTrF0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Changhuang Liang <changhuang.liang@starfivetech.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 147/359] pmdomain: starfive: Fix potential stale domains on probe failure
Date: Mon, 21 Dec 2026 16:50:47 +0100
Message-ID: <20261221155109.491566408@linuxfoundation.org>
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

commit 2af50f4fd55aeba8ae12239ae905a403521ebc2f upstream.

If initializing a later domain or registering the provider fails, probe
cleanup frees domains already linked into the generic power-domain list.
A later domain-list traversal can then access freed memory.

Check domain initialization errors and remove successfully initialized
domains before returning a probe error.

Fixes: 08b9a94e8654 ("soc: starfive: Add StarFive JH71XX pmu driver")
Cc: stable@vger.kernel.org
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Reviewed-by: Changhuang Liang <changhuang.liang@starfivetech.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/starfive/jh71xx-pmu.c |   13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

--- a/drivers/pmdomain/starfive/jh71xx-pmu.c
+++ b/drivers/pmdomain/starfive/jh71xx-pmu.c
@@ -309,7 +309,9 @@ static int jh71xx_pmu_init_domain(struct
 
 	pmd->genpd.power_on = jh71xx_pmu_on;
 	pmd->genpd.power_off = jh71xx_pmu_off;
-	pm_genpd_init(&pmd->genpd, NULL, !is_on);
+	ret = pm_genpd_init(&pmd->genpd, NULL, !is_on);
+	if (ret)
+		return ret;
 
 	pmu->genpd_data.domains[index] = &pmd->genpd;
 
@@ -362,19 +364,24 @@ static int jh71xx_pmu_probe(struct platf
 		ret = jh71xx_pmu_init_domain(pmu, i);
 		if (ret) {
 			dev_err(dev, "failed to initialize power domain\n");
-			return ret;
+			goto remove_domains;
 		}
 	}
 
 	ret = of_genpd_add_provider_onecell(np, &pmu->genpd_data);
 	if (ret) {
 		dev_err(dev, "failed to register genpd driver: %d\n", ret);
-		return ret;
+		goto remove_domains;
 	}
 
 	dev_dbg(dev, "registered %u power domains\n", i);
 
 	return 0;
+
+remove_domains:
+	while (i--)
+		pm_genpd_remove(pmu->genpd_data.domains[i]);
+	return ret;
 }
 
 static const struct jh71xx_domain_info jh7110_power_domains[] = {


