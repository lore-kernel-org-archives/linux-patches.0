Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440274;
	b=f8k0WI/hDbfexEv5sCGPRI0K0+LUDN62Xa9RBVdOAnNI/ZmZWiaitmKUAMTIZBcnEwuA
	 IiRDrepTQG8oWqvFbV3igH6HJ43hkJ9CFxh7qAAgFFFN/FUOehw0O7hRaQYQyRxcJI+r0
	 S2G5I2h0MSTd/7EOrhIqtl215W3Lkt9B3qln8yhyXXuFHjJ9w3f68HI3jDjpLXDiwE+re
	 HpWmOvWKpHfyMwjjJRDdLsWAeVBd6yF3b3OWeFMsWWMH7pHn3NF1/rkj1EQHax0nCmkuu
	 fstOanQ+FOAaD2DhEirZIhpUU2juNGQ5lyhSH5GWiVExDea+QE6f06u38aOIFw0tQag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440274;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=11bJBSYkchkBzwawDx/c5jdognllYOnLW6ACUTgyGf0=;
	b=xLz2aEY0+5KdmY/szvc6Rz+PZZwhJaS+XkWRYL3kkwjlnYbuKp9POKIDkqDVzHxJdq7S
	 Uv9Bmdd2rgQmOKYXWJfBsJJoMw9aOuGC3SNHtXLoeABUVm1ABME7fk0cNpaQMmBGegck4
	 fivfaIXuUOt43rmTaIfVgAME6Ucf2kgGwrs5wbC2Tp3DQ9MGvkd0alzAr3IrpyB5SLTYi
	 ybYdFLjSywE/9prN4iG+lcckDjKbUeJbv6TPq2XVpPM1kX5LJNjLx2fTDO0p0oIljJi3f
	 e9nGlzgjnmcCnLA+mlzMUDcooCYEoSEAgRu2aQ8p1kInJe724h8Cpq5JAE34F7O58gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tMiFdZdZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E067606A31D;
	Wed, 16 Dec 2026 16:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tMiFdZdZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82D9C1F00936;
	Wed, 16 Dec 2026 16:57:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440274;
	bh=11bJBSYkchkBzwawDx/c5jdognllYOnLW6ACUTgyGf0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tMiFdZdZw5qv3AUaieXgRRUc2MCxPIeD7WoUPZPRZdVl+ELCZvcZbj5fcREWgJoO5
	 q89rYhwClQDhi8D/U/ceq2fXOAlkpqAhNhMvwXUi73TlP5yAPOoXAUvL7ypCf8PAYc
	 WJQUoRDuGwdGv3caS6rzd+4lYx4lhMoevNNM4AOM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>,
	Diogo Ivo <diogo.ivo.sx@renesas.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 959/986] tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on T2H
Date: Wed, 16 Dec 2026 15:53:38 +0100
Message-ID: <20261216145351.974599063@linuxfoundation.org>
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

From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>

[ Upstream commit 36a24da143782e640e9ab17f2919a9ba29df809d ]

The RSCI port types ask for a RX FIFO trigger equal to their FIFO size,
which rsci_scif_set_rtrg() clamps to fifosize - 1. RDRF is raised once
the FIFO holds at least RTRG bytes, so the receive interrupt arrives
with a single byte of space left, causing overruns at 1152000 baud on
RZ/T2H.

Every other port with a FIFO triggers at half of it, SCIF at 8 of 16 and
HSCIF at 64 of 128. The only exceptions are SCIFA and SCIFB which set it
to 1 because they have no hardware FIFO timeout and a higher trigger
would leave bytes in the FIFO.

Trigger at half the FIFO (8 of 16) for RSCI_PORT_SCIF16.

Cc: stable@vger.kernel.org # needs adjustments for 6.18 (rx_trigger = 15)
Fixes: 0666e3fe95ab ("serial: sh-sci: Add support for RZ/T2H SCI")
Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Co-developed-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
Link: https://patch.msgid.link/20261127-divo-ssgrlpcsrc-2996-rsci-rx-fixes-v1-1-cad6ce9f83bc@renesas.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/tty/serial/sh-sci.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -3155,7 +3155,7 @@ static int sci_init_single(struct platfo
 			sci_port->rx_trigger = 8;
 		break;
 	case RSCI_PORT_SCIF16:
-		sci_port->rx_trigger = 16;
+		sci_port->rx_trigger = 8;
 		break;
 	default:
 		sci_port->rx_trigger = 1;


