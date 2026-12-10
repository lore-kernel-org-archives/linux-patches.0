Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915313;
	b=hppks+S+KunqmotKxa8gRMs/cz/scppGx8DeRDH+Zo5GUeCB8Md+YvjgB32mNVZktw3W
	 6mc0w7sgyfkC4VOyj1HNdo6t+pmSjx2tQ5lIJ5XDma+WEpRjSzHaOYvOXxwdDaQU2TQee
	 KAeOdPE3SBWcLLiKGRDrKwi5S7rczpAp4K6BFx+hGmSIZL7G5C+6HY+iLQYBZ/+OVF0ni
	 9Vu8GO5U4o64rHUsS0bqt0GwnrjVMhV0h2ML4Jx8oNVhYDg+9edIdtEIa3J8upb0fKS21
	 NEFolMDiQxvlQFeHKNPWjycguNtkuRuV/6XsOxr15FMwoh5HXmk69JusscA6mBKPkbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915313;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pksMDUwZQZxFeRLcm+8UoujMP2rYCUl9MpuuXSS/CzA=;
	b=GiNh15Q74c6uBpeAAca6glBCQafmXZoLmS8nzOm3TU3FdkcKTREOSP6qCr384NV4x0X4
	 zmlfx0BLhab0voozJIMCuG7WVO4h6XjxBnX3QQaRPBl9uHvNs880xftMIugkGV6DVeHER
	 R4w0H5/BBMzsOObxIR7ey7t+1IhDWVTPanAny7JACUbXKWMxbok2e0vN30Tj8nRKti6uC
	 6KpEAYMC9TV0RcXKWywEM8SaYP9ltRQOHZw2of4Muj+Fr+6xcOQ5gu9rnd+D/M2JWEEAg
	 8DRnUN7g+xqxnN0vnKM1d0LO8UwmhlFv4QaRHFpCsnL4vvG9h1oTPpWQV9pyczE2Agw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qYpshFm2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD259606A31A;
	Thu, 10 Dec 2026 15:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qYpshFm2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C7BD1F0092B;
	Thu, 10 Dec 2026 15:08:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915313;
	bh=pksMDUwZQZxFeRLcm+8UoujMP2rYCUl9MpuuXSS/CzA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qYpshFm2lx1hC4iACFggTLvmHwAnxRUofqgIZXJXIiqexiXj+dgWMO6XIiAS2UqJD
	 rll1lp44Ol6GVAWyFs1XZ9tu+GDAwfLLSSeSjL63SwIU2a7vJqO/oMlgTUxV/iQcPm
	 RGebHTujkEW8dIeTwlmT/0HHvYzYObxsExOwjL48=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 6.12 579/592] usb: dwc2: wa for isoc packet tx fifo flush at periodic frame boundary
Date: Thu, 10 Dec 2026 14:40:50 +0100
Message-ID: <20261210134046.805968181@linuxfoundation.org>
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
@@ -1105,6 +1105,7 @@ struct dwc2_hsotg {
 
 	/* DWC OTG HW Release versions */
 #define DWC2_CORE_REV_4_30a	0x4f54430a
+#define DWC2_CORE_REV_2_70a	0x4f54270a
 #define DWC2_CORE_REV_2_71a	0x4f54271a
 #define DWC2_CORE_REV_2_72a     0x4f54272a
 #define DWC2_CORE_REV_2_80a	0x4f54280a
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -3447,6 +3447,21 @@ void dwc2_hsotg_core_init_disconnected(s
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
 
 	dwc2_hsotg_init_fifo(hsotg);


