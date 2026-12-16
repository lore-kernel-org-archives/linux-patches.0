Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435901;
	b=rZHEmtbt9HbqeZmdgfrGMEoptqVrNxBjneka31/PrtR/nKkr5FV+RqyIS5c5I7q+tf5z
	 qd/PeD13zj1QCSQ2iZG3xN+4TCIzWEyFVOnKo0ZD3400NxbHer+JiFpe9wGfjZb5GvIzR
	 EsShKmG2VvMFmgPhIKvqZFebT0/ChRneS/b5jczpcaQo3BnZZyzDsVup+Ew59Qt/qwrC6
	 NOIEoYPrqN0la+84srQZRLmNYTbmZG72ZJY/jKhO/nKMkaJaSHaZ8WLo/v2vo/Syc1zxr
	 nCZGC52pCA62MClfYNqMtEswCMnVLdilonJ1QtIdilnJ1jood3fXzmAJuB+VoT9QlPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435901;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NMfdtHI8P2zSQLfaoRLclXrMsu74OZEGp4RztUcoSJc=;
	b=3IXGlkIrifHa5/Ycjs6AwQ0pTPWQ6uMncJtKR0gG1iwu0gp7CtGVtw+Dz7Gp4dL+nxYW
	 +57jSApxDhvKrf2TYcfvdw2ivNAzdKNQb0RCq4u86E/ooNgRyVRqFFoH+t8B6J5d8gkIp
	 +tagHOO9NFBbjOpSbhbH2Jh+p+1PmftQe4FJmuHUJmvaYvjNEPu9NdzvQHzwXJMIAMEPU
	 TrgPocRmJYe4XtotuQPmkxPo2YbmdqPgtBkda3z59E3P2uH1AKabTr24kJGkvBh2SNhPj
	 7khW+KgcBK9gG2/GKu5Z3gaf07yaqBh3yyzB59DcHL4YK+EURHa/0V0buiAzJI97hmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CHs83Smq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39795606A31D;
	Wed, 16 Dec 2026 15:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CHs83Smq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B63991F00936;
	Wed, 16 Dec 2026 15:45:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435901;
	bh=NMfdtHI8P2zSQLfaoRLclXrMsu74OZEGp4RztUcoSJc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CHs83SmqvmG4YG0AIcAkzD9M4yvIBpFYbMV3qiDT6IiPRdFayeqAoKHzoJjGPo8I1
	 s+f3QcPVn22JqJY1nsXUw7IQ8nn2s+ktG0dhNBlF1FrDUED92lBlbmU20rTCYZPppd
	 rk7I1YTrDaO6XX4nfFbq2XTZixsnjZhKtkUkd5ac=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Thierry Reding <treding@nvidia.com>
Subject: [PATCH 7.3 0826/1124] soc/tegra: pmc: Support nested PMC power domains
Date: Wed, 16 Dec 2026 15:49:27 +0100
Message-ID: <20261216145403.523018885@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -1524,8 +1524,11 @@ static int tegra_powergate_init(struct t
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
@@ -1540,6 +1543,7 @@ static int tegra_powergate_init(struct t
 			break;
 	}
 
+put:
 	of_node_put(np);
 
 	return err;
@@ -1563,6 +1567,7 @@ static void tegra_powergate_remove(struc
 
 static void tegra_powergate_remove_all(struct device_node *parent)
 {
+	struct of_phandle_args child_args, parent_args;
 	struct generic_pm_domain *genpd;
 	struct device_node *np, *child;
 
@@ -1570,6 +1575,20 @@ static void tegra_powergate_remove_all(s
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
 


