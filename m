Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915311;
	b=w9+Qr3m2BAlCmSVx6wWRFTK2GeAwQkCGmuVchoCCYZxNsi5qyy2Yram64d3ixTMIiwBE
	 U2vjULUdHuwXQZhTddLv852IiFgC319Uac1okjaH+CChe7l78ooqAlK8vpzCOXYuG+KKa
	 Y0KnONT5k98zrki4R0AHAazoKvpLx77+w+P3AZelWMd27aODbDqJteLLZcwI8HfqVoWqZ
	 f7vZbn5m8XUp5fpCDVgj2Z6kmegofUAGpKIhv6yjU8VQpbZR04wlVZxSVNJbcDJkgWIWm
	 7dz9XRL8IHAvrhrZy8NMuYVcdfKt2iozOiMWbfGeHFETCFRrksLiArqys5X7v31yL3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915311;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ymOlpyJ7cm17Adm8S3eyoa7cDdzPORvkxYjm9JadBxg=;
	b=aUEx24VsojTC3b4r0JT2KCclL4a7FMLFXxttmr9HzdS9MtSmKkMxO0qlqvFdlud4wasp
	 CUqoPbL0emAFzFgGH/4KhmYZqh4NV1E6wqBj19OBONIrSciJ/ffXYArxCmQkOCdmnme9y
	 tflYLdUFVZuh1Y39ZLviEhqcT3cdezxSIrnG8EZfiM50oHx/ElS1OoRsIFGEnAWWsq1w8
	 Bl8CS7+is3oLPN/aNPU8A1jiSNq31NNBOWmg15ax5sG99K7jtiEZ6Q0+JqSYSy3ZM4SjM
	 FaRhvJYUz3wVwMSzEzmhzwUJBbMG8S5Qf++90OXHuTIbCQaeVaT05KFmdXQ0iq2pHCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H4VlE6zK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65105606A31A;
	Thu, 10 Dec 2026 15:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H4VlE6zK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 565B11F0092B;
	Thu, 10 Dec 2026 15:08:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915310;
	bh=ymOlpyJ7cm17Adm8S3eyoa7cDdzPORvkxYjm9JadBxg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H4VlE6zKF2hQBOViooBOmuTieKBAjF5gc5w9Ae6w3q3bZ3Cy/OD8RcaRuRVUaKWrP
	 TM1dAEGDKQ0BSvRsMy65h4HoBvvmFwlZiUCwx8OFDLPs7dV3D/9PS8coWlmFhj3qJw
	 evjNAEqEM9gKopRa1mAcJccGm3WVgM6FrgX8sMzg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Subject: [PATCH 6.12 578/592] usb: dwc2: fix fifo reinit in dwc2_hsotg_core_init_disconnected
Date: Thu, 10 Dec 2026 14:40:49 +0100
Message-ID: <20261210134046.781567016@linuxfoundation.org>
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
 


