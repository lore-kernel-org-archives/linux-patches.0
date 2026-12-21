Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868809;
	b=3k67pAUuQfJ+PcFyb+cnB5AuV796PDvBmAmcjLqW3rr1mb+XcK0cTU/Nc6acDK3fvkRC
	 j36DKxb8azVMXy/CF9AwnC+AF2FdNZzCoeMeKtf/OcIzdpMRnOE+jb504OKVCYcf421CA
	 BV8TZ/R92B5fvF/pvS4VxbxDdYOzDEAPaV4oN4VIN2lDR2wvubNXKy/UcEFlMIwYOV0tb
	 eNuxkqrywHpkB/bvSoSWr+N7uUxQBjszo699Ki8JRfLL2W+w15+hKXPKqY68BYqf/Xnu1
	 R/Q98M3suXXW1FWYddL7eoF8y7Ft+synjSrUltZqSVwb7Phe3OIB0vZTuFVVyoUmqgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868809;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JpCG95CM4RorP8920+mx8CE2RGratrhCZ49P7uqomIg=;
	b=NQPupvoMJWyfxFfL73lL4kxChzvX6o5SQPmsfXYq4kSKAKEEYES45Xwf/nDsLMEDbFqy
	 t2gGlYETtoOVDF3EVIUj76v6NDca0gVY3zPvhmsIt1Jr4pG7JLEWc18KxvuELSHe3CFQ8
	 6TRZYNEkO/uOM45MqdL7QCOKssY0wObAjOayifU9wv6nB+C7eZfA1sIYSkstZWzjxTHEV
	 aF8+WPB/AUFt3aAdbkIcsEw157bqE7bnTubyh6LfAjeIi/HySPaRZxZaoVaiOwTE94C4W
	 quJAF87M69ABZ5cr8c+WXAESquxfuYtGq3jVL1fgtd7ou7jmbp3fdPjHVNOvVWDeT5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f4htvJIA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BE7606A31A;
	Mon, 21 Dec 2026 16:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f4htvJIA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EA561F000D9;
	Mon, 21 Dec 2026 16:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868809;
	bh=JpCG95CM4RorP8920+mx8CE2RGratrhCZ49P7uqomIg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f4htvJIAaPtMWQIzyJcGSsdEKscNtvrH53hCUwZKHj2CKM0hE/0Hw7JTdB5ywIaGb
	 ZvkjOyjBDFJ4BKNbS8z3KoSNRbZmc0knoiPJ96uwKyPdhp9GF+CKJQuP9G1hX9liri
	 VAL+bk/HcXHKuOFT4so0TBGCYFWLO00ZEW2gg4oM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 145/359] pmdomain: rockchip: remove subdomain links before the domains on error
Date: Mon, 21 Dec 2026 16:50:45 +0100
Message-ID: <20261221155109.445649918@linuxfoundation.org>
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

From: Arun Iyengar <aiyengar1990@gmail.com>

commit 7d60e6dbb7333d10e101095f7f0c36aa9fa34e44 upstream.

When probe fails after some domains were registered, the cleanup calls
pm_genpd_remove() in domain id order. That fails with -EBUSY for every
domain that is still a parent. Reversing the order does not help: on
RK3588 RKVDEC0/1 have a parent with a lower and one with a higher id.
devm then frees those domains while they are still on gpd_list.

Remove the parent/child links first, depth first over the DT nodes.

Fixes: 79d12b7a7f22 ("soc: rockchip: power-domain: use pm_genpd_remove in error cleanup")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/rockchip/pm-domains.c |   33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -997,12 +997,45 @@ static void rockchip_pm_remove_one_domai
 	/* devm will free our memory */
 }
 
+static struct generic_pm_domain *
+rockchip_pm_node_to_genpd(struct rockchip_pmu *pmu, struct device_node *node)
+{
+	u32 id;
+
+	if (of_property_read_u32(node, "reg", &id) ||
+	    id >= pmu->genpd_data.num_domains)
+		return NULL;
+
+	return pmu->genpd_data.domains[id];
+}
+
+/* Remove the links depth first, so each child has no subdomains left. */
+static void rockchip_pm_remove_subdomains(struct rockchip_pmu *pmu,
+					  struct device_node *parent)
+{
+	struct generic_pm_domain *parent_domain, *child_domain;
+
+	parent_domain = rockchip_pm_node_to_genpd(pmu, parent);
+
+	for_each_child_of_node_scoped(parent, np) {
+		rockchip_pm_remove_subdomains(pmu, np);
+
+		child_domain = rockchip_pm_node_to_genpd(pmu, np);
+		if (parent_domain && child_domain)
+			pm_genpd_remove_subdomain(parent_domain, child_domain);
+	}
+}
+
 static void rockchip_pm_domain_cleanup(struct rockchip_pmu *pmu)
 {
 	struct generic_pm_domain *genpd;
 	struct rockchip_pm_domain *pd;
 	int i;
 
+	/* pm_genpd_remove() refuses a domain that still has subdomains */
+	for_each_available_child_of_node_scoped(pmu->dev->of_node, np)
+		rockchip_pm_remove_subdomains(pmu, np);
+
 	for (i = 0; i < pmu->genpd_data.num_domains; i++) {
 		genpd = pmu->genpd_data.domains[i];
 		if (genpd) {


