Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915297;
	b=2w08FWGM6lf26ON/wpx1a0LB7rA36cUKJmqbNOWmHgWqClaeBQddTgxCkbT3og5k5tiY
	 d5PAKpUrvRW9puhQ5vo4qQ5BVChW7gIOC+GDRqj7MBR8KyF8ne/+XLeJIye8KrENL7Obl
	 WoAbA6UuJ07zEozpsbODWGz6QeRIuzFAVrwDUSDeIJRC5rHzexfTayOi2zw/wQwtXjjyU
	 WmR94Rg4o8LMdWQ1xLuiVvNH8Du9rVdPixp5BU/0Nu3Gnep5JIntEQy1CbwLOfZ4vDy9K
	 7bC6jb0nwNLzG7UuGOf4C8ihsPZjwC01M2KBHKzAz8rK9Z3DQXH/WbBtYslFi9lVEfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915297;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B7XFVkZiLpD0s1F6BYR6btC3Eje0a+nm8jgWQfGgKsI=;
	b=JJsz0AMZxKba9cBVq7flih7hywzbd3gDXZP28ZZqqhUJRZ4wK8nIImvAW076cIa6EfQ9
	 Whlk8arf+ii1gI+cQ62dLJyCfYPK/WSL/raGA3clqPzYQS43hU8rO5SekxLbbVMoBebEI
	 SbLniCUZy7UuClI2o6Ts0kWN+FdYdXoamHGXfUbC9gXKZ9u//jWQ7aIpzvvIy/dwDgfO2
	 jiVjwkebIkueWuhQaXzx7+32h32W7mSpJNV2APtmOTza8W/FIa8PgHUAxx8I8XfishthY
	 1vNY5ghn9Z1/yiXrVrrbr/qDFMhd/+oPrd/NIT/eObGCggn8uuEzmFpCq28mRuakeEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kGukIz9A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB1C606A31A;
	Thu, 10 Dec 2026 15:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kGukIz9A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A3851F00936;
	Thu, 10 Dec 2026 15:08:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915297;
	bh=B7XFVkZiLpD0s1F6BYR6btC3Eje0a+nm8jgWQfGgKsI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kGukIz9Aj33oDGNGGXCwSqQZ+YTrXPvU+EyZIYulbEWqma8xRcoFmIKuW2lOcxO4v
	 i7d7Z8Idmwgcl0EN6ZpyjdCyLItTSKMzESQa7dbASPpe6gr+rWST60CusbxgJF9Hz/
	 wuzinzS/v0BbJsbA23t6UcztXwzG9YBkdDSYgQfU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Xu Yang <xu.yang_2@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Peter Chen <peter.chen@kernel.org>
Subject: [PATCH 6.12 573/592] usb: cdns3: imx: fix kernel panic on remove due to kfree of static platform_data
Date: Thu, 10 Dec 2026 14:40:44 +0100
Message-ID: <20261210134046.660892063@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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


