Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911499;
	b=gBrPjHf+qWStouU4yFy94l4ZVTZRLxLw4uAB1PKzdoxPganD5sg4FUkDpDoxQ2gbQCSc
	 f6/PZc8fPpWpEoPdFshsTURxA4rpsBmNtZwY6fAqo8out7aFYXeVJTB8upCsZ4Hm2bo3M
	 L+2vqdqJmc5xOLUMttwCBA7WEh5acW3lfbqa7Sa4My4BYrgvNLxcJ5PIT+TEAemE1Gz8u
	 WwDliDxv/qJvHg626lQcSD44xLnANmBdh1b0UJsP2OehHAj9eOl1LOBigGniHDBLXRuOW
	 NQWhVecrFFa5ZsKrV+gC2NmSwkxZSq0UbcP/3OxcddOz/rSbqEwxtQv8mg0CxhDXP7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911499;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pzaY3RPQjfJvQ7gp3P422E2GHmupv8i9TmEBmPfZ4yQ=;
	b=wpmhj8W/9UuBUY7aL5FlP5P5SLPiFMh4Bglk9P886k58K7oOGmzEauZlhOryuAtpTN9x
	 q4Cz7QXQStp3MieFeEqvzdP+TThnDUZxfoiQh8fHTdTbNd2k03WFeznMPezXmhXykxs9v
	 /Ie7cl17CZa3FLghxi0JlHrGC5z6uZVxebuO+wAnaYGI5karEUO6j8k3yoe33tyyIHqSv
	 pPSl+5vxfRyAqx2z0eppKEj7SClfF1RuAF2h23WmLz6s5mdRmTGpAO3nmk1eJQrAyJcox
	 WS5ZJWf7KBBHe5n8H+5HVb4LKF3geG6epIQOz9SIt627EoN6CaSMQhxWKijiGCxMpQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="hej22Zj/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A9960A2600;
	Thu, 10 Dec 2026 14:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hej22Zj/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E6751F00A2E;
	Thu, 10 Dec 2026 14:04:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911498;
	bh=pzaY3RPQjfJvQ7gp3P422E2GHmupv8i9TmEBmPfZ4yQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hej22Zj/Wa4gfo1URuSXFEXCRVlMvaoRziU/Z8C2szATC6v2r0VdvBYUBXTC2xs4H
	 71TOey+33HInndhVydVXEeiYsZWBvgyD+MqLsxc7nJIHpX0FjYt/V842q1QTfXwll+
	 4CXjJMiMxg8jrMb7fPywj+RqQR0TykPtTsz4y8Ls=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Xu Yang <xu.yang_2@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Peter Chen <peter.chen@kernel.org>
Subject: [PATCH 7.3 486/509] usb: cdns3: imx: fix kernel panic on remove due to kfree of static platform_data
Date: Thu, 10 Dec 2026 14:40:33 +0100
Message-ID: <20261210134036.247201019@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Xu Yang <xu.yang_2@nxp.com>

commit ce05cc49d8c4d41549f53c382a1588a43cb1c0be upstream.

When cdns_imx_remove() calls of_platform_depopulate(), the child
platform device is destroyed. platform_device_release() then calls
kfree(pdev->dev.platform_data), but cdns3-imx assigns a pointer to
a static global variable as platform_data, so kfree() on it triggers
a kernel panic.

[   56.809541] Call trace:
[   56.811982]  kfree+0x44/0x398 (P)
[   56.815300]  platform_device_release+0x24/0x4c
[   56.819747]  device_release+0x3c/0xa0
[   56.823413]  kobject_put+0xa0/0x120
[   56.826906]  klist_children_put+0x18/0x28
[   56.830920]  klist_prev+0xb4/0x1c0
[   56.834325]  device_for_each_child_reverse+0x7c/0xc8
[   56.839294]  of_platform_depopulate+0x34/0x80
[   56.843664]  cdns_imx_remove+0x34/0xcc [cdns3_imx]

Fix this by iterating over child devices and clearing platform_data
to NULL before of_platform_depopulate() is called, preventing the
invalid kfree().

Fixes: ff6d6e6c6778 ("usb: cdns3: imx: add glue layer runtime pm implementation")
Cc: stable@kernel.org
Signed-off-by: Xu Yang <xu.yang_2@nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Acked-by: Peter Chen <peter.chen@kernel.org>
Link: https://patch.msgid.link/20261019084944.2051097-1-xu.yang_2@oss.nxp.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/cdns3/cdns3-imx.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/drivers/usb/cdns3/cdns3-imx.c
+++ b/drivers/usb/cdns3/cdns3-imx.c
@@ -218,12 +218,20 @@ err:
 	return ret;
 }
 
+static int cdns_imx_reset_pdata(struct device *dev, void *data)
+{
+	if (device_is_compatible(dev, "cdns,usb3"))
+		dev->platform_data = NULL;
+	return 0;
+}
+
 static void cdns_imx_remove(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct cdns_imx *data = dev_get_drvdata(dev);
 
 	pm_runtime_get_sync(dev);
+	device_for_each_child(dev, NULL, cdns_imx_reset_pdata);
 	of_platform_depopulate(dev);
 	clk_bulk_disable_unprepare(data->num_clks, data->clks);
 	pm_runtime_disable(dev);


