Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440173;
	b=chom8SrWt7JCu+3nJhVCWmmTAYfN49SnF5dtSg/9H7b+v5CtMxWunRWMP1SZwPlLyirE
	 vIzkuYX8p50Z6gMzl1SSVB1NfyIPtOKSKse7kTSRpsqWeh3SBTjxZiF3uGVx4bRDdryfU
	 vIrK7qkPk9i4dzS5rHARXIaIbBadOMMDiCi1lsHfARaRQ7UAbby++T8bt7O0XOWnauOXz
	 Wr+gKXfiEIO1qYzo0Dr4LKeD8R/Y5k0sqqTeXMozMOx6a5w2pYcc9zDmrt4XYOj8ZLYw5
	 ZVMw6QQJW92DR26PUoWcL1+I6oG4pehzlzsbempXC9znsjJwzo6wHIl06a/A4uwTErQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440173;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=njz641CMtCpkBNdwpnNQp2dL/W8Ueqsm+uuWjYZhG24=;
	b=HmS1SXpUntwYzHvYxrG4JOjUcsxFfyex4r4K92UK/UIir8C5v7EK6gwDPOVA6UbMU/S5
	 oJeRXT8kBOWNhKm8GspFPigqzBi52iyfaKRtkqRt9cgvZEpGj/rPm3ACAVxjENt1ZYBot
	 B0co8zTIJz+d7r3cu3DkX7uAK0VEOvhhHJphQLutXF9WFjIeTrt4sk3G4XtcyHJc33kKD
	 Y+9DEkv8yOvwMnW2HjwJvRu6ItU9cXRSo00hl50eir/c025PMG2gePKkLmZMQJc++Bkjg
	 Fn2VruGlW2SJhzAIBa2SXkBRgHayrB296/DP+5z+F5kn81c4cHb9IQYbx6KBqGKo7jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=alAVtS7x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4040606A320;
	Wed, 16 Dec 2026 16:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=alAVtS7x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C81A41F01562;
	Wed, 16 Dec 2026 16:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440173;
	bh=njz641CMtCpkBNdwpnNQp2dL/W8Ueqsm+uuWjYZhG24=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=alAVtS7xMRnUbASJXkfTkAoC2FzsOxL4zrt0U7NPhi16kpZ3JlKxLnZn8ARs8WOl4
	 kPiKJOcLgwqv4NVT2zmK85EIP93XSLDJ6dv8WAH5aBY00TTOAtaFnFY/3H5gjSVd6T
	 EO+ahxpV5I98TTttrYyqUr2nQd4jx/jplonVeUl0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 957/986] serial: sh-sci: Add sci_is_rsci_type()
Date: Wed, 16 Dec 2026 15:53:36 +0100
Message-ID: <20261216145351.927934928@linuxfoundation.org>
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

From: Biju Das <biju.das.jz@bp.renesas.com>

[ Upstream commit 7d8b226bf95cd2b49f15da4f4d40e05932c0d4cc ]

Add sci_is_rsci_type() for RSCI port type. This will simplify the code
when the support added for RSCI_PORT_SCIF32 private PORT type.

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
Tested-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Link: https://patch.msgid.link/20251129164325.209213-11-biju.das.jz@bp.renesas.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: 36a24da14378 ("tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on T2H")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/tty/serial/sh-sci.c |   13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -1008,6 +1008,11 @@ static int sci_handle_errors(struct uart
 	return copied;
 }
 
+static bool sci_is_rsci_type(u8 type)
+{
+	return (type == SCI_PORT_RSCI);
+}
+
 static int sci_handle_fifo_overrun(struct uart_port *port)
 {
 	struct tty_port *tport = &port->state->port;
@@ -1016,7 +1021,7 @@ static int sci_handle_fifo_overrun(struc
 	int copied = 0;
 	u32 status;
 
-	if (s->type != SCI_PORT_RSCI) {
+	if (!sci_is_rsci_type(s->type)) {
 		reg = sci_getreg(port, s->params->overrun_reg);
 		if (!reg->size)
 			return 0;
@@ -1024,7 +1029,7 @@ static int sci_handle_fifo_overrun(struc
 
 	status = s->ops->read_reg(port, s->params->overrun_reg);
 	if (status & s->params->overrun_mask) {
-		if (s->type == SCI_PORT_RSCI) {
+		if (sci_is_rsci_type(s->type)) {
 			/*
 			 * All of the CFCLR_*C clearing bits match the corresponding
 			 * CSR_*status bits. So, reuse the overrun mask for clearing.
@@ -1841,7 +1846,7 @@ static irqreturn_t sci_tx_end_interrupt(
 	unsigned long flags;
 	u32 ctrl;
 
-	if (s->type != PORT_SCI && s->type != SCI_PORT_RSCI)
+	if (s->type != PORT_SCI && !sci_is_rsci_type(s->type))
 		return sci_tx_interrupt(irq, ptr);
 
 	uart_port_lock_irqsave(port, &flags);
@@ -3115,7 +3120,7 @@ static int sci_init_single(struct platfo
 	 * The fourth interrupt on SCI and RSCI port is transmit end interrupt, so
 	 * shuffle the interrupts.
 	 */
-	if (p->type == PORT_SCI || p->type == SCI_PORT_RSCI)
+	if (p->type == PORT_SCI || sci_is_rsci_type(p->type))
 		swap(sci_port->irqs[SCIx_BRI_IRQ], sci_port->irqs[SCIx_TEI_IRQ]);
 
 	/* The SCI generates several interrupts. They can be muxed together or


