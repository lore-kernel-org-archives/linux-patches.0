Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869743;
	b=LhHYHPgEbhNM/DvtpUEhQYNcbJRiFHB3u4v7XxtJvJxP7Nb723aIQNQLc8T16IcyRXuH
	 YvwA6z1qPjz15ZgeczRL27zA0t/NiUUrxwfX6jWzuC0ElVH3Je0K7uuKeAKkq/FWG0/Fm
	 dh18H0F84sDAxhquSTdf3mlUZ3/Sbp2N6D4lMUDU6GhF8in+yBpE2B4eSmkM4wTPy7EeF
	 FwMgaWYfdWUahDV3h9P32uVQxzUIC0Hw/ubXt/GDeNeJRwrU08O1WdGqtRXwqhXZ33CBK
	 WkIq9KacNHg33zeygPOAE7FXHTfx71e4tcWt5B3GE1f6mF0PMvMFJXxoM1uhzquJ+2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869743;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CubD713NJfSWjIbxvPfvM/VLWnCXa51gm7SwVgfH3sY=;
	b=Ellq5QH9hSAT4lWwMLkYv1m4dixzZOfuqppTrxwIPfQpuKDlTMv1rd5EmJyQDDbE/svY
	 pFQ6i6VF5KCPPVqQwElUpNZIWiuXTpMzYKkRFRCH6kMA/YRoJXGwwEtSTwfZOECAfjF8i
	 kCk1N/uDUuq2qv2F1r0vLyqwQsv6jtMmEo1kkiR8BpmrrSkDIshuiuk2aPYtcuhySzTGn
	 qpWYwsjTpQpxVwyb7TVsFAOgcncnTxRFSPJeXgWb/qo2Kr2ACgjwnMzS+73kNaQcvYWcY
	 lrpeRAqj1qPmFuQiRBl4ghDgF+Jm73PmzBbOzR6vmKJvhHuaYcoWvzYbvEdQTTHAlWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fmimjTi8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 090B7606A336;
	Mon, 21 Dec 2026 16:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fmimjTi8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C3661F000D9;
	Mon, 21 Dec 2026 16:15:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869742;
	bh=CubD713NJfSWjIbxvPfvM/VLWnCXa51gm7SwVgfH3sY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fmimjTi8E+zhcj4bNAdTdyFAZuQxD/fuB2n+sKjeNuZXbGMeRTh3aBNQxJZ31SLxL
	 ofjGlbcsc1vtn//auWW2UNGRTI9secBCLyyKeiRFZRxCXXavEbXfIJo3uvxH15Mbii
	 /cyKB8JGq2zxCJUx4AWvpQj/EekvAlUQcVyaelG8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 157/336] pmdomain: actions: Fix potential stale domains on probe failure
Date: Mon, 21 Dec 2026 16:51:38 +0100
Message-ID: <20261221155106.991210111@linuxfoundation.org>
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

commit 321505360ca3e7628b7489b678a885e85bfa6282 upstream.

If initializing a later domain or registering the provider fails, probe
cleanup frees domains already linked into the generic power-domain list.
A later domain-list traversal can then access freed memory.

Check domain initialization errors and remove successfully initialized
domains before returning a probe error.

Fixes: aa9f800ded78 ("soc: actions: Add Owl SPS")
Cc: stable@vger.kernel.org
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/actions/owl-sps.c |   14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

--- a/drivers/pmdomain/actions/owl-sps.c
+++ b/drivers/pmdomain/actions/owl-sps.c
@@ -77,6 +77,7 @@ static int owl_sps_power_off(struct gene
 static int owl_sps_init_domain(struct owl_sps *sps, int index)
 {
 	struct owl_sps_domain *pd;
+	int ret;
 
 	pd = devm_kzalloc(sps->dev, sizeof(*pd), GFP_KERNEL);
 	if (!pd)
@@ -89,7 +90,9 @@ static int owl_sps_init_domain(struct ow
 	pd->genpd.power_on = owl_sps_power_on;
 	pd->genpd.power_off = owl_sps_power_off;
 	pd->genpd.flags = pd->info->genpd_flags;
-	pm_genpd_init(&pd->genpd, NULL, false);
+	ret = pm_genpd_init(&pd->genpd, NULL, false);
+	if (ret)
+		return ret;
 
 	sps->genpd_data.domains[index] = &pd->genpd;
 
@@ -128,16 +131,21 @@ static int owl_sps_probe(struct platform
 	for (i = 0; i < sps_info->num_domains; i++) {
 		ret = owl_sps_init_domain(sps, i);
 		if (ret)
-			return ret;
+			goto remove_domains;
 	}
 
 	ret = of_genpd_add_provider_onecell(pdev->dev.of_node, &sps->genpd_data);
 	if (ret) {
 		dev_err(&pdev->dev, "failed to add provider (%d)", ret);
-		return ret;
+		goto remove_domains;
 	}
 
 	return 0;
+
+remove_domains:
+	while (i--)
+		pm_genpd_remove(sps->genpd_data.domains[i]);
+	return ret;
 }
 
 static const struct owl_sps_domain_info s500_sps_domains[] = {


