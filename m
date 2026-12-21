Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869728;
	b=vFdd7SW0WQhfYjJSiQ7Y+cSlSLiKbI3MFb751rbKA6KKv7ltHllr6rqZh4aSLqTIIuV6
	 9hM7ckY4T0ybeWuyy7SRxjyYAo88Y+sDRXZiB8IOD/EM/doc27Trj5xVRGIfLKFQ5sSjS
	 RpOveX5nEUo6V5puEQhehKQyd0ZKi3ZO5gaWhA4eozejPVJV/K/qdL9wBfFgbVI3pTfvx
	 pH35dVhg5HVQqx+gVYL1YhXwFurtS7StxRJJtlD8qWl8smklsYeJFQgR3vZMf6nhUfVK9
	 0m/6EYKwnOGO4w7ToI/ns4EwJSyYPQ1GOhwH9EWM2owsNYKND/RBEjLXVl63FuP6M5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869728;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bCHG5mGWEuLICP0cRohAZemcacp20nhnbx0U+/DLg5k=;
	b=BLkrG2XJrwjonBaswMbTngXHEG9sEiI1IXTUfiuBTgIaaMV5kGgh17RbwnkLV2FEbFTE
	 nRUVMu00TrlHXVMIHljjkj9h1Pxp86MflneyMdPWqtv8x35tFTFhkY//Y6RxhvTZgbmd8
	 jxNpqi0fN5QkLoUjkq0PPOojJSf7fFIe827+52ndKXuu3jmG+zuiyKhy5JoubkvijbO/e
	 CowdZ94x/fZNHfImMWKF0+9e/UT+4nHvXxyb9vdPUmvwV8BLLco2I0PugyRqA6Bb4D5U2
	 QNKhSa7g5h4CfcXx6Aok3th3PPyMCBESVBHG9bIhpARIRcswJDFOf7EJ/1ys0o7uH7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zkalz55d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19EBE606A33E;
	Mon, 21 Dec 2026 16:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zkalz55d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72D041F000D9;
	Mon, 21 Dec 2026 16:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869727;
	bh=bCHG5mGWEuLICP0cRohAZemcacp20nhnbx0U+/DLg5k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zkalz55dqNv0Tmgvthh/72ak/c5LOkHnl6Kn2SkNRUa0gSk6aucRTcOayqXIZLKo7
	 1MNxGwSNebOxAbnWyV91uvkvXXBZHszbUw08vklYzNiR2+0bx3/yqr4kqSMZ9+gICP
	 0EniOf8ILFQA027mTCKZvuR0RmI3Km/ja18TXXS0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 152/336] pmdomain: rockchip: remove subdomain links before the domains on error
Date: Mon, 21 Dec 2026 16:51:33 +0100
Message-ID: <20261221155106.875722096@linuxfoundation.org>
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
@@ -966,12 +966,45 @@ static void rockchip_pm_remove_one_domai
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


