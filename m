Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868819;
	b=Nfz5HA9Z+zJ+njQhgupdP/xhwsztixehtI0PNo+SjMv+qvuyfuYaFWRz0LjvQbNn9XWZ
	 qVMe2SRLZXp0W14OS7tGqi5G9ZbkzcdSsWTD4cQm6CN4hHncz0ofhClV5fRYaCWWYqJNj
	 2eqXda/6of9MnnOHbuPldW7OHqIcDJLa11pr9IBLzU5mIxbMirXhQ35ezcTnWXyCOZNFL
	 W6mNOCVs4SbOoIiA8n7nQJNlMdNtmtm9eeagRRZjcCzI8ClfWGYi6tkk30CoJOnzXF5xK
	 SQdiJZdgWcU5qijlaixGMG+iS/1zUfBT+dhmEJW8GmM8ITTlvFZPfs9ofddoWo/+D1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868819;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iUjjsUlJdIqJQPn9bG4IWlbdcMK5IArjut+uVTg7IaE=;
	b=V1kgqPpJxG/mT1vIYllZZonr1zmS1rulOGCy+6ebSPbcnz2384f2Ds++/GkOSkzJPG37
	 2QojHgSY23P/15nO4HcTCZ57o/HJ2/p3rVX4PcJBKanCzc9lpHq1nnz7mMDzsosBXdrWj
	 vPj0/laRo8pL+rtaxSNSfwmNeDDvAdwm7cEir3FRHCgu8TQby47lC/q+MOnyQNhkO27T8
	 pXJ3cTQXaxH/mfVdxollKla1heAfF7zYAruFnxSTsxOAd5+SwJfQPZx7CqWOhhgw6WQ4J
	 /Egbdw7UYxkwDE+q3zCDdfT4XXluKOY5eMHRna2Qr5FxVBYsKHULT5FQCDs60eE6yrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k2acfq8W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C799606A33D;
	Mon, 21 Dec 2026 16:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k2acfq8W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E1381F000D9;
	Mon, 21 Dec 2026 16:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868819;
	bh=iUjjsUlJdIqJQPn9bG4IWlbdcMK5IArjut+uVTg7IaE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k2acfq8WtoBXD3aTKgZIIbd6a/upQSFlhngHR/0ghW4nd5wXklOkadt+VNguRv8tz
	 UpI9j28txVEtXKYnuPV97VpzWOvdW4lz0vErPfTAbsrbAS+cGsv+C6VmZYL6xxgNZz
	 pOnF/cxfhwaN2NNYfVKfOrG8rtt5vUMpjOl15gKs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 149/359] pmdomain: ti: Unregister TI SCI power domains on removal
Date: Mon, 21 Dec 2026 16:50:49 +0100
Message-ID: <20261221155109.538643139@linuxfoundation.org>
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

commit c98b3663acd34ecda3c1e983932b43750d129be5 upstream.

The TI SCI OF provider and power domains outlive their managed storage
on removal. Remove the provider first and pair each successful domain
initialization with a cleanup action that also runs on probe failure.

This issue was found by our static analysis tool under development.

Fixes: efa5c01cd7ee ("soc: ti: ti_sci_pm_domains: switch to use multiple genpds instead of one")
Cc: stable@vger.kernel.org
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/ti/ti_sci_pm_domains.c |   22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

--- a/drivers/pmdomain/ti/ti_sci_pm_domains.c
+++ b/drivers/pmdomain/ti/ti_sci_pm_domains.c
@@ -218,6 +218,16 @@ static bool ti_sci_pm_pd_is_on(struct ti
 	return is_on;
 }
 
+static void ti_sci_pm_remove_domain(void *data)
+{
+	pm_genpd_remove(data);
+}
+
+static void ti_sci_pm_domain_remove(struct platform_device *pdev)
+{
+	of_genpd_del_provider(pdev->dev.of_node);
+}
+
 static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -226,7 +236,7 @@ static int ti_sci_pm_domain_probe(struct
 	struct device_node *np __free(device_node) = NULL;
 	struct of_phandle_args args;
 	u32 max_id = 0;
-	int index;
+	int index, ret;
 
 	pd_provider = devm_kzalloc(dev, sizeof(*pd_provider), GFP_KERNEL);
 	if (!pd_provider)
@@ -287,7 +297,14 @@ static int ti_sci_pm_domain_probe(struct
 				is_on = ti_sci_pm_pd_is_on(pd_provider,
 							   pd->idx);
 
-				pm_genpd_init(&pd->pd, NULL, !is_on);
+				ret = pm_genpd_init(&pd->pd, NULL, !is_on);
+				if (ret)
+					return ret;
+
+				ret = devm_add_action_or_reset(dev, ti_sci_pm_remove_domain,
+							       &pd->pd);
+				if (ret)
+					return ret;
 
 				list_add(&pd->node, &pd_provider->pd_list);
 			} else {
@@ -316,6 +333,7 @@ static int ti_sci_pm_domain_probe(struct
 
 static struct platform_driver ti_sci_pm_domains_driver = {
 	.probe = ti_sci_pm_domain_probe,
+	.remove = ti_sci_pm_domain_remove,
 	.driver = {
 		.name = "ti_sci_pm_domains",
 		.of_match_table = ti_sci_pm_domain_matches,


