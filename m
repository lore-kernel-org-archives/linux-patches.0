Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443691;
	b=FM++XPPd1dPK3fyXQCUlUWUZ8es4RAIVBgSldE1Z2QWahdsmJCE9n3It6ElL67pE2TxB
	 PSqWX8Tvxx7iPwh4I8TI40bo/7SH0zLpNXjHVb3jSPUWTFYeDtDaP7477dBiO3qL731f6
	 KrEo+913gOpXiLqgtuBuBy7bK3cQg9RFekQyTHjNxeHss3KlMUryDULhaKZ36rMAVuL76
	 XgpJo8eT2isOygTUoF/P/eAI1UKXzqOyrpM2WCpbgCY7CccxEKZ7pRMA7DwCAk9kdn99l
	 5EEzxwxfVrcl4MU6azeKF2fe0uNrweB7x/yXU9iyqd2AdU7lZc5QAhhvrpD9wjsbrkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443691;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x6x1DBV8hVAYEc2c+QokD/SpTYMNajorlISXayt6zyQ=;
	b=SzPynZ9JXFF1WZgZlR8DoOs/tQZ9HudMoGWW5CWHh59kAeNAsW50THg9Ja88tZ05uyDg
	 LI9Lo01s1okvZzYE8+RbpCUbipqcIIBgEhWWhFIMak1NQmiuAENoy2q3dyQPhLQjW40XB
	 QKgp5ifTLgKvcyhwJjNlWFScfh4U2onDq2AhFRXdZr2yQRa90gxpE2DHX7iF0ukFLW5rr
	 oCqn4NcwWG3aTVXzkHNPdqTIFzBS2MAlqs3dEcI5na18JUUHemUz6qlWGRUIEwOZYG3d9
	 OspNaQHPKpEv1WjkFBHS6ed3Evf8i0aANIjkjAwbXuKJcOvOlSSFwZEisDTKDdiFRSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YdI7jjR3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E48F606A32D;
	Wed, 16 Dec 2026 17:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YdI7jjR3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59AD01F00936;
	Wed, 16 Dec 2026 17:54:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443690;
	bh=x6x1DBV8hVAYEc2c+QokD/SpTYMNajorlISXayt6zyQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YdI7jjR3YMlwssafSdQfA+ux+duilawXb/95TIkb7+ZgTbnHL2ws2MbojrjIShzXp
	 C67pnuMCAAsHWjxKE9vz9sfnkmJK7wRRYSUQudxbacUPfCkCK4GbNLbp06wf4++P98
	 A3BE2XbozzspNcl1/CgKHbEkn/su3GgQqNtkhZkw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 6.6 475/631] usb: gadget: m66592-udc: Free the IRQ before unmapping registers
Date: Wed, 16 Dec 2026 15:50:51 +0100
Message-ID: <20261216145306.695094711@linuxfoundation.org>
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

From: Myeonghun Pak <mhun512@gmail.com>

commit 81fbc49e54cd8a8d10677878cc98a76d44797ea8 upstream.

m66592_remove() unmaps the controller registers before removing its shared
IRQ handler. Another device on the same IRQ can invoke m66592_irq() in
that interval, and the handler reads and writes registers even when the
controller has no enabled interrupt pending. CONFIG_DEBUG_SHIRQ can also
invoke the handler from free_irq() after the mapping has gone away.

Shut down the sampling timer and mask the controller interrupt sources
before unregistering the gadget. The timer can enable interrupts and
invoke the gadget driver's disconnect callback, while gadget teardown
clears the driver pointer and disables the controller's internal clocks.
Then free the IRQ before unmapping the registers so the handler finishes
while its MMIO mapping and private data are still valid.

This issue was identified during our ongoing static-analysis research
while reviewing kernel code.

Fixes: 4cf2503c6801 ("USB: m66592-udc: peripheral controller driver for M66592")
Cc: stable@kernel.org
Assisted-by: LLM
Co-developed-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
Reviewed-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Link: https://patch.msgid.link/20261003034908.619696-1-mhun512@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/udc/m66592-udc.c |   10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

--- a/drivers/usb/gadget/udc/m66592-udc.c
+++ b/drivers/usb/gadget/udc/m66592-udc.c
@@ -1515,12 +1515,16 @@ static const struct usb_gadget_ops m6659
 static void m66592_remove(struct platform_device *pdev)
 {
 	struct m66592		*m66592 = platform_get_drvdata(pdev);
-
-	usb_del_gadget_udc(&m66592->gadget);
+	unsigned long flags;
 
 	timer_shutdown_sync(&m66592->timer);
-	iounmap(m66592->reg);
+	spin_lock_irqsave(&m66592->lock, flags);
+	m66592_write(m66592, 0, M66592_INTENB0);
+	spin_unlock_irqrestore(&m66592->lock, flags);
+
+	usb_del_gadget_udc(&m66592->gadget);
 	free_irq(platform_get_irq(pdev, 0), m66592);
+	iounmap(m66592->reg);
 	m66592_free_request(&m66592->ep[0].ep, m66592->ep0_req);
 	if (m66592->pdata->on_chip) {
 		clk_disable(m66592->clk);


