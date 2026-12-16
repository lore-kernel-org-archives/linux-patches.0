Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433904;
	b=qj9S71Cj8+8BNeEh1bHBj2fS2dqb60ouIGHUx3IWv0XmCIggkhCjS75YtorUjXV1VvGs
	 fgYxV6mCN+6oB0I0DWS+XcfxS7uiFPYqxcdSt6swBMyxB+ZiqPYJoTGi0hWY7lBICtgHv
	 VX7gC/sQ7vtK+2W3tTyoubr07yLH56rUmxpBac1WNs+wMZ3Mb3eKMDcceKG3l0yYOmTrv
	 mNfxmAq7d2t0wectTNReHMms4u1GhhCsDCa/vAxhXw9k1CGDvjEeCzga/VH1AfloFKOqF
	 gFbb6BEbuHMuEfMzSVXk/Ty4RIX4qsHq2PMKOyxQkaXfuNXv1evObdz7tP9C0wGZUIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433904;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f65aQDmzo76xAqNp3nVevlfNPe4ba+Lgxk1PVF0L5fc=;
	b=obEI2qyzk8kT+Li5QGpVeOIFRctU2KGxIWlwyq3mOoRuRghepqlme2+2VU7dqDn2P/BT
	 X5yDu+YGIFSgN/CQ7j46km7ziy0YpTKkJ2eGAxamvqMa3WovtqLv+CJf3vue+lAtF5kZ3
	 fGJwwbJJUhM2sTmqHsSfCXVYr9kyX4Apyh8r031IeE0JszbZVYhCUTGflUw8oUy4Rv+Tc
	 m5KtLr1gydNl+PkdcUmIU+VpDQUxNlemd+6GEzS0XvBIa8g9N9nNTJHQtMwIcUHUs5BOU
	 I8AFQWNpBO51UCCvM5ppm4YzdglLqkJqKhgIhwwaJEWPLrxhC5qzqR0xaigDne2z17g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0JOk3X2i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04111606A338;
	Wed, 16 Dec 2026 15:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0JOk3X2i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B27B1F01565;
	Wed, 16 Dec 2026 15:11:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433903;
	bh=f65aQDmzo76xAqNp3nVevlfNPe4ba+Lgxk1PVF0L5fc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0JOk3X2iCyyzyiNzbVKt8VyOTm00X0dggrkdukye4QD2MqrQiNc46gwSnIqRI6Uw8
	 IeHWvys0gWjFzEOtxf7l+391zDMSy118ze9kkmfBEinu//L4Es+2iVlsyr22zbOYyn
	 aQXbngvylzKlPnR2WTqYU+xEsTsjdY0rqbtLAgM4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Carlos Song <carlos.song@nxp.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0362/1124] spi: fsl-lpspi: expand FCR TWATER and RXWATER bit fields to 4 bits
Date: Wed, 16 Dec 2026 15:41:43 +0100
Message-ID: <20261216145351.487314461@linuxfoundation.org>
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

From: Carlos Song <carlos.song@nxp.com>

[ Upstream commit 6008a6e34ca0446739abfff189902af2214cfff1 ]

The original FCR[TWATER|RXWATER] fields were defined as 3-bit values,
limiting the FIFO watermark to values 0-7. This is sufficient for LPSPI
instances with 8-word FIFOs (like i.MX93) where watermark = FIFO_SIZE/2.

However, platforms like i.MX95 feature 16-word FIFOs requiring watermark
values up to 8, which exceeds the 3-bit field capacity. Expands both
TXWATER and RXWATER fields from 3 bits to 4 bits to support larger FIFO
configurations across various IMX platforms while maintaining backward
compatibility with existing 8-word FIFO implementations.

Fixes: 732b903ea3e2 ("spi: spi-fsl-lpspi: fsl_lpspi_set_watermark(): use FIELD_PREP() to encode FIFO Control register")
Signed-off-by: Carlos Song <carlos.song@nxp.com>
Reviewed-by: Marc Kleine-Budde <mkl@pengutronix.de>
Link: https://patch.msgid.link/20261119101539.2536367-1-carlos.song@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-fsl-lpspi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/spi-fsl-lpspi.c b/drivers/spi/spi-fsl-lpspi.c
index b25f94b2ef738..cea72d0340357 100644
--- a/drivers/spi/spi-fsl-lpspi.c
+++ b/drivers/spi/spi-fsl-lpspi.c
@@ -75,8 +75,8 @@
 #define CFGR1_PCSPOL_MASK	GENMASK(11, 8)
 #define CFGR1_NOSTALL	BIT(3)
 #define CFGR1_HOST	BIT(0)
-#define FCR_RXWATER	GENMASK(18, 16)
-#define FCR_TXWATER	GENMASK(2, 0)
+#define FCR_RXWATER	GENMASK(19, 16)
+#define FCR_TXWATER	GENMASK(3, 0)
 #define FSR_TXCOUNT	(0xFF)
 #define RSR_RXEMPTY	BIT(1)
 #define TCR_CPOL	BIT(31)
-- 
2.53.0



