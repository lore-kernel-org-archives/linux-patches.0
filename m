Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444298;
	b=ncU3tzvem9/WtatVEpJpAuHRs1DFWASsCr6G0+tNlJ4q2MIQFFP3m7OORSMRzoCb+77K
	 it+0YrVdjlmDtFP7Pt21D4GqIc/5wT+F2CBWOGTXkw2HOij1wpZStlq7JFwT3mvdc/lFz
	 yxIk0pyEqScWCCs/0cqK2cMxUZhqLDLZN/QL0JEry+E46WAlluYb9gsG6+ItOHEnYV8Vr
	 FKUziXaf5JylA5hOcW6S9YM/yQp6MKBk0EKCIlFgBvM8t7Xobspe0hcR31qDHgMLZTRjq
	 QXfsIJlOIjpQv36fHnngqQKm1YjWFHRxeA5gRx9uQyoyQhuZRQe76EB/7V6m7d3egRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444298;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SxIlsQrKdpMxUw274LkzckeGmoRBwsfqXfuLdXNsFiI=;
	b=14FPsua7PZD7JjXyNRhtpmfSTqz9EEY0BSJ5Y7kn7nfnqE26kUr3n53QDJN5Q79quymr
	 9MX6DkPqsQQtacs9m02U7ylBIi+Fl2sP4FCs2ZYq9voxFOXtULdotnZeQVTfGkNUpp8h8
	 Z/XfgiyDOW+Ie0d9MOizz5aUg5VRcSiWVWP9HBmHcSsKGTCJMGRC2h8G0ETP52Ueukc8t
	 a/XRjKWam2Y7GGLHiRd1jLs579J1OHG34r4h1uEI/UHHZlf4iGSo+uZ+ohPzDKFOh0dx5
	 kPFlvG6UqzEdfcEjSHyR1D78HQAJDq75HEWSvmrcWMW0pCOxdp+Yve1EnEMWOUZ9tEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YIik9rf4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3397606A686;
	Wed, 16 Dec 2026 18:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YIik9rf4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12F111F00936;
	Wed, 16 Dec 2026 18:04:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444298;
	bh=SxIlsQrKdpMxUw274LkzckeGmoRBwsfqXfuLdXNsFiI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YIik9rf4L2aXnfRTFznLTcJlAv48zFYgh8Ry9J9dlebWsMRYcKPt53Ut13a7WkgWT
	 fhJWrqIWbe64u0ju/VD3nrtrVEI7dqidC3qCUn9F4Nrt5c/pJhhGBCzYuAIzxBoVdQ
	 zuc7JYPVVXgwB1iJG08LglCS94gPzxQ9t76eGIws=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 063/540] usb: dwc2: fix fifo reinit in dwc2_hsotg_core_init_disconnected
Date: Wed, 16 Dec 2026 15:45:20 +0100
Message-ID: <20261216145247.878560961@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

[ Upstream commit 3424a1e60694124595926538bf04a4e127671538 ]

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
[ sashal: Adjusted the context to match the single-statement if (!is_usb_reset) branch without the eusb2_disc check. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/dwc2/gadget.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index f0565e6908f5d..2ecf120f7e9b5 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -3423,8 +3423,6 @@ void dwc2_hsotg_core_init_disconnected(struct dwc2_hsotg *hsotg,
 
 	dwc2_phy_init(hsotg, true);
 
-	dwc2_hsotg_init_fifo(hsotg);
-
 	if (!is_usb_reset)
 		dwc2_set_bit(hsotg, DCTL, DCTL_SFTDISCON);
 
@@ -3464,6 +3462,8 @@ void dwc2_hsotg_core_init_disconnected(struct dwc2_hsotg *hsotg,
 
 	dwc2_writel(hsotg, dcfg,  DCFG);
 
+	dwc2_hsotg_init_fifo(hsotg);
+
 	/* Clear any pending OTG interrupts */
 	dwc2_writel(hsotg, 0xffffffff, GOTGINT);
 
-- 
2.53.0



