Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435650;
	b=2nzQ8LZWU+7hBUHD4eY+0XZeViGGFy0uleMD7MVotChlNXrC/OhdqPER+0glns7mJbcq
	 rIThM6YtpOQuUOSzlph9wVm3sYeSziMkvAxYB6L+yBUpDA5r6iuJGirg8ZeW2a/k7CHAd
	 bdqf1DlvZin+Ui6/xACs+jaYn8aYa2L2OeZQNAa6Fi9rhWfvc0oi4ZaQQealDqe7VdrQ3
	 /Rh6RQ4hbIUVnfFaQFEpd68p3BNxbhVgAhsLHbsQcwKQXFdNQUl4rO9VluLICZdy9bLew
	 gYnHlSmIC0Y/l7dlMcp9RrX+Qxv5995ggbaeKn1R3ihVJpfcLRjIOL2z9dLSOAEMwRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435650;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wsJ2TY0hqY6004qby1hIQ5CPvGafkFFlPhhfDehbrG4=;
	b=X42o+Bw9XPDkxD5CWx5ETpKuh7ejkczJK7hGdfGuJ/KqfKwTK5CBGA9I1Qdkyg+BEJHV
	 1ISDW0/wxOBh5CjM69+CygVdFkd05TYGvieh4yMSaExE3XpocNTmyhCZTRGHScWr1rO2y
	 fD+05lxFuIQqkHL4n8Jgvw33Jj+Xches/NOakomdseN0mxwkq3qYDozDbb1+rg1y47c9M
	 9XBzLRmTdca7GdB0250yUVXU/f8vLHU6akkbWtGd5UKx7TG465TUjUb/zYGCbJAadb4Xo
	 K0XIM6CFrsr3y0VQoKs1n7VDHeEPg549LWt9CCZeKPA1GardVYBLDLjhf+cNJd094/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b3Uy0lEN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D05606A31D;
	Wed, 16 Dec 2026 15:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b3Uy0lEN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E2771F00936;
	Wed, 16 Dec 2026 15:40:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435649;
	bh=wsJ2TY0hqY6004qby1hIQ5CPvGafkFFlPhhfDehbrG4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b3Uy0lENzsXz/CvYZ5ULvDOBAQelvgOExoUWCJ75jdj9B9PI1spcw6NhoQY6r9M/J
	 N7BVObp84AqeKb+Hvz0DRfX7KFBoDAYp3Y+o3j+jtakzt/0TiZoy7F3m20NbqovNQH
	 grZ5AqC5ckBYPjSD2W3imc0a4EW7QhxSRSckvvoI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Markus Klotzbuecher <mk@mkio.de>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH 7.3 0774/1124] spi: omap2-mcspi: lock the DMA request bit updates
Date: Wed, 16 Dec 2026 15:48:35 +0100
Message-ID: <20261216145402.195597201@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -118,6 +118,8 @@ struct omap2_mcspi_regs {
 
 struct omap2_mcspi {
 	struct completion	txdone;
+	/* serializes the DMAR/DMAW read-modify-write of the cached chconf */
+	spinlock_t		chconf_lock;
 	struct spi_controller	*ctlr;
 	/* Virtual base address of the controller */
 	void __iomem		*base;
@@ -205,8 +207,11 @@ static inline int mcspi_bytes_per_word(i
 static void omap2_mcspi_set_dma_req(const struct spi_device *spi,
 		int is_read, int enable)
 {
+	struct omap2_mcspi *mcspi = spi_controller_get_devdata(spi->controller);
+	unsigned long flags;
 	u32 l, rw;
 
+	spin_lock_irqsave(&mcspi->chconf_lock, flags);
 	l = mcspi_cached_chconf0(spi);
 
 	if (is_read) /* 1 is read, 0 write */
@@ -220,6 +225,7 @@ static void omap2_mcspi_set_dma_req(cons
 		l &= ~rw;
 
 	mcspi_write_chconf0(spi, l);
+	spin_unlock_irqrestore(&mcspi->chconf_lock, flags);
 }
 
 static void omap2_mcspi_set_enable(const struct spi_device *spi, int enable)
@@ -1632,6 +1638,7 @@ static int omap2_mcspi_probe(struct plat
 	mcspi->base += regs_offset;
 
 	mcspi->dev = &pdev->dev;
+	spin_lock_init(&mcspi->chconf_lock);
 
 	INIT_LIST_HEAD(&mcspi->ctx.cs);
 


