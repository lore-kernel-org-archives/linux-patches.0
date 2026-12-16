Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439487;
	b=UrJktQK4/p/Z6RFvzokb6meQH+u8y1XPxCarcyvBeiEa+u++n4rbvyE6okt2HQubN3WM
	 2uTQMb16tjq0fTvUrG2UL53p+IZzPwIwwvwAT11FMQ0EVq4lG5L7ep2Mat9a+1PeNeb4F
	 hhmfhwlC6uysCr1WL2lieBzY3nz59kka5GywUk1hUGK2COzZe9lfLo2aXVeV87jCSfwVF
	 wUBHPbqBpCjEnxXGY4wlpvUYtZ8fcfL4gzk5fv/Ds2SYHjWPYDC5xPMuNXj0K+3zF1+iP
	 FKGVzu7g30FQsl6Vpj3AFsFs6cVM2qFX3SddkHzg2fOql5OKcir4zbKNAMgZrhm9WOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439487;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1MgQXPItdhom9fSZNjnrMqq7pxYmWHVq6JzfhtwRn8g=;
	b=IypW6uTb6ljQTclC7hQqg6Fk82KmTnbwOq47JSIlR0SUaHEUJGxJ3/pT0urGcfTYkFnO
	 C1cClxCsUE85ZGf4+llEL1dQxqK9cNSA/flMKp7OnwWPh9PiUOEUeiwfmDTOwGtRRafPM
	 HJfzcCShJqGIIQCSvm8c5xXwvv74PRAuDGNosWpAFaTQfr1bAgqigBFkVQxaPxHm4CmM4
	 GXWLbXmShkZkHM9D/Kfnvyf+EdfVij9ehugPn4iCGdYObdmJPmatAgoF2cb0AWOud9U7z
	 ixZ0TiYBbf7ltxl2u1Ewn0k4S66Kx96nj/58nbadZ87wf9Lv0SHgfJK8t6Msh6a0TRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1SYn3xix;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD96606A31D;
	Wed, 16 Dec 2026 16:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1SYn3xix
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EAC81F00936;
	Wed, 16 Dec 2026 16:44:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439487;
	bh=1MgQXPItdhom9fSZNjnrMqq7pxYmWHVq6JzfhtwRn8g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1SYn3xix1NSf6LGr4Ju6YK3kMf7gREhTCQxkeRA7UKntkRiSwAhjd9Sduty10JqbU
	 h/6xaKtcAltfcM8XcShBlfalJRDq/b/RPOqqLyfmTijsQFiyon97PTM4Vw+HqWU+1k
	 W2g7gyXCtcFR6dSGtRYyG7GbAvnu+gkuas086sXY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH 6.18 713/986] clk: samsung: exynos5-subcmu: Defer probe until power domains are available
Date: Wed, 16 Dec 2026 15:49:32 +0100
Message-ID: <20261216145346.000089929@linuxfoundation.org>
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
@@ -7,6 +7,7 @@
 #include <linux/io.h>
 #include <linux/mod_devicetable.h>
 #include <linux/of.h>
+#include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
@@ -154,13 +155,31 @@ static int __init exynos5_clk_register_s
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
@@ -178,7 +197,7 @@ static const struct of_device_id exynos5
 	{ },
 };
 
-static struct platform_driver exynos5_clk_driver __refdata = {
+static struct platform_driver exynos5_clk_driver = {
 	.driver	= {
 		.name = "exynos5-clock",
 		.of_match_table = exynos5_clk_of_match,


