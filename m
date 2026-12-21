Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868881;
	b=vYQBTVe5e3rCVm4pjx4PYfALvhvhCCldjnPY68A5vS+jUmKBnddJ06ZMXz+irNNqJMPb
	 CbOKRFA/LIQqH7++R+GOyIrFKJ7wqM/qo5KMwqE0S7JYJ1VdNf+RKdeeiMlUJvS3kGhme
	 H+KBENgFpjJktIzg6mV0qQX9Y8R9fRneQyzrXoQ7qQAMx/p/YsF53GH6taXhJ7QqOrxVJ
	 xeRgGfL5FtFQoUd5iJOpTSStk+Ghjjt2hEPa3WzR0wpU5wJH8mADT901TViro4IsIMUbj
	 CuKe6iVLqcUWE4A7/GagNi/PZM4OiiVsD5uJ59Kfi8ZV/XSfNJdcZjuK+MrYixU7FYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868881;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ysj9u6tJJ1f69wHytWv2p5zVIyJKTRFUvKvyqsNf9f4=;
	b=XF8wUMmSRYGq6yHAgrKINq1rT1m6Lk1gNz1GWo5hajOSnB0Gr3B6mUQDBvkQ/kpKwegB
	 XlyoZQ54EOBycLlPLs0qC/AbUktmNT2wQ7ECN3IeQ54MUrl66MdVctwdzxwlXsVzD3Hpo
	 sHSOv9uxndJeqppIArkmhaAKi7utCYt4gq5zyZa7fu6N2Yh4MyFU03Zywp835aChCV0Wu
	 cxpSYH+7ET//Hi8pjAyN9RM3svRzlD4dycOOFRMGJjIneaD9+W3x5RJn4gILmcduV0Fax
	 FPVXJ9WMN0FHjRzIijFbXf9xc7UeN92VB+cQM+6F0G5pOthdttxvcbFcfaWQq6jugCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XWx+FvV3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670F3606A31A;
	Mon, 21 Dec 2026 16:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XWx+FvV3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C949E1F000D9;
	Mon, 21 Dec 2026 16:01:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868881;
	bh=ysj9u6tJJ1f69wHytWv2p5zVIyJKTRFUvKvyqsNf9f4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XWx+FvV3w8Tt9RwZ9qV/jxhJFTv0kvOOqnqLwI4D//PxiOV3xSwaREGOkIb2pYL0U
	 iN4WUvgKvEBRK6N0SARAVXxUCbIodsFCsGvozsSZ4hVp7KU0xXSIhv7EKU/F3vaAGa
	 yNZZzU+YnjMKqRYO7UcNoZytsuvOjsesCSW5EgXE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Guo <alice.guo@nxp.com>,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 129/359] watchdog: imx2_wdt: Allow deferred probe
Date: Mon, 21 Dec 2026 16:50:29 +0100
Message-ID: <20261221155109.073466030@linuxfoundation.org>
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

From: Alice Guo <alice.guo@nxp.com>

commit 7707bec0811b883e0147b2aba628c69b492e3a59 upstream.

The driver is registered with module_platform_driver_probe(), which
tries to probe the device only once at registration time and discards
the probe function afterwards. If a resource such as the watchdog
clock is not yet available, devm_clk_get() returns -EPROBE_DEFER and
the device is never probed again.

This is seen on i.MX8MQ when the CCM clock driver is probed after the
watchdog driver, leaving the system without a watchdog.

Switch to module_platform_driver() and drop the __init annotation from
the probe function so that deferred probing works.

module_platform_driver_probe() also set suppress_bind_attrs, which
prevented unbinding the device through sysfs. The hardware watchdog
cannot be stopped once started, and unbinding it while running would
leave it unserviced and leak the watchdog core references. Keep
suppress_bind_attrs set to preserve the current behaviour.

Fixes: bb2fd8a844d3 ("watchdog: Driver for the watchdog timer on Freescale IMX2 (and later) processors.")
Cc: stable@vger.kernel.org
Signed-off-by: Alice Guo <alice.guo@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20261215125024.2253228-4-stefan.ghetu@nxp.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/imx2_wdt.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/drivers/watchdog/imx2_wdt.c
+++ b/drivers/watchdog/imx2_wdt.c
@@ -264,7 +264,7 @@ static void imx2_wdt_action(void *data)
 	clk_disable_unprepare(data);
 }
 
-static int __init imx2_wdt_probe(struct platform_device *pdev)
+static int imx2_wdt_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct imx2_wdt_device *wdev;
@@ -476,15 +476,17 @@ static const struct of_device_id imx2_wd
 MODULE_DEVICE_TABLE(of, imx2_wdt_dt_ids);
 
 static struct platform_driver imx2_wdt_driver = {
+	.probe		= imx2_wdt_probe,
 	.shutdown	= imx2_wdt_shutdown,
 	.driver		= {
 		.name	= DRIVER_NAME,
 		.pm     = pm_sleep_ptr(&imx2_wdt_pm_ops),
 		.of_match_table = imx2_wdt_dt_ids,
+		.suppress_bind_attrs = true,
 	},
 };
 
-module_platform_driver_probe(imx2_wdt_driver, imx2_wdt_probe);
+module_platform_driver(imx2_wdt_driver);
 
 MODULE_AUTHOR("Wolfram Sang");
 MODULE_DESCRIPTION("Watchdog driver for IMX2 and later");


