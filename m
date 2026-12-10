Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913636;
	b=mz8tSaHd4qqEmEDOoLy4hLjpJgzYkqj7T0EeDxT2a7LMD/iMLRnxiltPX7VKLSpRyD7A
	 nHpuRBFX5LPhTDeDI+0nMVQ+mlgm6ySNwJwoi/TnTyYS0Pk9Jbji52TTPrNbT3BSfEvIX
	 0h5SD7iPUUA3FORp/PjaDdvyJNjKvHLQPVBef8E2MtrHE9czT+1T6S9CjanZiVu6aQgsx
	 CbSTPnkhY9ZNQFmOUYqtNMPwcCt7PtpjWJ4qBZ7TTqHCmMVJ2/tto5ihhpReFHnyNBnK/
	 Owif4xhH1BFz1HPi2k70bXn/rX7HdOjzoZgRZeo1pP5IGhXUsndHe/Cw9oirq51Zq2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913636;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AEpkCewzJvl5OGwGZBS4AQEgDV5ELmOEpGxNIvFxaIc=;
	b=XWjf6rf4YzNfStUHHkl07dyewQgMuRx6mEev4dtkHHIv3HaPJ5HGzJoP75sdUe5Ytma4
	 s23pHaPloZwvu400IeOZ690R/dst59sOHQcT8RtTdqwCuA/cgaTLUfzioXyEkv6suqj/e
	 +IVvE2C6Vdr6oJqqlQD63wzBiSWT1PgVXLiJKcgvrIaqqP7o4VF/s5xRCsGTLEEZBgHJJ
	 6IJqsHa8kRw7OMmGYw6QDjXQoOZ13oYlQFXlKq79rjHjb0wxUDKzOcx4nuH5cHFtJz51P
	 0+TQIrjYuwdAK3M8n27+bfe2h3W/Y0eLa+1Maawijzc9JEQVw9WxFOKwH6/+s6XnDvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q7MtwjPY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07640606A31A;
	Thu, 10 Dec 2026 14:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q7MtwjPY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 108031F00A04;
	Thu, 10 Dec 2026 14:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913635;
	bh=AEpkCewzJvl5OGwGZBS4AQEgDV5ELmOEpGxNIvFxaIc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=q7MtwjPY1ilQJjZ7toC3uWBN/cYYDyF44hLykYDfNSX2W+98Mh2hu9c7d3DMC64uX
	 yj/tjTQX13hBeyeZW59IScqph6iZVwAJoU7jexT8FErESy7F3Kptpez0KbKEkBZ6sF
	 4KQ6lIhzs0oVCDZ6wsrsGa8r4SNEc+7aq0UpA8Ak=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Xu Yang <xu.yang_2@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Peter Chen <peter.chen@kernel.org>
Subject: [PATCH 6.18 568/588] usb: cdns3: imx: fix kernel panic on remove due to kfree of static platform_data
Date: Thu, 10 Dec 2026 14:40:40 +0100
Message-ID: <20261210134046.284662676@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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


