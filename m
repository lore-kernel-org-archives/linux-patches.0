Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913649;
	b=mREHkYMPV4o344VuI+zdy5gXfNmXdTYR/dpnfNrWICrFgts3NAT8uA2a0hZ+whLdh1De
	 AzMkYxAr2K3DXUr4lWshxU3bOKYrvD/d20ZdHHV+ZOt6vKZ7/yGWpy4BUahWPDxgN2o12
	 H7fNPl84QMI0ioZ+SkBEPdRiTOnDHbRoz49bSsIS6I2/dQZvjff8jv9tqQIRoAJVTts7q
	 NjUEVnXdEdOeLSYAdRy5ri+HOJkxPT45wXTnYUrL4YMF56RTzs1pez1+bcvO06hlanL3D
	 8NmDLdxlHVMPJzKc77rUPDFesq8L3mPCVBxS+0EFS85yCjvDNB+rOqAaoJ1mKRIErkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913649;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ly1Kf1n7KbQgi5oaFe6bkJciYlBp4yAKED9Wn6WElqs=;
	b=DRrjfdjvnhsmjcg+XAT66WkuXtGibhyRtg4KvtvIuiljiM0K0rXXhpnSRzU2w/fATvme
	 /swAihl3x1LguuU1QW63KbJrMmkE3/p8Et6Zlk1NJniTB/Tp3Xq+zzwZusk7le6s3isiY
	 SuA51itohGJsCKhwIBJNyyYprne/IdeHhGAIAhsp7tLqv6dKxHDwMMMoMupdpRL/oa5PE
	 3M74hnD1SUEqhdnR1tBr7Wt52jWmYHz+H5/dSLho1F25iyDdqRMIKDmKRjhVUUiA+1TuB
	 mVcOJtOADEitxmNoTbBlO0iyYuciDh0XuGJ6CDuKsJjasjO9Xg7UVrPN3sQRZjIVtGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="WXOPx/tu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82614606A32D;
	Thu, 10 Dec 2026 14:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WXOPx/tu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7A761F00A06;
	Thu, 10 Dec 2026 14:40:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913649;
	bh=Ly1Kf1n7KbQgi5oaFe6bkJciYlBp4yAKED9Wn6WElqs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WXOPx/tux4KGF5g6fhXh6Kx0/xE8c/AFcieDcv5+kzSookoD2kGgp3LQRq/YcjBeX
	 G3o8kdhTCASrjE38TX5iH+wsZEyMHDcvRqas4y9vXur1zFJdWEJ19b8NpRrARj5A48
	 +DMAiyO4Z+XVWPBBzn96ipqWe6kofoyLr+8NH/Dw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Subject: [PATCH 6.18 573/588] usb: dwc2: fix fifo reinit in dwc2_hsotg_core_init_disconnected
Date: Thu, 10 Dec 2026 14:40:45 +0100
Message-ID: <20261210134046.400998523@linuxfoundation.org>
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

From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

commit 3424a1e60694124595926538bf04a4e127671538 upstream.

Currently, the fifo gets re-init, with a running DMA, e.g. when
using_desc_dma():
- dwc2_hsotg_init_fifo -> Flushes the FIFO, DMA may run in parallel
- DCFG_DESCDMA_EN gets cleared (e.g. disables dma desc)
- then DCFG_DESCDMA_EN gets set back again.

So move the dwc2_hsotg_init_fifo() call after DCFG_DESCDMA_EN gets
cleared e.g. DCFG write. Then the FIFO can be flushed safely, before
DCFG_DESCDMA_EN is set back on.

A BNA interrupt may happen on EP0, before this change. When it happens
we can't recover to a working device.

Fixes: a5c18f113150 ("usb: dwc2: gadget: Enable descriptor DMA mode")
Cc: stable@kernel.org
Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Link: https://patch.msgid.link/20261104-dwc2-fifo-fixes-v2-v2-1-2bb13820f662@foss.st.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/dwc2/gadget.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -3422,8 +3422,6 @@ void dwc2_hsotg_core_init_disconnected(s
 
 	dwc2_phy_init(hsotg, true);
 
-	dwc2_hsotg_init_fifo(hsotg);
-
 	if (!is_usb_reset) {
 		dwc2_set_bit(hsotg, DCTL, DCTL_SFTDISCON);
 		if (hsotg->params.eusb2_disc)
@@ -3451,6 +3449,8 @@ void dwc2_hsotg_core_init_disconnected(s
 
 	dwc2_writel(hsotg, dcfg,  DCFG);
 
+	dwc2_hsotg_init_fifo(hsotg);
+
 	/* Clear any pending OTG interrupts */
 	dwc2_writel(hsotg, 0xffffffff, GOTGINT);
 


