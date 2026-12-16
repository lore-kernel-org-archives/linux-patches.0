Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443960;
	b=iR7ro49SoV5sokGzfhTSCUxz0xrqyASylTlQ6qJCnw+AqeyfEaYqDioB4ZciYljY7Oj6
	 XqoxRyex42+/Gr/0q2S7UBC/Ucyo+l630Fe9+yotJRsMe86XqLW3Wl0xZ66pgJ4ndmiqB
	 1+ZNmO2qXRDzDfPGdP1ZEm4IR3jli5ZTCtmkgShlMsNISdMU4OU6dmtzdClX16TgvI13V
	 ly2Gv+PDDp5XbUcxCMBv0baqC2MBCTeWo7DoNSh71yO1lXcOrJTfSYSb8ayZ+XlVyCj5L
	 fgntEifFrWRym3v3rMaMg+VnZ9fc1oX4drXR9cZy//g66eIOId8MuBfih1L0ZnulZTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443960;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fKUhIOm7f/bka4FkGn9fca3rtWlV78lzwKgfZloStj0=;
	b=l6JRYjjCcw0vbSdkwchVW9pEf6f/MoN3vy8zlLMQgtNySN6Qics3Lb2EkwVRnB1i5J/o
	 mW2t4hUTegtB/KGSeVqXqtMhM2+cowKsYAUnCDAqBy62TQHJA0FgCpwX1VbgHuM2eoxVA
	 PWBBdkbHRjZxgrvWVfOKd7yNn5c0Ov6zmtZ+UmLcXXVlJW6DSuEzYAP+SYAl0Tf72YWZJ
	 3ZXrH+qur4NtSVmR6xbLhI61T1sREUW61vbiRpU28rN5uhVY3sQdzqQ56kwPLUxbyrCLj
	 Xs5WIRu+ZKJPtr2X3fD9/x+LylT8SpnTFuD69kJvAbU9ecxs4vHrWhDmudJ5LZvHfYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lFntmVfn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD97606A332;
	Wed, 16 Dec 2026 17:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lFntmVfn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23F091F01565;
	Wed, 16 Dec 2026 17:59:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443960;
	bh=fKUhIOm7f/bka4FkGn9fca3rtWlV78lzwKgfZloStj0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lFntmVfndrNHSpv/SWFn4Xn+Co/LhbDM3IFncd6NQ4zGDoH47qx9D8i98WnugQVyG
	 ic75HdDkq8DBxC59ZQI2hWhv/ZFoyKMF9AAGMB9V9vdr3pUeZRSianGZL7bEaWBfpp
	 1f4rneszFGJAQNFPUBayDFbBKbCmuD10MtD4ekBI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH 6.6 533/631] clk: samsung: exynos5-subcmu: Defer probe until power domains are available
Date: Wed, 16 Dec 2026 15:51:49 +0100
Message-ID: <20261216145308.372290047@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


