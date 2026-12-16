Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442480;
	b=0iA3xVzaYvCkQ1N6V92n8ZShixolEOtJDxCVwXUrm2uRGoY82IP4LVXVSTeHpEzp2zfm
	 r0Jl47GS38Wolj/8MkuIv/NvR+LKsrKWLCYxNzMDPrtHpNPNU/KSwkaXhdb0ZAXTk2mCx
	 Vja7P2zpE0TDDL8oPVcXbSTrSUKcqf1EJFvutblpcMWGP2vnG9ujTswyA+skJCCNzXJf+
	 EAcxCV31bTbhEGWxFeS1mNnrrEuo4PTPimCbJ1TepSZKIYVETisSBv4P20xkdFyo3st1y
	 8uIN8X3ZJpoCkGSzXyrh1Pg2fV0aaNJ5h2Qka3OAnaFTGauifec++nCkEKHKrGLBvaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442480;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Js8w5f5gv9QYGP1Tnlqd1lrHQOvaxCaPKtaQYHtgcoc=;
	b=imxMCQHRtZrGwOzeyAtEAPzZzpQCPGzbhAOyhGlXfIIB9v0ISfBlh4r9YhdPTPer1SpW
	 EyEAYpatuKTGmT41mkC6K4O5CzAXKvHeL7386JABlyYo7/KwCElA8P8KrZfzMOC+eClqi
	 pR8d26uGIa6VYD+7Q8PAMPGCf+H7Bg1C1IytkKT+ZQeMz6Mt14F92j6fI0YUAQNNcYwWF
	 2rrTu94RFBgTE+6lur91TLeLqviHPrmamakKk5I7JAmiGyFqhtlpc17fynvrvmaruirgI
	 UTSc6S4wqiOhUw/5y4bQUKxbjQZ0XOJ7GpD4KwRwEMHjc9wx9c/mKgQ9QnUrlBGcvBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JqMcwoFd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E7BF606A320;
	Wed, 16 Dec 2026 17:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JqMcwoFd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 933D51F00936;
	Wed, 16 Dec 2026 17:34:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442480;
	bh=Js8w5f5gv9QYGP1Tnlqd1lrHQOvaxCaPKtaQYHtgcoc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JqMcwoFdz4MNcIK4+/6kdrJYVBTJ0dITAGVT3/uPxfn0tNSuK9qnoQug2MDj+WZ5f
	 3xSmPTcE+OZGQZh2oGjOdw/J15iaBz09T8wH5pk47ldJZsdzl38B0QFXUAcs0PaljM
	 l0E1sMtR7wgLwZEUf+vgv6ufSgCOIuJUbi9h/L/s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 052/631] usb: dwc2: fix fifo reinit in dwc2_hsotg_core_init_disconnected
Date: Wed, 16 Dec 2026 15:43:48 +0100
Message-ID: <20261216145255.397290107@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
[ sashal: Adjusted context around the soft-disconnect write because the eUSB2 disconnect operation is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/dwc2/gadget.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 75d59aa3fef5b..2b7a7ff68db7d 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -3422,8 +3422,6 @@ void dwc2_hsotg_core_init_disconnected(struct dwc2_hsotg *hsotg,
 
 	dwc2_phy_init(hsotg, true);
 
-	dwc2_hsotg_init_fifo(hsotg);
-
 	if (!is_usb_reset)
 		dwc2_set_bit(hsotg, DCTL, DCTL_SFTDISCON);
 
@@ -3463,6 +3461,8 @@ void dwc2_hsotg_core_init_disconnected(struct dwc2_hsotg *hsotg,
 
 	dwc2_writel(hsotg, dcfg,  DCFG);
 
+	dwc2_hsotg_init_fifo(hsotg);
+
 	/* Clear any pending OTG interrupts */
 	dwc2_writel(hsotg, 0xffffffff, GOTGINT);
 
-- 
2.53.0



