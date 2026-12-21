Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869740;
	b=1ieGXXt1IIMjS++1rFZbWUUcJ+uCLWW/bVFlcR1cg0/EP5JsKv5grzzIWMxJr7A472n2
	 Hy840eYILJSs0I/DB9rRG9c8WLAWWBo45In8+i46m74A/6W4B2GGuS7bpEd3T8vMoCfHV
	 paHzLTP6MtRPyuLFMhaHUkvmJVOeaXCdFgx7NUuDlqrRCvODXL2fPj2l7ItVIc47zSmUB
	 4NBCXZU1xbMM7p6uU+sJRMrI6iLN+5GrQlNayueKzgCcJQkadypGWz8Eh9yqiJpyk5eGc
	 on5jaYeXDTz9tJqTjZOPVrRPEvmWn2hVbOrnFcn9ywyG+lzXuuvT0QvmiPyDoTZUJ0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869740;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F3SABMyflM2acK0WWgQVCstUpizTEfUuJcOvklLCqTs=;
	b=L0uSEhcvKOC1q4yVbb8E8xyBcFCzJawQUkewxqglrq5e+Y6TCcj+9yYbSNE1l+/W+7qe
	 zQBXrfCfR8dYvoQHMnT+vLa/BFlk+zJqodqq3MfNlEaEAw4I6RJu2uebADUgUyCaOOAmV
	 yj4DeaBmKKBDd+6nLsM5kcMurMR7DaAaWApkibZvbfHLXxjukAOhvZOswypUb8Hm5QqyG
	 jmTr8DSuTIamaZSUi4jWyaMPMBuZQuGgD8jcQEUriMwo2PysMR69nyT92WGCZXibhk2S/
	 bchGjZDmU8UwJR60oL+KP+CFnP3DQVZKvfyIC+oWzmebwz+FUP+bbOJqzycVYbjRuTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qd90G+aG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8770A606A337;
	Mon, 21 Dec 2026 16:15:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qd90G+aG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAA0E1F008B5;
	Mon, 21 Dec 2026 16:15:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869740;
	bh=F3SABMyflM2acK0WWgQVCstUpizTEfUuJcOvklLCqTs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qd90G+aGu9nc/Huk8/T9l74AvYQGC4mP5hgsxyN7jZVbSkFk0Z7wg1CxeQKwy4Z3a
	 JP1s/bPzwxeHxBfiR9iX7PQzWYb5jjA1Dk3Rjauh72JGZIDYzeZQ53fDp+D4tYkbPi
	 g9XD+bBIvic8DZbjkuZNquJH2M8iR08NlhQWik8k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 156/336] pmdomain: ti: Unregister TI SCI power domains on removal
Date: Mon, 21 Dec 2026 16:51:37 +0100
Message-ID: <20261221155106.967679783@linuxfoundation.org>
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
@@ -217,6 +217,16 @@ static bool ti_sci_pm_pd_is_on(struct ti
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
@@ -225,7 +235,7 @@ static int ti_sci_pm_domain_probe(struct
 	struct device_node *np __free(device_node) = NULL;
 	struct of_phandle_args args;
 	u32 max_id = 0;
-	int index;
+	int index, ret;
 
 	pd_provider = devm_kzalloc(dev, sizeof(*pd_provider), GFP_KERNEL);
 	if (!pd_provider)
@@ -286,7 +296,14 @@ static int ti_sci_pm_domain_probe(struct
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
@@ -315,6 +332,7 @@ static int ti_sci_pm_domain_probe(struct
 
 static struct platform_driver ti_sci_pm_domains_driver = {
 	.probe = ti_sci_pm_domain_probe,
+	.remove = ti_sci_pm_domain_remove,
 	.driver = {
 		.name = "ti_sci_pm_domains",
 		.of_match_table = ti_sci_pm_domain_matches,


