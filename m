Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869730;
	b=z+M0YFE0iPBkWDDT0GwLg15TUUPu+q2mA3v4vBHyMLlsaRshEh+AHAYpPp4+V1kaRbhb
	 dVxKSRPm9DyyTjqjkitnE0h4PGRuuSQeDBxwk//KuUv7UK8tcvhqmD8K+a/Y3OVIdQhuy
	 3p/7rwwZncAdcS9Hx5PEciMrn0OQM5gSUXls9ouNfrQacOXWVRPdj1ihTCyzAmUBw9jxz
	 Xo9BMFFXqBwyNWb2B/dg4mjK1/NXZPyC+Dl+bYfrupBbLQ6XlE0jyZVPcIvCXqhrQJsv7
	 Os9pL0lr7HHIy694Za4plF4FH2judLMoV+et/Qa7UbhP21ZPyORRnkj2nJQlEGGdOfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869730;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PuqK3aNsv+yWElIqON9q7FVNwC1SoaZBAFmB4iyrMNY=;
	b=N1h50UP/PZZ6MG9KyEOur9NzfUcMHIUZRk0J50pZkNvACpjbvPSiHRyhvrJM0/oNx3ON
	 /U1VGbn5MqYLUTSc9GV43s1h0P5eG4pfSs2UmAF40xzzW9nGzS9b1Qu8qqIxFjC5ZXg/i
	 b+blqV5OYFDrRcIkqJOk0tVgW2gEvcdqiFoYhPda5tbtKE1M2GcjiaxekntO0ZCwQc1QO
	 M6Mvko9MHtss6U1IhElNaKeg2B0n0ldB7pV6MZLkoFhxUxOq/z5XtLj4GF/vvCsbnvaow
	 2R1xNewIojjlqiyGL+YDVNpR1kCM+5Wwrd2IG4pTI/k1zcoeghWVzA+0+bj4NQIuBJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0QizqYzV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FC9606A333;
	Mon, 21 Dec 2026 16:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0QizqYzV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E82A31F000DA;
	Mon, 21 Dec 2026 16:15:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869730;
	bh=PuqK3aNsv+yWElIqON9q7FVNwC1SoaZBAFmB4iyrMNY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0QizqYzVkupOXMVpG9cYFHVUcjxGwUnNw9o4I33f60cJESNQhhINvUnBmCOX7BmFK
	 5RrBLyohcx4+HCs0sSzqswLezGXkYKJVNtoamiOjOGCTLunHPuS4TdUAHrUK1BsYS0
	 14gFV6hkSLzK6MiW8dYGI091DnFMBi1lhwV3/cDI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 153/336] pmdomain: samsung: Fix potential stale domain on probe failure
Date: Mon, 21 Dec 2026 16:51:34 +0100
Message-ID: <20261221155106.898579495@linuxfoundation.org>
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

commit b5121862f4dc9e35d724fb71093573170f2f619c upstream.

A provider-registration failure releases the managed domain while
leaving it on the generic power-domain list. Subsequent list traversal
can access freed memory.

Remove the domain on that error path and unmap its registers. Also
handle domain initialization failure before attempting to publish the
provider.

Fixes: c09a3e6c97f0 ("soc: samsung: pm_domains: Convert to regular platform driver")
Cc: stable@vger.kernel.org
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c |   17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -139,11 +139,18 @@ static int exynos_pd_probe(struct platfo
 
 	on = readl_relaxed(pd->base + 0x4) & pd->local_pwr_cfg;
 
-	pm_genpd_init(&pd->pd, NULL, !on);
+	ret = pm_genpd_init(&pd->pd, NULL, !on);
+	if (ret)
+		goto unmap;
+
 	ret = of_genpd_add_provider_simple(np, &pd->pd);
+	if (ret) {
+		pm_genpd_remove(&pd->pd);
+		goto unmap;
+	}
 
-	if (ret == 0 && of_parse_phandle_with_args(np, "power-domains",
-				      "#power-domain-cells", 0, &parent) == 0) {
+	if (of_parse_phandle_with_args(np, "power-domains",
+				       "#power-domain-cells", 0, &parent) == 0) {
 		child.np = np;
 		child.args_count = 0;
 
@@ -157,6 +164,10 @@ static int exynos_pd_probe(struct platfo
 	}
 
 	pm_runtime_enable(dev);
+	return 0;
+
+unmap:
+	iounmap(pd->base);
 	return ret;
 }
 


