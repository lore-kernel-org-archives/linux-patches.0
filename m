Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918020;
	b=MHjvEGdZP6IiDlVF5vL9sJE0x+7QYgAc4lK/fVqZugXBlWKhv3uB1SoGQvOa8prJMGVM
	 GwWD/e8ZDhtLxVOduYevXReeDWjN3eZJ7G93y53W1zpkewocoU2Mv8R3oiMA3ZrVATJHB
	 wwSVLxbqZhiwQPvs8LfrlsAYD81X70ty7pRrw8s+P8P572IBBdQPBy89Cc34gYpPQMZnz
	 d0zhU1xqZ2qS4XchOguaS5y4e8lhBoZ2+5iUCyo4gLMna2gYsFvaJGMAXD0hv8hMtJBBT
	 b8QL4oVwN2+mmJNV5bBCMtkreRtm9PemL+kr1eYwbkJaTA5gz7C1BcOO0XaT+xUcyjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918020;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y8KVBypBqqddmmgbyzUz3iJnGHwiqYYOtJGIBa/+TPM=;
	b=Tx05+WybYjxIb1wrLpkozyBDebVSVBXXTyHypQd/OtaRNceKAkPzIWLqwImRPdjp60Va
	 NfXgclZjy4IQGLr+3ocoJpQNg8euLxRzPxIpBOb7tt/K/XE8W2XeyBdqm0F+jG+Hj7E5N
	 8kRoKZQ7ctU/JQSwqHfzazyKYWaAcRgLzj9vxUDDrtv8Xh7AU1sj0nX/7dwZ17vVOYlA6
	 TH//E+l6haQWcPzCiijSTCitiBC2tc/HNuUsbk8lIRDXOXhoUM071khZdzrkG2fTAiH/r
	 vpH+y4ltYv3PcCgTp5bv7YiK39k+QRs8gtyCu9w7LQhUh9TAxQ2B/QclZMXT1Bniy9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gERmMeKm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC34606A31A;
	Thu, 10 Dec 2026 15:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gERmMeKm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A5E91F0092B;
	Thu, 10 Dec 2026 15:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796918019;
	bh=y8KVBypBqqddmmgbyzUz3iJnGHwiqYYOtJGIBa/+TPM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gERmMeKmiw5AVd9ZTocNCJ6zDaVn7sQvj8NYSd8foQZM/SM6F3XWMMDjP4PWCk16r
	 QOeoK5hKbxqnASzzRcA7fu5+mNN59k1gwA45bqmp4C2Ihpzahs8BVJCUQgUm0DmLy1
	 QTwJw3HAU13gX4NShKhj3d4OqPsQriv+ev4QxUAQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 6.1 434/443] usb: dwc2: wa for isoc packet tx fifo flush at periodic frame boundary
Date: Thu, 10 Dec 2026 14:40:37 +0100
Message-ID: <20261210134031.607953725@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
@@ -1097,6 +1097,7 @@ struct dwc2_hsotg {
 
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
 
 	/* Clear any pending OTG interrupts */


