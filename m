Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911557;
	b=sF6+BqdKP4wSKOtjDNO9/pYX3Ll/6HKOdJ11SUkpYNUiVZqP1qizHSkjE+2fOlKY/68A
	 oauvGomhHU/Sxu66JHKXvy0BupAJOvRDAOaXWjgROSJXq/v+E9FqvNgG5SbkZt5fR5OfU
	 OZPmwbKEU5rOaQz1diXydSTqJeRoePpYhmqUBNnIrhi8+xShUPOjvs+nFn4tKVH5WOE+B
	 wyhwyAdcVUE5D/wvhWq2K3/Uicta70iG6gPiZ0MJi3RJ+fBEA0c1jO/W3gW0YJeAEaCeE
	 EbOCJ8O+DJG7HHZN8wXF3KUkZZ9vONYcGUjGb0nNgERVYNBbBi2UgwwUwrr90IAS8Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911557;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/S9V5pKlCyoWt5f5ip5ngV7lcB4pg4kaSg6HUpAk32A=;
	b=XzkNPFKMhmf6ZFqwaYg4Uek2HUlT1SbJK1bgjd3jJD2K9G9vxT/kz3dWEV4fPrbzt30A
	 gfzeMUUcklakTAM6T960Js58D3qJABVjKtNCsXFSQ3fhN3PWqUq0AcW57Vw4BusTOIf/W
	 awL8cSKffd3onBbPXhluRSHeAS+uD9qA2elrG+AvAnkbFF5DlSz1az3jCmMc91nqZz7xk
	 V98CN62yeG9iZ0iQvCTywATeNeIDkVvkBcPEJIS2McKQNyzsz1YWkQsbOidcgUrVcjqCr
	 2hNiF5L5nW128fhQo/YMmpXfjHN/l6lWymtTgZRM06fiosRKkc1owKpxcZC9u/6bf1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0j+FzUZz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93055606A329;
	Thu, 10 Dec 2026 14:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0j+FzUZz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E17171F00A1D;
	Thu, 10 Dec 2026 14:05:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911557;
	bh=/S9V5pKlCyoWt5f5ip5ngV7lcB4pg4kaSg6HUpAk32A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0j+FzUZzrMASxDCRFbLFv70zLhOgdb7H3kK3gTQeLOq1zpi2oas4PD8HX121hB+ai
	 nX2jPSYrd3WskJ4UtfsWQYmelsCW9XoKMssCcI48UJme5lMMv/udxM05m5P0V4b94V
	 yfLgcnM6KvjyTV2ASJj6OSs2d8MN6VpuYQiiao6w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Subject: [PATCH 7.3 491/509] usb: dwc2: fix fifo reinit in dwc2_hsotg_core_init_disconnected
Date: Thu, 10 Dec 2026 14:40:38 +0100
Message-ID: <20261210134036.378737277@linuxfoundation.org>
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
 


