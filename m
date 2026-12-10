Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915327;
	b=zXXhtwKSAt8VI0lk7qKzEDnn0tuC1gTxLBYF0xjS+QU1R4eizyyRUSdVf0S2Ke67Zg8l
	 ex9j7kTcxvRO9fdkMxLFyIP6BCpXxiIH99kzMogerFbx9DN0Z/Gvlfwt1VbhA/pVodu0+
	 xF8UM9Vj0KjXFldHYvsqOa6nu9GP6fnhi9BNtkR7Mds4SW/qqktZimoyQY6Jf4aJQzEaN
	 txKLlRhsxKzw8Uhr8z9WtXQxazK0cGaP163e5yMcDzPDqexlWUhja7SUSiHeWUcCFNNry
	 CzQvjKchUEXBRTMai+FwksycBNEudmqaDQyepYkcwzNsF3g8SEuHZboDL83Z4ua/gxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915327;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jEL3muSZRVlr6eI/iN/xR5IMDHjdrltRD24cv7EravU=;
	b=F+UqPvIGvDgPYNjrPPfxjd1xVP26hpQ/rahHsBfmsPt80fdqrl2/2s19ER7c2eo+ORCT
	 VZnuLyP1blePdcpfPPmOa+xnTurQSgxizyxBg1xAkF8BqWpNH/Le+TpdRkkaUWBFQH28c
	 3ZqJBrcHZ5OM0CnuCQBPdfAGjlH7HKEz48z5LVPm43SjHFnFJtA1GRTZaPZENGuiYmsdH
	 SBdTBnjkhpTfHsy6VnZFEIeclN+FEp8+LBcMESLv9C06Pe9WC3FwzuXZpdJPBx8VkJlPR
	 6/0uG74g2DeblcdIzHFNJbtV3N+6dNEEGZIR0H7pMhHSIMjMkH4SShXxAbvFpnulr3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h5pnRYm2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF27D606A32E;
	Thu, 10 Dec 2026 15:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h5pnRYm2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 315601F00936;
	Thu, 10 Dec 2026 15:08:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915327;
	bh=jEL3muSZRVlr6eI/iN/xR5IMDHjdrltRD24cv7EravU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h5pnRYm2alDhdYtgvLcecjUEcd2mR9jCQWHTfouJN7NSlfdEKzh6bWee7xEMdrXIT
	 0VdPYzWU/+XFf/IgL+PD88JLLPM4UMA6cDdI7i07VIAmv3Cw43IMQhofiCJerbvh38
	 JBcsK4+2p9CTm4nt0EhQJZd+1cFHBjXx1LZLpSwY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Neill Kapron <nkapron@google.com>,
	Ijae Kim <ae878000@gmail.com>,
	Herve Codina <herve.codina@bootlin.com>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 6.12 583/592] usb: gadget: snps_udc_plat: lock out the interrupt
Date: Thu, 10 Dec 2026 14:40:54 +0100
Message-ID: <20261210134046.913421903@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit 6068ddadca55c8cdddb9e0d846101709a87fc0ee upstream.

stop_udc() is called from a work item, when the extcon device reports
that the cable has been unplugged.  It takes udc->lock with interrupts
enabled.  udc_irq(), the hard interrupt handler of the controller, takes
the same lock.  If the controller raises an interrupt on the CPU which
is in stop_udc(), and it is likely to have something to report when the
cable is pulled, the handler spins on a lock which the interrupted work
holds: the CPU is stuck.

Disable interrupts while the lock is held.  They are enabled again for
the ->disconnect() callback of the gadget driver, for which the lock is
dropped as before.

Fixes: 1b9f35adb0ff ("usb: gadget: udc: Add Synopsys UDC Platform driver")
Cc: stable <stable@kernel.org>
Cc: Neill Kapron <nkapron@google.com>
Cc: Ijae Kim <ae878000@gmail.com>
Cc: Herve Codina <herve.codina@bootlin.com>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Link: https://patch.msgid.link/20261027-llm-usb-v1-6-b9751ddb9c7c@linuxfoundation.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/udc/snps_udc_plat.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/drivers/usb/gadget/udc/snps_udc_plat.c
+++ b/drivers/usb/gadget/udc/snps_udc_plat.c
@@ -34,7 +34,7 @@ static void stop_udc(struct udc *udc)
 	int tmp;
 	u32 reg;
 
-	spin_lock(&udc->lock);
+	spin_lock_irq(&udc->lock);
 
 	/* Flush the receieve fifo */
 	reg = readl(&udc->regs->ctl);
@@ -53,9 +53,9 @@ static void stop_udc(struct udc *udc)
 
 	/* Disconnect gadget driver */
 	if (udc->driver) {
-		spin_unlock(&udc->lock);
+		spin_unlock_irq(&udc->lock);
 		udc->driver->disconnect(&udc->gadget);
-		spin_lock(&udc->lock);
+		spin_lock_irq(&udc->lock);
 
 		/* empty queues */
 		for (tmp = 0; tmp < UDC_EP_NUM; tmp++)
@@ -63,7 +63,7 @@ static void stop_udc(struct udc *udc)
 	}
 	udc->connected = 0;
 
-	spin_unlock(&udc->lock);
+	spin_unlock_irq(&udc->lock);
 	dev_info(udc->dev, "Device disconnected\n");
 }
 


