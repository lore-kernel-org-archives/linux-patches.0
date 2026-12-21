Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868811;
	b=2914IUMKV889vxl31CtIKrAggIPGMCTBL6eE41xF/tHsZUDR2ITBD2REib6hvDgr3TIn
	 pRSil3/vyRtJ7++7+PmdMHuGbgnMWZcai8GwXO5toEP9TNtXYl/fIOmEuBSfFm30pQu45
	 RZSmKreMclXQ/DB2PqLjmD8R5Qj7x8tlcla3bsCDHuo2edFzbhQn6zLRGaymJpLT93fBA
	 q/yFvawMEkitRy9HQ17A9/zLL7hvmmo/iZUFHRz0/jiVSu7kyK2Xn7Z6FM9tgMmB5odYm
	 ZkPtryLJth2uTZYvjkmyuF3cOCzwA7+gd/qWZNTqhZ8p+8T891IYyXfsCzjCxTSVD6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868811;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ktERkiqPH+7KhsvkY6VLw5lQjZE5qyzsg3MCB8SfMHw=;
	b=eifiXo4H1sgb5eIPIGWVADMUTXPByaJVFa4TbBqOUtgq0WF7dSS2ISR5g1QJfUhvZXAl
	 fte5LFCT3jM6Cus+Iw2IyIDWjrTQUU5EjtDG7uIvhV3WQXDRqzUkUSmJbOP26dK2m3if6
	 o8/BAasUg+RejcBxKCjy63Fekn2njUeRH/iIKRl8ZB0JU83PlYz9Sxs8p0MvYRcrDpyvy
	 i1alG6EV1LjOx2hkAicENPNby4SNhj5RYJTSiTJztf6m54ZQXpFYXLeLthIOEvTCfNNhM
	 FrcMZ5SM5vCbhCkCysWRSN7ujnR00qA/lK3MclQYcOTa+Fncp9ZCkUNkzyMQa3qgw3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="1e/gf0lJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2AAA606A31A;
	Mon, 21 Dec 2026 16:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1e/gf0lJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F9F21F000D9;
	Mon, 21 Dec 2026 16:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868811;
	bh=ktERkiqPH+7KhsvkY6VLw5lQjZE5qyzsg3MCB8SfMHw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1e/gf0lJ/GZN+QSxu5X8sh5o1CbuMFjin15rn44obCcTRc8JtbssVLcmnNvQBmSkS
	 0xxfsWXxc1mhAJsrxRmjPXhnuckTOF24xNBTVwZBj/2juhKC/wSYq3zqMjbPoqsRAm
	 s3Xf8fFThZpPWxnXgmmVq0UpM2i1ttWif2CxuZoY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 146/359] pmdomain: samsung: Fix potential stale domain on probe failure
Date: Mon, 21 Dec 2026 16:50:46 +0100
Message-ID: <20261221155109.468205073@linuxfoundation.org>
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
 


