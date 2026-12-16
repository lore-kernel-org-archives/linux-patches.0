Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435776;
	b=uopfFRn7XSfejSMcjEdtm293kP0RNTj2YxGmLewBG6rNxC+onZ4BLcR4TXI6RYoXRB0T
	 JjSVGpPnEzst5EuZgvdrZ5RKP4YrK7MDzmRAoZoIfTRwHV8Gsmg4t4BstB3/GhaKHbVLH
	 sapzBAfLcx/FD9D3KkLwWf3HRfKKHpAVjtISEA+1NANRoo0PC1XXH+hPvoeaFhnNjA2r7
	 vzWD2aN92/Gd2j6bVGsA7uBeEIi3YCnUmbaAPX7vQw0oYyKkXtKI92vMACN0sGcmsaPNJ
	 dJnjbBo7bpK6o3nU2izsGZSWn5/+dP/3IJJt9VP94ZtjuLrMpI7NZsYGQ/7gtGRQRmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435776;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3PB8A+yx1FBeFvuhTs6uf62TexHdyhvPLK/EFiPmbQw=;
	b=T6uzopmjpgrTcBI7oufTbdP/CuFfOdKBkLRBDP65fzpcX7d8jE7rxulQmzjIrWeddmCF
	 EIIJeQy+nD7nzWLn1sLcqVKLT9OiM3OMnZF612+BCzwDLHGmUDdnPg0Mquumtob/pakim
	 JtoJBKM/goeFlpSfmXHKeVo10Kx9TucEhvIcLrOQJAZk3SqD0V1P8zaVHE4QcxoClQAyA
	 usHWX92YRtBQIPl5DjuVoLi42c7ViUPEjmOB+bMk+ufQeT4XE04q3WXKZcmlNdp95ki85
	 rYy6bTKHEZO39G0lQfPlW0zk0sbOEg3Y10wecU1QGYscuFHJi3Rpl7pCBGdClJCry3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0XNb3lWt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A95BF606A31D;
	Wed, 16 Dec 2026 15:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0XNb3lWt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 079A61F00936;
	Wed, 16 Dec 2026 15:42:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435776;
	bh=3PB8A+yx1FBeFvuhTs6uf62TexHdyhvPLK/EFiPmbQw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0XNb3lWtDmgwpCvet3pcpRxKChugWg2DQWUr/BNVHc8h3Bfl6E+dgcm96MmlFupOr
	 +9BvyMeSBD0/8PZznuEmJ7Y+VnBr1uKF4JUmvbm7sn3FKwqoemRkUhR0Rrvk6+iwsi
	 rbWS3zu5ijP0/LS6zszwxjKF6hy6WesK9UZxNCYI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>,
	Diogo Ivo <diogo.ivo.sx@renesas.com>
Subject: [PATCH 7.3 0783/1124] tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on G3L
Date: Wed, 16 Dec 2026 15:48:44 +0100
Message-ID: <20261216145402.428492115@linuxfoundation.org>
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

commit 9af3fc0f7ea64aeb53e17959d3249c6ff5ce6cfc upstream.

The RSCI port types ask for a RX FIFO trigger equal to their FIFO size,
which rsci_scif_set_rtrg() clamps to fifosize - 1. RDRF is raised once
the FIFO holds at least RTRG bytes, so the receive interrupt arrives
with a single byte of space left, causing overruns at 115200 baud on
RZ/G3L.

Every other port with a FIFO triggers at half of it, SCIF at 8 of 16 and
HSCIF at 64 of 128. The only exceptions are SCIFA and SCIFB which set it
to 1 because they have no hardware FIFO timeout and a higher trigger
would leave bytes in the FIFO.

Trigger at half the FIFO (16 of 32) for RSCI_PORT_SCIF32_SINGLE_TCLK.

Cc: stable@vger.kernel.org
Fixes: 8f18d3cbd920 ("serial: sh-sci: Add support for RZ/G3L RSCI")
Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Co-developed-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
Link: https://patch.msgid.link/20261127-divo-ssgrlpcsrc-2996-rsci-rx-fixes-v1-3-cad6ce9f83bc@renesas.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/tty/serial/sh-sci.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -3330,10 +3330,10 @@ static int sci_init_single(struct platfo
 		sci_port->rx_trigger = 64;
 		break;
 	case PORT_SCIFA:
-	case RSCI_PORT_SCIF32_SINGLE_TCLK:
 		sci_port->rx_trigger = 32;
 		break;
 	case RSCI_PORT_SCIF32:
+	case RSCI_PORT_SCIF32_SINGLE_TCLK:
 		sci_port->rx_trigger = 16;
 		break;
 	case PORT_SCIF:


