Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435851;
	b=UzNAsqOTP/2Ly9dL05Xh8forVLlf3glCfPcfZa7YmxsiqEwkbIdwK+S2ktF6fLL1sAth
	 IHrYu2rwn266H7oNyMp0hPTtzZut+uoxHf9mtoG+LHU7no9rvYH2qdZuDBIzhPLa6aoZ1
	 nxVH3Gbtom4ozJ/tiI4bgV1zVpmRUFqv0oYQ5V+6n5uq0SJBBGMv0tuAX0AmONtXKvPex
	 pvMJlHja1tC6oiV6SNfDwobQpmwlGrzeHxSuTjVMPWlmNtUsE44wcOW5p60chrKKOVdtP
	 YNg/Lj4BamA9XbKAs0Hmj9BF377qilv72SsTKqzDGaslNILAY3zFFDRt5OxVGTofQXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435851;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7H8RE9WaHJlP+kWlsOXYsjutPWljJ3MjmHOpp5JvP/Q=;
	b=oVM3iSp0QQviWOgr4V637Lph/ZfRHowCd1fOET6LHU1x3QkqyOuIvy0WhCWM2oHE2VK3
	 sEQBnmdHoJhJG4w0tlOXguxGmTei8yRUiu7zyW+qEkCNt2ppypcfSUwbHN9twfKlplZ5w
	 Ti1U2tjwLLKUn6axM9ZNPcScQaB5g2sWT8NeGO7Z5itXP1SAUk53XjYN4kBMO1z73ATp/
	 G7YOL2Vx3GF+JHUcBCjJI4Gsv/z/kkMI4VpI19w/ZgkJbkP/UVI9B+teoMA1/IjTN44x5
	 iPwVclm5NU45XvIZ0T67fm1s8vhXrvzl2YckAyK/IQyAzVB5vjEuEV6GcbR9lqq+eqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uLZDzlgT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E76606A321;
	Wed, 16 Dec 2026 15:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uLZDzlgT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46B1D1F00936;
	Wed, 16 Dec 2026 15:44:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435850;
	bh=7H8RE9WaHJlP+kWlsOXYsjutPWljJ3MjmHOpp5JvP/Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uLZDzlgTfmCaM3vWfehqasIR5qvfrdXN3EleKSMuOQ3oKWpZlTbz/lmc/DGc9yJZj
	 a6Yk8R2fpjkJkSAytB0kMoFX/EQ9Y6IAA7uQ8F4kShToBa6RWnM2dq9AUwkTG6iTn2
	 iT2MCDa0G4ALM7bs91IpBpDpH7wqk++zh4zdcPqA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH 7.3 0846/1124] clk: samsung: exynos5-subcmu: Defer probe until power domains are available
Date: Wed, 16 Dec 2026 15:49:47 +0100
Message-ID: <20261216145404.029460299@linuxfoundation.org>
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

From: Marek Szyprowski <m.szyprowski@samsung.com>

commit 5fbe2d229bd3738ed63c7c9177466ad6bc130f18 upstream.

Sub-CMU devices are added to their power domains with
of_genpd_add_device() during exynos5_clk_probe(). Its return value is
ignored, so if the power domain provider is not registered yet, the
sub-CMU device is silently left outside of its power domain.

Since commit c09a3e6c97f0 ("soc: samsung: pm_domains: Convert to regular
platform driver"), power domain providers are registered only when their
platform devices are probed, which happens after exynos5_clk_probe() has
already been called.

When a sub-CMU device is outside of its power domain, its runtime PM
callbacks race with the power domain state changes, which might result in
losing the proper hardware state. In practice, some clock muxes are left
switched to the oscillator instead of the respective PLLs.

Fix this by deferring exynos5_clk_probe() until the platform devices for
all available power domains are instantiated. Since the probe function
calls __init code, return -ENODEV if a deferred probe runs after the init
sections have been freed.

Fixes: c09a3e6c97f0 ("soc: samsung: pm_domains: Convert to regular platform driver")
Cc: stable@vger.kernel.org
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
Link: https://patch.msgid.link/20261030075325.517182-4-m.szyprowski@samsung.com
Signed-off-by: Krzysztof Kozlowski <krzk@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/clk/samsung/clk-exynos5-subcmu.c |   25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

--- a/drivers/clk/samsung/clk-exynos5-subcmu.c
+++ b/drivers/clk/samsung/clk-exynos5-subcmu.c
@@ -6,6 +6,7 @@
 
 #include <linux/io.h>
 #include <linux/of.h>
+#include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
@@ -153,13 +154,31 @@ static int __init exynos5_clk_register_s
 	return ret;
 }
 
-static int __init exynos5_clk_probe(struct platform_device *pdev)
+static int __ref exynos5_clk_probe(struct platform_device *pdev)
 {
+	static const char pd_node_name[] = "samsung,exynos4210-pd";
 	struct device_node *np;
 	const char *name;
 	int i;
 
-	for_each_compatible_node(np, NULL, "samsung,exynos4210-pd") {
+	/* Deferred probe might run after the init sections have been freed */
+	if (system_state >= SYSTEM_RUNNING)
+		return -ENODEV;
+
+	/* Defer until all needed power domains are registered */
+	for_each_compatible_node(np, NULL, pd_node_name) {
+		if (of_device_is_available(np)) {
+			struct platform_device *pd = of_find_device_by_node(np);
+
+			if (!pd) {
+				of_node_put(np);
+				return -EPROBE_DEFER;
+			}
+			put_device(&pd->dev);
+		}
+	}
+
+	for_each_compatible_node(np, NULL, pd_node_name) {
 		if (of_property_read_string(np, "label", &name) < 0)
 			continue;
 		for (i = 0; i < nr_cmus; i++)
@@ -177,7 +196,7 @@ static const struct of_device_id exynos5
 	{ },
 };
 
-static struct platform_driver exynos5_clk_driver __refdata = {
+static struct platform_driver exynos5_clk_driver = {
 	.driver	= {
 		.name = "exynos5-clock",
 		.of_match_table = exynos5_clk_of_match,


