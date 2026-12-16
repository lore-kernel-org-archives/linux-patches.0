Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439328;
	b=m5KEdyPWq+Y4JnLIMzcUsYF1gtjyKe+ZDAWcYPtBZkbwic+d/y+3+WOxvgK2sHWcit70
	 g9EfrTL7vzYseLduVmqiL0hk819CjE/DI4A7oVVl2nrLil28Y6NcvBms69KSrv31F/3y3
	 861KAbP8uiQ1TnUK4pgBN1UyLaX4STdGQuct07+Y6yBxPEgvPUS5FLrPLkfVgVAuvHm1c
	 hI6B5u4qFrvUNjBkW+D9OIsQcAAObWMtfXxcM4/d9AeXWwYP6LhIde4GB4/UwYhqPnOww
	 8m/2vwPOynwDLshsL1xxBzv+kfqJd+0Yy81IUsARsjlAQxqCI+6/GJ3ZMSomLUeEH1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439328;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SmILybEysRmRC2wxaOMrf1hQ09pdgcYBYnNsSmAg+BE=;
	b=eOSOaKWGIVVXoIEjRZO7K4Qmv26AriL4d3Mn/lVp+ioGoFzXV1dliY8vK2KCdkEJjjfe
	 r9pnYSSRD46AE87J4KGlH6Dk65cASmg7clmPt8YMvIGyH9+YIcvIhZTC9PgEPLrt6X7TC
	 bzDrJkb3u24NsNggarj9sv/genWioYdVA8AqzPaQAGMRq32NdF82Hewoah7l4Epx3IAPH
	 QfdA4CTppaLQoWn6D7II6/PR6uZqyub17jg6edmFKZ8C3rNsTuj4sBPxP67IeF+B5S4Lk
	 OjA47kcvyxxscefuHSY0fDYd91rTOw96/BvAeYVv6RAaf3j2Za+mWZHvhZg7sv4OY1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KHnwHlTO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A47606A31D;
	Wed, 16 Dec 2026 16:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KHnwHlTO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 291C91F00936;
	Wed, 16 Dec 2026 16:42:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439328;
	bh=SmILybEysRmRC2wxaOMrf1hQ09pdgcYBYnNsSmAg+BE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KHnwHlTOxGhwBV2PNqaxidnTAJyCDzR5pOY5YYSkH87eoS/yLAQKMdqRqbtwxxSuU
	 GJ0Ux4jud7lwamSvvdVIbFxqsROkGALg/pMcw//n0JOSpfDMYLjvEIdZ8VWiB6fu7X
	 E8uJOj4BdgBnRewfkvTx3lDfwz4lbsfVFYQJXvFs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Markus Klotzbuecher <mk@mkio.de>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH 6.18 658/986] spi: omap2-mcspi: lock the DMA request bit updates
Date: Wed, 16 Dec 2026 15:48:37 +0100
Message-ID: <20261216145344.671518770@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Markus Klotzbuecher <mk@mkio.de>

commit a8e3a6453f2a83790fa29b462cd8079667912a18 upstream.

omap2_mcspi_set_dma_req() does an unlocked read-modify-write of the
cached CHCONF value to set or clear DMAR/DMAW. On full-duplex DMA
transfers the RX and TX completion callbacks both call it to clear
their own bit. The callbacks are invoked from the per-channel dmaengine
tasklets, which can run concurrently on different CPUs. One of them
can then write back a stale copy that still has the other's bit set.

DMAR or DMAW then stays set in the cached value and is written back by
every later CHCONF update. With a stale DMAR, the next PIO transfer
times out waiting for RXS and the next RX DMA completes early.

Protect the read-modify-write in omap2_mcspi_set_dma_req() with a
spinlock. All other CHCONF updates run in the transfer thread while no
DMA callback is pending, so only this helper needs the lock.

Tested on a TI AM625 with linux-stable 6.18 PREEMPT_RT, a device on
McSPI2 CS1 at 50 MHz and four spidev transfers per cycle, the larger
ones via DMA. An instrumented kernel that flags stale DMAR/DMAW on PIO
entry reported more than 720 stale bit events and DMA transfer errors
in 15 minutes without this change, and none over an 11.5 hour soak
with it.

Fixes: 53741ed8f0a3 ("spi: omap2-mcspi: add DMA engine support")
Cc: stable@vger.kernel.org
Signed-off-by: Markus Klotzbuecher <mk@mkio.de>
Link: https://patch.msgid.link/20261125161340.1218564-1-mk@mkio.de
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/spi/spi-omap2-mcspi.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/drivers/spi/spi-omap2-mcspi.c
+++ b/drivers/spi/spi-omap2-mcspi.c
@@ -119,6 +119,8 @@ struct omap2_mcspi_regs {
 
 struct omap2_mcspi {
 	struct completion	txdone;
+	/* serializes the DMAR/DMAW read-modify-write of the cached chconf */
+	spinlock_t		chconf_lock;
 	struct spi_controller	*ctlr;
 	/* Virtual base address of the controller */
 	void __iomem		*base;
@@ -206,8 +208,11 @@ static inline int mcspi_bytes_per_word(i
 static void omap2_mcspi_set_dma_req(const struct spi_device *spi,
 		int is_read, int enable)
 {
+	struct omap2_mcspi *mcspi = spi_controller_get_devdata(spi->controller);
+	unsigned long flags;
 	u32 l, rw;
 
+	spin_lock_irqsave(&mcspi->chconf_lock, flags);
 	l = mcspi_cached_chconf0(spi);
 
 	if (is_read) /* 1 is read, 0 write */
@@ -221,6 +226,7 @@ static void omap2_mcspi_set_dma_req(cons
 		l &= ~rw;
 
 	mcspi_write_chconf0(spi, l);
+	spin_unlock_irqrestore(&mcspi->chconf_lock, flags);
 }
 
 static void omap2_mcspi_set_enable(const struct spi_device *spi, int enable)
@@ -1629,6 +1635,7 @@ static int omap2_mcspi_probe(struct plat
 	mcspi->base += regs_offset;
 
 	mcspi->dev = &pdev->dev;
+	spin_lock_init(&mcspi->chconf_lock);
 
 	INIT_LIST_HEAD(&mcspi->ctx.cs);
 


