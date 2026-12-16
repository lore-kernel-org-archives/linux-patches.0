Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435773;
	b=wSh45fzhKP0rc7RC6JlUqPwAkgFoFdgdm9O6M7CZuL8dn5Tw0noZ20N+jAnHE9yqsrRC
	 V0uv4bogGCpHL+ViRvhQ3FqnZjLkQWlPrvICWgPg/XkiDYRm1c4/uEViUd3cz+3i/xCsH
	 5Y1eKu8Ep6Y9BJhLeW3CI1n1rqBJpcCZ+uYsD91AvQ8nIBflI6MpM8wd7WE9jKRaONe9M
	 9Lm9NMiQT4iAbXrdEXkA3H6FheYXwlByiwgxslu7jk8xksP73EleLeGtCQyxM+Ins3Gef
	 9kIrjNq35zuK1IXOd0TJm6/UsMBMBPiJQu5r6rsCY6TgZuLDs7mxTeGu7B8+ibxj9uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435773;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PT5EkzjKl70BoZO4U2MqBzsGGdVu4r72E60f7cpiJXg=;
	b=m4Xifz0NrGgkfPLVCORfMikUOwWqqDd6fu2kDIYVHa74oHC/UrZHy3fpVFnyyj2NIJYs
	 xdxeN776WbPc0ityf0BUNtw7Z/ui5ePZAh0ZzG0c1Xp1REA9esCNXZj8sozIyb0pGhVYh
	 6KSV6LrP3ecw2VUwjBoMClHqjCbgmrUyEb3aHax01nruAaCl9m6f2boiXIfy3/HsgSmzh
	 PluKrAiMAHGb8pd3SSDcw+caLa29SZQZHWD+QaJM11CBDrwJNk8XgldALt01SqTMbRky/
	 WJw/Gc6SUmxwuFa5YcEi+Kh07h67tf3yGeGGrHY8LpG6qw/bPEQ2zA2cO1Dhz8h7vCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JXjJJCN6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB7C6606A320;
	Wed, 16 Dec 2026 15:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JXjJJCN6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 339601F00936;
	Wed, 16 Dec 2026 15:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435773;
	bh=PT5EkzjKl70BoZO4U2MqBzsGGdVu4r72E60f7cpiJXg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JXjJJCN6xDk7RkIj88H7cf7NQdSV8SVEDJTkJthLpkjvrXA+y1Agv5pRLW6yQYDRs
	 12EmGIpYyn3bXj4Jtw1pA1OOQRNJhTKGWCXjN/PELYxlOJyL8WLjCYdC4JnF9GKTTa
	 GkdbeoyIoXTlrilR1EmK1ig/jLxv0RrUOAOPiYNc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>,
	Diogo Ivo <diogo.ivo.sx@renesas.com>
Subject: [PATCH 7.3 0782/1124] tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on G3E
Date: Wed, 16 Dec 2026 15:48:43 +0100
Message-ID: <20261216145402.401182913@linuxfoundation.org>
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

From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>

commit e838ead8982961643fd913add77826d87014d3ee upstream.

The RSCI port types ask for a RX FIFO trigger equal to their FIFO size,
which rsci_scif_set_rtrg() clamps to fifosize - 1. RDRF is raised once
the FIFO holds at least RTRG bytes, so the receive interrupt arrives
with a single byte of space left.

Every other port with a FIFO triggers at half of it, SCIF at 8 of 16 and
HSCIF at 64 of 128. The only exceptions are SCIFA and SCIFB which set it
to 1 because they have no hardware FIFO timeout and a higher trigger
would leave bytes in the FIFO.

Trigger at half the FIFO (16 of 32) for RSCI_PORT_SCIF32.

Cc: stable@vger.kernel.org
Fixes: 42eeed6d9f31 ("serial: sh-sci: Add support for RZ/G3E RSCI")
Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Co-developed-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
Link: https://patch.msgid.link/20261127-divo-ssgrlpcsrc-2996-rsci-rx-fixes-v1-2-cad6ce9f83bc@renesas.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/tty/serial/sh-sci.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -3330,10 +3330,12 @@ static int sci_init_single(struct platfo
 		sci_port->rx_trigger = 64;
 		break;
 	case PORT_SCIFA:
-	case RSCI_PORT_SCIF32:
 	case RSCI_PORT_SCIF32_SINGLE_TCLK:
 		sci_port->rx_trigger = 32;
 		break;
+	case RSCI_PORT_SCIF32:
+		sci_port->rx_trigger = 16;
+		break;
 	case PORT_SCIF:
 		if (p->regtype == SCIx_SH7705_SCIF_REGTYPE)
 			/* RX triggering not implemented for this IP */


