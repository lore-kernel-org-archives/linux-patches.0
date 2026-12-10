Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916756;
	b=N+V4p0ftsHwL1V5kJtyHJfTNt2tDCXmQoMjsIu21/O4lb/MlZCMw6uIQLHqGkDfs3QV3
	 FWLeaqodAFU1CIR2TXzomfJgqY2rTNsJkGCMfvObrrabJXFC5/1UHPp4WRsVAdtECf+t2
	 PDcM6lXiYCBH+hNz5DMCtqYzzB1spoESH8JuiL9NpeSTY7AmMRG/biLnUBpQQB46PgLIC
	 bouc+LjPdOdG80NyzvQxChjYM3Ig6oj0w2/6fSnlmweTIRGLjM52RpPIq1d1bSUcBm0bM
	 bO6H8Q8qLqujksW1u8SZXn5pj+PD6AtQ/IbitLiUvHw/DPXhEfpEChYFEpyoDNELrOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916756;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iGlkzrPDjvPqY7Ne26fUE0NfQ7J8EPzIULfOd9wAqxU=;
	b=JQHGDFaOzdR9ke/8AsCOxSc9PWZn3Q/1TqCJtSOHgxCdtAve+9s0DElDhNYsR5Obwxvd
	 L51AHQj4cRT68HCSUdp/bbJpHkNF3n96z4EtFgGlhcS+Pdr1L9oa7rCbnLJU3XIMAXIXF
	 5h38yAalxcvLXaOJRTLlLUntYBivWAsNdmVa5Ag1P7Y6Bvlwfwz0P6pLq0AZ6TS+0Y7G6
	 t5EUsA2PfdhtGo1R8DnWB8MNpM0/oiw09pA8mLC0CldrQA8NrPdpZ31jI9MNtGYzISv15
	 0eYTqsZkyrBVj4AqUXmxDcDKki/BocHOPLTQJ8fAXU+t6IwZISMS4meZzBZKCf9T2UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R5PjRsEJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99738606A31D;
	Thu, 10 Dec 2026 15:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R5PjRsEJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5DBD1F0092B;
	Thu, 10 Dec 2026 15:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916756;
	bh=iGlkzrPDjvPqY7Ne26fUE0NfQ7J8EPzIULfOd9wAqxU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R5PjRsEJxZENfVghyGxQFWZD2450lgYYcsLREEXh7TFzZfvnNwwP00ZGJ2cMgXF4N
	 QaBvpDoYIHZXSOB/nLlBUmwXHVrHrjz9112vRcmzNh05eJH11sXOKe9kbWtg8ixQ1f
	 O7PgrhgezkIMMnWtzoPm5asMgrPWLAWXo7ob2l9g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Xu Yang <xu.yang_2@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Peter Chen <peter.chen@kernel.org>
Subject: [PATCH 6.6 489/502] usb: cdns3: imx: fix kernel panic on remove due to kfree of static platform_data
Date: Thu, 10 Dec 2026 14:40:37 +0100
Message-ID: <20261210134036.085608527@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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


