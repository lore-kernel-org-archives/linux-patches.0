Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441874;
	b=T+t7KVYkhqijOE56d+Zk2PeeJtpPolS8hU1p5CRolFXt9Qhh1bHIzqY/Hkp3+sWb/jTu
	 Y030McABNgJ+eJUT5jwp50yUY9eLTByHwzvvT00NUW1S92SkQQzr+SMeyNKUaABfqvYtK
	 Gpl39UkEdZ0yQQT0XdH7LTUpcCnz2xgffpPaijCjuTggGG4IjGxA015npFobjcbYCmMlY
	 +gBjdYRTpdI+2aUKQlV2VCSP01Y7tYCTp1wVe0jzwMUwM84JsoOMqSyqJJMHdm3Q+eYQm
	 Bdaur9xIrJXOKbrEm08FTje/AY6usvGdS068yNclObTdZ+Ch72x6HTojou3onXxdxew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441874;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vXoo0oEOzf/VpO+jUF3PoDls/qpqS3WNH1LyYHtDJ2k=;
	b=g6QbkdWjE+8WWUuLR2p62mMZZ0M6s8cKSN4LnA9q6UBcsJItW7u+WMZlkAiBPZAEJFZ6
	 Hrdtpqec+LrA3nxxDJFIbww9jHKOG5KVzatilMv7TkJ3/IikFGkqnh8MURjQeS/sYHisg
	 ln08ZWt4l1kD0ToopyNOBaDNDOS7TNHDVwMCnrbIqqHlUf0B7R4W9dZoxLW8vw+Gm8fJN
	 Oy5O4/qSyI5qHpIZg+tdUYnE85PM/RTy55OwHPYdjmnTXmrI9TwsOa4IIRGmpbbkhF0tv
	 k4IQdbMqA/o2c0oRs/vfhX5F3Hlx/TjotKIZkY0tBv5FWd2SA9jo8x5SaPYOSloXyMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZR9MIGe2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A062B606A31D;
	Wed, 16 Dec 2026 17:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZR9MIGe2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E901D1F01562;
	Wed, 16 Dec 2026 17:24:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441874;
	bh=vXoo0oEOzf/VpO+jUF3PoDls/qpqS3WNH1LyYHtDJ2k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZR9MIGe2dY+/XYaBCQKdSCMpiuzuv/YoGaPz1e4jnqanBZaYvAh+smzA++bZ9KDLP
	 5UbfkVKeQx5BgBvdASPi8leXpHfOCK+E/cngpvLy12EJk63ceRsSQ7W11zsjYo2aCA
	 aAJo3isd15aVorqSm5g+bii2w8Xo2/NQVo/aR0pE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Markus Klotzbuecher <mk@mkio.de>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH 6.12 579/747] spi: omap2-mcspi: lock the DMA request bit updates
Date: Wed, 16 Dec 2026 15:50:49 +0100
Message-ID: <20261216145321.296963958@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
@@ -1631,6 +1637,7 @@ static int omap2_mcspi_probe(struct plat
 	mcspi->base += regs_offset;
 
 	mcspi->dev = &pdev->dev;
+	spin_lock_init(&mcspi->chconf_lock);
 
 	INIT_LIST_HEAD(&mcspi->ctx.cs);
 


