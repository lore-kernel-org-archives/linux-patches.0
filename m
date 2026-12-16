Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444257;
	b=OBSty6qph40l6lJuOGCzSU4UIM5+IDMXazUyDSvY/S8ImpAzCeq4/aNa91+si0wrnohw
	 N8BmapV1x6s3hiozpXvon+L3RDYYdFiUXoYnggj/rq9EVNrR4kAfX1F+X4wZFWjGPkNLm
	 4VNvywotFs752TzCWJeANS26REQPguipr/UdsZzu0T0jLUDiIny9ynyUcq8/UAXTsXRoL
	 Os7NeX6oMLfFNoI41zeORKy85LdItzeCABpep/6PL31K+aKeCwGMqwzYZMEKwRqA0GEqs
	 mobkAPgofD3PW0NWnGL+4VpPZt5qH5NQzHTYbHtHA3FXCC9jQivZytgV1vMhGk2eP1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444257;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l+8++6fNEQ04V9/PnVk6si8JWy6OtU3+NObi0Wy9LNk=;
	b=zsT1zADiRR5rw09TXPRdi8bIaWQPt2aZtsKwqn5LxSBaqdc59rjPxfY2/gjA95Slu0j4
	 RJxQyNH1J8bnP4uqen5edBGm1zcQvHpv4r4oUSq4cGGaGj7SEuSrqDj97gE0ABJSEdZWZ
	 oFSyukkpK6vg4BRdr/ovmT/1XiFsaZoHoc15Mk977BRcPpFTT+zBLaxe1WCJdWd8MIy5R
	 j4ZnCsb46WBSVRmoySlT9oEhLeWTyskv7iRpk1rLRfNY21t3cydaihUwZHSruh1mLDw2S
	 pr2Chpf9lqoE6DI3K94nmMjB/3wyNLy9Xl03JNx/FSupaVzI1hd3mkKwUy6QvrO/5RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l4ex54r5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08040606A69B;
	Wed, 16 Dec 2026 18:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l4ex54r5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EFA21F00936;
	Wed, 16 Dec 2026 18:04:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444256;
	bh=l+8++6fNEQ04V9/PnVk6si8JWy6OtU3+NObi0Wy9LNk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l4ex54r5LHYyLn03XjE7fotAAX+9fPoBBm3i+1QiLwkBYrGBRoazoupILs8JTQSYe
	 LWToRH+HqaB2EKzQyMVh9phBEw/LDbzsAAp7MNmV5ympREM4cwTh1UZfYzfKEZNvLn
	 XAc6AY6FjnKCREwEJAPmtmwzQ2/GS75yrIKEwNDE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Xu Yang <xu.yang_2@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Peter Chen <peter.chen@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 049/540] usb: cdns3: imx: fix kernel panic on remove due to kfree of static platform_data
Date: Wed, 16 Dec 2026 15:45:06 +0100
Message-ID: <20261216145247.526424615@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Xu Yang <xu.yang_2@nxp.com>

[ Upstream commit ce05cc49d8c4d41549f53c382a1588a43cb1c0be ]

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
[ sashal: Replaced device_is_compatible() with a direct comparison to &cdns_imx_pdata in the int-returning cdns_imx_remove() callback. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/cdns3/cdns3-imx.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/usb/cdns3/cdns3-imx.c b/drivers/usb/cdns3/cdns3-imx.c
index 59860d1753fd5..ccc549466420e 100644
--- a/drivers/usb/cdns3/cdns3-imx.c
+++ b/drivers/usb/cdns3/cdns3-imx.c
@@ -222,8 +222,18 @@ static int cdns_imx_remove(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct cdns_imx *data = dev_get_drvdata(dev);
+	struct device_node *node;
 
 	pm_runtime_get_sync(dev);
+	for_each_child_of_node(dev->of_node, node) {
+		struct platform_device *child = of_find_device_by_node(node);
+
+		if (!child)
+			continue;
+		if (child->dev.platform_data == &cdns_imx_pdata)
+			child->dev.platform_data = NULL;
+		put_device(&child->dev);
+	}
 	of_platform_depopulate(dev);
 	clk_bulk_disable_unprepare(data->num_clks, data->clks);
 	pm_runtime_disable(dev);
-- 
2.53.0



