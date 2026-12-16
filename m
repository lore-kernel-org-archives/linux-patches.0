Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439426;
	b=ThurUJGCSkxKe6NieY8XKJ7KhieDfTgzJHdV3jZY8JRed7/54lA+nktXRyE8/bOnOTwO
	 ffWOUXhcPiy1Xgg+6JA9q0OoxqHXEZm20U/f6Z+5I7oWmqaoz5l/gmGsTwQDL4Nl52jma
	 b4qsgROZFgRVp7ARazSuvf9+KGV6SEOR5OqO4tLy7WF8LlqR4Ncp+55CqvXFl/tBCCOvD
	 4JuFICmGKU0pvPVutxX2RzH9lWYlFj6XO6dWaKKovVgpRVBOQz4HCWN6k6VNnFW9NI6w5
	 VgLf6gz3jaPer2Y/yOxr2rWg1sclxh0jm7ipPctBY6igbXsr7iwwj5X8KTLpHgcaRrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439426;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jrjjyowxS28uovDiEVZp1/xsM6GlxFhMYJ8jFOn4psE=;
	b=GnIbhTt/FuOEqqB+sETgP1mlBlNIrldnccxR8Lyvzj5/tHC1EavPZYbW1wAY2+J0ZGsV
	 DqRz4mrRxZcCYCQQoN6nQ69GngMsOo4MC+hWPFnznI3PYLDc+wVQkz3DiLMTSc/mz/C2A
	 u4i1SYolOLG97PBYo1c4nujkNaLHjeAdRLio0DDBsqQ0SjpGTv9pQoP7fhQztZlKSfqsV
	 JrqPj4n/jEm+14k6fUZpdJeQG9H5EtDsIj4n9n1ZuCTHBCF4KGeb4q4q5/4DubtNnoeY+
	 V7Hb/c13VTWt8ADStF66MM2uObAipi1R9LpJoa/6FrHP/s/Enf+zgfm4R51cFq3huMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DW4kJlTl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58611606A31D;
	Wed, 16 Dec 2026 16:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DW4kJlTl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA2241F00936;
	Wed, 16 Dec 2026 16:43:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439426;
	bh=jrjjyowxS28uovDiEVZp1/xsM6GlxFhMYJ8jFOn4psE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DW4kJlTlAsThlcqyU7F6m31O+dyLvpyvDffaYBVwZnfCU+VmiVZoG+OoG9vX4E1SP
	 H3Vtnyboyqt80k3L9U/drAcXOKCzmLnloTIx6PNU5E4K7EAy9KTUnj7lqJ3wUYtWSI
	 jj1oI5icLr0lKp9I4uamddFD1uqq2us2Kya5w4b8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Thierry Reding <treding@nvidia.com>
Subject: [PATCH 6.18 694/986] soc/tegra: pmc: Support nested PMC power domains
Date: Wed, 16 Dec 2026 15:49:13 +0100
Message-ID: <20261216145345.543948364@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -1471,8 +1471,11 @@ static int tegra_powergate_init(struct t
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
@@ -1487,6 +1490,7 @@ static int tegra_powergate_init(struct t
 			break;
 	}
 
+put:
 	of_node_put(np);
 
 	return err;
@@ -1510,6 +1514,7 @@ static void tegra_powergate_remove(struc
 
 static void tegra_powergate_remove_all(struct device_node *parent)
 {
+	struct of_phandle_args child_args, parent_args;
 	struct generic_pm_domain *genpd;
 	struct device_node *np, *child;
 
@@ -1517,6 +1522,20 @@ static void tegra_powergate_remove_all(s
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
 


