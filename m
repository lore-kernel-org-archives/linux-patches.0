Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913652;
	b=TLPWKEkfFTmWwEzZ+xemVFvNbWcMVzkac5PpmN2bCn1GNGS9X4B3TS1/vkoMw+VqE3ws
	 +n7MFOra3Mtb6lCkQxfjKgAriIi/nPRETpjnhfB0oS2g65h9hAv0E9/ncEcJ5p592TVxW
	 Yrzp7HCbq9znbK7Bl2aRkL8m9rko1KCaYr3af2TkqANqrUW1DyfBXfkaIz6XqjCXLPlil
	 UrUAhnzkm8BuCGB1VMa/CKSNWEgL7UTnl/hqO4g3pWfJ3wC8RyjkMSWLwaEMkH94+tkSm
	 yIPmR33K2Ap+A48HpXC907C8+nAjheb5O77/fXkLJHRXtaDy+2/Szrz6dL9oRcbOLOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913652;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Tpfwz83IZ8a3wCxWYK9HRnxYlyN+RWxgmY7LJRUL+ZQ=;
	b=4aIkAxQdZB+7grM5brm1JGsRZNpv+yeIz3i2/tF6NXqsQjNwGyvYmJa72ugERfgOPC7i
	 u6l6wqhs3nd6TQk22fQkyLSY1ZslQMChrC5DMmrLO3R2NPB2zv//X2SVQdvss5lBHGKBe
	 cvSsqdneTn2gld+PnlN08wJwMfDxRudq2W9onZjqqMSqedutK/DVBHxmQpQdDL90SNmLq
	 2v8tMxEtKYchrJ0tpkLzEgL/SJ0HFzzLUMv8oDBD6tVkJZwDV32jt0lUJcMLfzX+DOUZt
	 Pc+AdP37nzQPQ+QE4O+yMQ8eqC9zAyA0GVIgjZ12+P39KzCmW/3lNFf021sKZWHb2Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jCVRS+R3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612B2606A31A;
	Thu, 10 Dec 2026 14:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jCVRS+R3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A58731F00A06;
	Thu, 10 Dec 2026 14:40:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913652;
	bh=Tpfwz83IZ8a3wCxWYK9HRnxYlyN+RWxgmY7LJRUL+ZQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jCVRS+R3cQ4YOw9aNC7BQipiz6s8jIWKF00GUTmA+yUxRFYlz2PGqtttjc43p+Ugf
	 ezSUWm1S++bCWlp+NR1mj6IpZzQW/VBO4XWGjqV5QAi74E5SqfLt51OXcdyXPlG+/L
	 ii7wcDFRrV/X/DJzIY8bXtHFSSHYLk8ZL9lgBDEY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 6.18 574/588] usb: dwc2: wa for isoc packet tx fifo flush at periodic frame boundary
Date: Thu, 10 Dec 2026 14:40:46 +0100
Message-ID: <20261210134046.426284040@linuxfoundation.org>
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
@@ -1107,6 +1107,7 @@ struct dwc2_hsotg {
 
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


