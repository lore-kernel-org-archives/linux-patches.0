Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916768;
	b=wnmAynUUaPVdAVLTo+cFcy21B8kCTM/RozY9OrNrWcU4cuUmO+zXAO8LL+iSTGB0wnnU
	 BbPE6A9G7qvmHGQ5qO/3+HB+vktNJZtKrMD2xJ3Nmrfs2WlFqayUEJ6PokBlo4tizomGR
	 3QMbk/4rV1UUCxWJUZMnKKuXqIFwt9ppfAdYliOKBWbDMKFzLVkO0c2ESpUqw7wf6W4Rf
	 e4gfgszrzE90Eae8Bhu6GOS04lL0AI4lDMDg12WryXdRQZFX48vd3WOEYaoCJ428YRURm
	 onrqMa5+sGtd8AqfaPSes8kjwszIXCU+Q3sDdwWpSVkd0x/BiV2dFf5cjiDZFdhLdvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916768;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZIHUJgJwO7yKAbZ7rpxIO6Y2g5qPzM2aKD471rqIbVU=;
	b=vI3nyFuVZSAWO0p7jfCCZ5hyTB/BiucAZPF5RK2X2iVUdp/a8R2cvaNy3Hm/SPojwqw2
	 K1x79BTRMFpgoMErF6l3/fqhCwGz69rYoEAtoT5wqKGlOsZ7oGLkQGP0RDDbUWbjS/pH3
	 M71MdcGi3hyeC6RBaCnBWpD0baspALjtjEGUdwzIEwEQrElocHmUpvWNbaG+t81IaLdyL
	 /5KWNWK4zWjstkkB5oQFFCVQzfk9c0TS5u3uSfyDZicgUT+oPnG1Uhx4VSq5mxoMaRJjD
	 HuReLWnOACQcNybpewyoG3tL1PPZdIviITxV4R3EADFf4du6uJd0s8DA2V6oSGbHBig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cW7S7k9X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F3E606A31A;
	Thu, 10 Dec 2026 15:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cW7S7k9X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 698071F00936;
	Thu, 10 Dec 2026 15:32:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916767;
	bh=ZIHUJgJwO7yKAbZ7rpxIO6Y2g5qPzM2aKD471rqIbVU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cW7S7k9XhNQXUYdrADRjio8tlSyUT174d6rS76rkzd42Py0bgSR/3yLcVo9zpyXjG
	 8q8TFERH0FDnPteEpVhb4leDzu0OuYUq2nzpx9CsqzbOfgzUwRO5H8znZYtHO89Hq0
	 ED2SteSZE5kcVWfCda6xbgwbWpnANeiziBucTl+4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 6.6 493/502] usb: dwc2: wa for isoc packet tx fifo flush at periodic frame boundary
Date: Thu, 10 Dec 2026 14:40:41 +0100
Message-ID: <20261210134036.186270363@linuxfoundation.org>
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

From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

commit 8f89357faa07f99e1b5a9e5a0a92357e29c3e6f1 upstream.

If an isochronous packet is still being transmitted, when the end of
periodic frame interval elapses, using dma desc on dwc2 controller,
the device wrongly flushes the pending packets from the tx fifo.
This can lead to a huge packet is sent on the bus, leading to the host
finally reset the bus, and re-enumerate it.

Workaround it by tuning the periodic frame interval limit from 80% to 95%,
on the affected cores (2.70a to 4.00a). It makes the issue very unlikely
to occur.

Fixes: 540ccba08599 ("usb: dwc2: gadget: Start and complete DDMA isoc transfers")
Cc: stable@kernel.org
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Link: https://patch.msgid.link/20261104-dwc2-fifo-fixes-v2-v2-2-2bb13820f662@foss.st.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/dwc2/core.h   |    1 +
 drivers/usb/dwc2/gadget.c |   15 +++++++++++++++
 2 files changed, 16 insertions(+)

--- a/drivers/usb/dwc2/core.h
+++ b/drivers/usb/dwc2/core.h
@@ -1099,6 +1099,7 @@ struct dwc2_hsotg {
 
 	/* DWC OTG HW Release versions */
 #define DWC2_CORE_REV_4_30a	0x4f54430a
+#define DWC2_CORE_REV_2_70a	0x4f54270a
 #define DWC2_CORE_REV_2_71a	0x4f54271a
 #define DWC2_CORE_REV_2_72a     0x4f54272a
 #define DWC2_CORE_REV_2_80a	0x4f54280a
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -3446,6 +3446,21 @@ void dwc2_hsotg_core_init_disconnected(s
 	if (hsotg->params.ipg_isoc_en)
 		dcfg |= DCFG_IPG_ISOC_SUPPORDED;
 
+	/*
+	 * WA for Device Flushes Ongoing ISOC IN Packet at End-of-Periodic-Frame Boundary.
+	 * Once passed the end of periodic frame, and the controller is transmitting an
+	 * ISOC IN packet, the device flushes the transmit FIFO. Tune periodic frame
+	 * interval to 95% instead of 80% to avoid it.
+	 */
+	if (using_desc_dma(hsotg) &&
+	    ((hsotg->hw_params.snpsid >= DWC2_CORE_REV_2_70a &&
+	      hsotg->hw_params.snpsid <= DWC2_CORE_REV_4_00a) ||
+	     hsotg->hw_params.snpsid == DWC2_FS_IOT_REV_1_00a ||
+	     hsotg->hw_params.snpsid == DWC2_HS_IOT_REV_1_00a)) {
+		dcfg &= ~DCFG_PERFRINT_MASK;
+		dcfg |= DCFG_PERFRINT(DCFG_PERFRINT_LIMIT);
+	}
+
 	dwc2_writel(hsotg, dcfg,  DCFG);
 
 	/* Clear any pending OTG interrupts */


