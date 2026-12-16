Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441905;
	b=FPKV0/SkpxtNJ8A1Te7zA4SHRL6sAj9FSTa2LtPC48R63qaONK5aXBCEWcpIf4odTS+I
	 fips/iuwlZWYXyThxo1xOwTyS9Hg3kDZ4UsiiSkQ2E4Pkvd5Qn5Vf8U6/qgnfmAvq8OUJ
	 98god7BWmmoWZW+CHYn/N5qRl2HnSPYg6IWWTXGkJuM4L3WUg3Wpw8t43bDhgFkaTH3RR
	 KPX7R4WOcdE2sZq8AFa7MYh4FykKkJGRgm/kClcfyc1RqrsdIKfZtVSwyS2WrLxux6buN
	 0UQwaD3xJvVrNtwF9i0wjwjXYOVnOWFdTXAoE4tJQ2VAzvtyqwRnyV2Ym0OZo2WXBtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441905;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bpS2Eufr1c1PezEl9yLDiEq/vkJBx5mWfTzo/jHtQl4=;
	b=IB5u4EjUkeruUmAAx0uUqpcGyN3zSfPMxhs9icQN1EJUc1Ss90laHGJXIzVoxe+dglJx
	 JYOlQ1vSTMsjjXmzNmqBjWGnkTVF1g2aoeKWSUi6zMCysjPsHg44lLAFpmZVuNkMQsZgk
	 RRy5cSxdVX+auNLbn+vrIfvlw/UdgRgbWr/A6e8vi5IdlbSizbjIYZoCeAv5NT+uqqvFr
	 he5Sdpv1n/SoQb98UOt1w3BI/iFivpoTPEWFbruhYxxVpXyXnDDryMbaSl0yNUesPj5IQ
	 R5imJP44dvrC7pvveZv1OlkPZ9a194MAdGgPriItpMcqp68jKE3t1cjzN43jizWlhEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ynF2Yd9/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F16D606A31D;
	Wed, 16 Dec 2026 17:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ynF2Yd9/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 975101F01562;
	Wed, 16 Dec 2026 17:25:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441905;
	bh=bpS2Eufr1c1PezEl9yLDiEq/vkJBx5mWfTzo/jHtQl4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ynF2Yd9/CPr5Fu9leehTCK2OJLDN4Wad70Cw7FZUFZDeG8EPIAaw5kgJ2DjGvqpcT
	 k/IAkea5i8vzxhBWUbOb9dqYr3TkE1PG5j2W6wPkauLUTLuMd/eNTu1kZsZ8kxUt1S
	 nvW9xPbjd3Liwh4ddwXc6lOx5QmSAscTBvrrV/6c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 6.12 554/747] usb: gadget: m66592-udc: Free the IRQ before unmapping registers
Date: Wed, 16 Dec 2026 15:50:24 +0100
Message-ID: <20261216145320.705863051@linuxfoundation.org>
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


