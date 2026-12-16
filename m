Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441957;
	b=HJGh5G2c+xrvyqHSJJq5/dIRlVWzTtN+NlEIM2XmOidVlMjp6+hfVH56MMJ1T5bN9CPv
	 jMNoE3+/KzlC+5Am29l2IwZvrlbWcNlpURFS0oUIE1JZGOF9n/1Wzn8Y896AABOYTXY+/
	 1h1b4TH135frEl35MNZJjsql4r/jGYbK0yjk3m4jR/8Vgq359ttheDCZI2akLw/MpTerL
	 kN+tyM7x9tM4xLhDBe/6o5PPebZTgxstGow6RXWfKjC3GUwdxniLWAg2aFsJ6n4sDjGpL
	 7ijg5S38CMbpRbfX1+zU1oO0MVi5/XTwMPtyWVTqr1wV8hngsVLqc+OVXCnxPcL//xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441957;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PDvtIjziw/pmSzXfaYCPx+ZSUK/Q5fxn/zQRUplvLxU=;
	b=oGc0uJ/dqzA4BMCACgst8M073FSphfmsEWwetcNyzifmTycUdqHc27uC4z7a/xvD1o9n
	 yDngw8iuiylUQKknbFNUjexX/QcS9F5/hm9idEGC7+dyb8OJhRTp+Id+ovEoeP0l9wMkl
	 QKmKE3/Aq/31y/8KL8yGY416mk0lXtCCUJi9IQd322fr5/OG5kpagBaLrgWxhOQ/WGJrg
	 ZXsTwv8darm8sLaVrILIHinhk6cj5eEtYY4tS/zVSpMnl0MM8ztnk3UZrp/s62UpTDodk
	 ZoDZ8HLAIcj34p3GeXHujhvi5D1Yozd+G4gzanIgl6WQzX7WFfoEbwZUp7nHo4fLvQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R90sTNI4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A8E606A320;
	Wed, 16 Dec 2026 17:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R90sTNI4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A55E61F00936;
	Wed, 16 Dec 2026 17:25:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441957;
	bh=PDvtIjziw/pmSzXfaYCPx+ZSUK/Q5fxn/zQRUplvLxU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R90sTNI4FV36lPzyuFu2l1sCKviEhEZ8EmjRrMKQZJFVBrV2WEfeGZw5YhV0LlZmq
	 +DRXSvLjqS2i4frnl/ZAqbMOc1hdP04IITRX/JUuOY7yB4y53BvdkdmuYGV1TJHq0G
	 YroyefFVti/AbvHrmFTtzwRu9z+T8fQkY/lucQ2o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Thierry Reding <treding@nvidia.com>
Subject: [PATCH 6.12 609/747] soc/tegra: pmc: Support nested PMC power domains
Date: Wed, 16 Dec 2026 15:51:19 +0100
Message-ID: <20261216145322.011788827@linuxfoundation.org>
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

From: Mikko Perttunen <mperttunen@nvidia.com>

commit c6935858d13498f24b305aff53bd1123da6a8671 upstream.

The PMC power domain provider implementation currently supports having
parent domains for its domains, but only if the parent domain is
registered before any of the PMC power partitions. In practice, this is
the core power domain.

On Tegra210, the TRM documents that part of the NVDEC hardware unit is
in the NVJPG power domain, and that the NVJPG power domain must be kept
powered while the NVDEC domain is powered on. Hence, we should model the
NVDEC power domain as a subdomain of NVJPG.

To enable this, support one level of self-referential subdomains in the
driver, by registering all power domains first before adding subdomain
links, and correspondingly removing all subdomain links before removing
power domains. Without this, a non-topological ordering of power domains
in the device tree would cause a probe deferral that would never be
resolved.

Cc: stable@vger.kernel.org # 6.19.x
Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
Tested-by: Karl Mehltretter <kmehltretter@gmail.com>
Link: https://patch.msgid.link/20261015-b4-t210-pd_nvdec-nesting-v1-1-39a36b622eac@nvidia.com
Signed-off-by: Thierry Reding <treding@nvidia.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/soc/tegra/pmc.c |   21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

--- a/drivers/soc/tegra/pmc.c
+++ b/drivers/soc/tegra/pmc.c
@@ -1475,8 +1475,11 @@ static int tegra_powergate_init(struct t
 	for_each_child_of_node_scoped(np, child) {
 		err = tegra_powergate_add(pmc, child);
 		if (err < 0)
-			break;
+			goto put;
+	}
 
+	/* A parent powergate may come after its subdomains in DT order. */
+	for_each_child_of_node_scoped(np, child) {
 		if (of_parse_phandle_with_args(child, "power-domains",
 					       "#power-domain-cells",
 					       0, &parent_args))
@@ -1491,6 +1494,7 @@ static int tegra_powergate_init(struct t
 			break;
 	}
 
+put:
 	of_node_put(np);
 
 	return err;
@@ -1514,6 +1518,7 @@ static void tegra_powergate_remove(struc
 
 static void tegra_powergate_remove_all(struct device_node *parent)
 {
+	struct of_phandle_args child_args, parent_args;
 	struct generic_pm_domain *genpd;
 	struct device_node *np, *child;
 
@@ -1521,6 +1526,20 @@ static void tegra_powergate_remove_all(s
 	if (!np)
 		return;
 
+	/* A parent powergate cannot be removed while it has subdomains. */
+	for_each_child_of_node(np, child) {
+		if (of_parse_phandle_with_args(child, "power-domains",
+					       "#power-domain-cells",
+					       0, &parent_args))
+			continue;
+
+		child_args.np = child;
+		child_args.args_count = 0;
+
+		of_genpd_remove_subdomain(&parent_args, &child_args);
+		of_node_put(parent_args.np);
+	}
+
 	for_each_child_of_node(np, child) {
 		of_genpd_del_provider(child);
 


