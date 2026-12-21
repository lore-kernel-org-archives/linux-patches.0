Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868821;
	b=jNyEWrdP821d/U6cWWGfzzuvluzNygJvt028/yk7KCM8tN0ArF6dvrN1vri/25DFUvLN
	 Pue3IC1HkZ3cr2qlXOF235SmchiwbmAoY9rME8j+kALVPUCnCz488KXhTnI/vSjhiDsPU
	 5Jb9TwjRwFbLphWzBBBcZaBnUVQIB4QnAQtmm8I40zY7o4v9It2L3Ja13N7tOUkjctRhe
	 ipsABGVb8hv8v85KPXju6kuxMPVix42uTGx6irTjOCjpdYMBXRwKzgm1ScjnW9EXC3s4L
	 7EUPuOysir5ydrgP7WEeS/tq/e5zKKz9jBCvXwGeqyQmTY5EFZJD6OEWp+1/4HUMkpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868821;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+zezW/YL3k4j6UoczAVJoLh6hsLMJN3F5OJaAOEUDQA=;
	b=IsiWuEI5EUcqDXtwkMn314lYViv/91WJbIsu6MTSAvxcnI7fBV7rM1ndI9XDnkzSrmvA
	 BD1oNHdGnnJ/HYmOlyFGc8RVT4jWHNefXbQDX7wyw1lxPSON/5XEQI71mods19tKHMJE/
	 jN4InXBFnF2RPeM7UlCPE/y+c/FsAX1ZmjEUDGeqG3GkEgB3dxOREh7DnPaBeHRr1ctSX
	 gZwiVXSMfYl8Ptv1Qo080gc1bJtsDLAAhK2fvEjQypCxUhMzhZbx8hvFTu5J1/5RsNUIC
	 ca6HR3B6+Br8r9KWqf205fa4O0zPabU2D/PL+DaTsXZ6Q1qJaGF8rdHs0F7iNgGM7Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bmlhXhDu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942CD606A338;
	Mon, 21 Dec 2026 16:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bmlhXhDu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 018881F000D9;
	Mon, 21 Dec 2026 16:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868821;
	bh=+zezW/YL3k4j6UoczAVJoLh6hsLMJN3F5OJaAOEUDQA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bmlhXhDuGXoQbU8t4T6wjKTOGCAi3N/UkaBskiH4seboDQ3UooeGfwPBBa7WYXtSq
	 R6yuEMxtYg7XhKh7ukJuP16gSU/lPFI3ps7pdXY5DeCJvvEz3GjMys9nSU/AAT7EJi
	 iLQPYHSgtoBY/rvPHbRnpmNBfCTBO6rgwt5EV18o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 150/359] pmdomain: actions: Fix potential stale domains on probe failure
Date: Mon, 21 Dec 2026 16:50:50 +0100
Message-ID: <20261221155109.561010652@linuxfoundation.org>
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
@@ -76,6 +76,7 @@ static int owl_sps_power_off(struct gene
 static int owl_sps_init_domain(struct owl_sps *sps, int index)
 {
 	struct owl_sps_domain *pd;
+	int ret;
 
 	pd = devm_kzalloc(sps->dev, sizeof(*pd), GFP_KERNEL);
 	if (!pd)
@@ -88,7 +89,9 @@ static int owl_sps_init_domain(struct ow
 	pd->genpd.power_on = owl_sps_power_on;
 	pd->genpd.power_off = owl_sps_power_off;
 	pd->genpd.flags = pd->info->genpd_flags;
-	pm_genpd_init(&pd->genpd, NULL, false);
+	ret = pm_genpd_init(&pd->genpd, NULL, false);
+	if (ret)
+		return ret;
 
 	sps->genpd_data.domains[index] = &pd->genpd;
 
@@ -127,16 +130,21 @@ static int owl_sps_probe(struct platform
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


