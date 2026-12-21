Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869735;
	b=gFrxEIdVGt2bPS2KchxPugCjGZoxHORem+Ayp0zh9nAtSQktANPhiju0Ye4IFXUjfJUD
	 rFfuZ6ZxOtZexNLPl7imVHDQVGkhZtf46kEsUB9ahwnRXkNGu0o/LLBoe2d3XqGyFAt5M
	 OzkLNPjBkTfsFX9FFM0s1OqmgC3bbbavNFwziHZes7BA5UbS+y03OkfmHVMH6i1aMxgyB
	 ApkLVKBiADuSQGBZN7HBN16wCSdnFeo6TDCtWW839Ce0FepGqdIuUdqcR0dCeNhBO6dpf
	 1xDZtwv2VWlNhX7bJfpizC0g6bWGOMKF2jCPkwroUNHypjpCxMeGjJnUD0eiuiy1RTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869735;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ttm0/hV6CPfEdCSs3mnptk+x482UScwCRqDKtmAFtQ8=;
	b=D5E5ZZh7EKaHdjWhOdVVDxjxBPVjFm+b6Avid+MahiEXVZnI/w8Y9EEQu5O1mbe0aV4Z
	 CwFzjzY5069Fw6JD2JR6FPTn/suuo182n4eupZwV05W/jp41PpG2XdMNWc52GkgxXfZgJ
	 Xqu36zRMncdhOZGTtTTA7qQTHGQghz/mkZP5V3/I9Y+oDyn8q09cX5a7rc+11fT1Jnb/5
	 0DwdYFE4eZqxS6z+tcM3uxNiem33/CLy61/OIFrkg4+98VQjXSP/mrEUeAbaRaipRmPCu
	 BUsHY8C+0f3BxfJIGeOCG1t6AeVYaMS55u31HowfqCgmmyNCixAR83Ucth+6gK4JEpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GWgkzhyq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A222606A338;
	Mon, 21 Dec 2026 16:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GWgkzhyq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB2C11F000D9;
	Mon, 21 Dec 2026 16:15:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869735;
	bh=Ttm0/hV6CPfEdCSs3mnptk+x482UScwCRqDKtmAFtQ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GWgkzhyqhcK2emsqtgNfbwRSd16xhDu41gapyQxV3A1joM5YB6zE7rrDaSASKPLBE
	 5jYcO+pDOEet34JbPiug/kJfczsqMtgtEnNNyucoVWsXICSJvaHnbPMRAmrRNmZYLx
	 p2M8NaJHVCCCpf4jPaFBSd9Ul8AeaVpyRh0D8Tp4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Changhuang Liang <changhuang.liang@starfivetech.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 154/336] pmdomain: starfive: Fix potential stale domains on probe failure
Date: Mon, 21 Dec 2026 16:51:35 +0100
Message-ID: <20261221155106.921688821@linuxfoundation.org>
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


