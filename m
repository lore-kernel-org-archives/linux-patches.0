Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869835;
	b=pI8yhLmOU2aql75zG/J3GNvAFxd4IbwijaDu888lPoUII9BSPnkyzc/uXu3tvcd0M3uq
	 Jc1MV9gpztmydEsquz620eT6Zm3e7mBQtolJ8fZXSVCPav1jmatbEfxnTmTW57uwXN7cY
	 ZEABhD5TYGx73m01IBJ9vvB7E67LbkPH2/u1Qf1wkLTMHtZKHfnCbRnqR/pYeelQjVmAN
	 VOtc8sFYQJzbuKtuNL1/kf3IAiL5cEpvrYyWHDVw1o4Bl56imMc2eb+2feoC9K7AkEsvK
	 405hiLUSiH2T5qulaVl7gz/wZjytQs6Pv8Fk5xKbS0gABIvR9rU/Fc6EFFRoKqzLdJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869835;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5KnNLCxX2Al/3/UzupWRK5FWWyIpgQvFti6J33UtaUk=;
	b=RMccnk4q1sEeKJ++rhrznaJuzH6l2dZdOq1PaD5sAsSDA//+PMJ/Jh8m9BU80siQ2jZH
	 dYAKRKm1cuXgOnlOKQsfqZjGS937mPdygOlH2DIWUsRiD/D/P/AnHSffvn/DZ+oZ75L3d
	 9sYBcSTZCaH4qkNAI/6qPprpcp9VzcBFuQu0nwF2C9ea9yIwm6cu1cWiVWfg/Ehb0rToC
	 haId+ygOjf3yoyHLs0Uf9f5e8CvkQSaS7CVKRAOjXYclgwB6S8/it9keQC9KEmKXWzx9x
	 fB/UqYSomNrqdxwp0p0nrnR7CnvsvzRMQPDJO5DnlHh3bQaZHeqEr2vT2uzPDKV8O6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YorXiv3z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2766B606A333;
	Mon, 21 Dec 2026 16:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YorXiv3z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A4531F000D9;
	Mon, 21 Dec 2026 16:17:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869835;
	bh=5KnNLCxX2Al/3/UzupWRK5FWWyIpgQvFti6J33UtaUk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YorXiv3zSbtko7piVjecBvMG4OY+hSib49ne/CNeY4roTIPOUizP8zj82tmmJsojJ
	 xAjWBwC42MQiM+WgjHwHV2ehTOsT9b5ZUSV/4IJfddo+4d+ABPS8Rpi4Rw7dvb5RJC
	 Mej4ix2VNCbsuGFcQ2sEyAUkEFkCge9rd1WRI3Yk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Markus Klotzbuecher <mk@mkio.de>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH 6.18 195/336] spi: omap2-mcspi: align the K3 DMA transfer limit
Date: Mon, 21 Dec 2026 16:52:16 +0100
Message-ID: <20261221155107.902394084@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Markus Klotzbuecher <mk@mkio.de>

commit 2b28314c89e8313efe515babcfa437dc804809bd upstream.

On K3 parts the driver limits transfers to SZ_4K - 1 bytes when DMA is
available. Since commit 8d699ff95534 ("spi: Split transfers larger than
max size") the SPI core splits longer transfers at that size, and it
does not round the limit to the word size: with 16 or 32 bit words the
split falls inside a word, so neither part is a whole number of words.

On an AM625, McSPI2 with DMA, a 4096 byte transfer with 16 bit words
is split into 4095 + 1 bytes and fails with -EIO after one second:

  spidev spi2.1: DMA RX last word empty
  spidev spi2.1: SPI transfer failed: -5

Round the limit down to a multiple of 4 bytes, a whole number of words
for every supported word size. With that, the same transfer is split
into 4092 + 4 bytes and passes, with 16 and with 32 bit words.

Fixes: e4e8276a4f65 ("spi: spi-omap2-mcspi: Handle DMA size restriction on AM65x")
Cc: stable@vger.kernel.org
Signed-off-by: Markus Klotzbuecher <mk@mkio.de>
Link: https://patch.msgid.link/20261214114728.1410496-1-mk@mkio.de
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/spi/spi-omap2-mcspi.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/spi/spi-omap2-mcspi.c
+++ b/drivers/spi/spi-omap2-mcspi.c
@@ -1549,7 +1549,8 @@ static struct omap2_mcspi_platform_confi
 
 static struct omap2_mcspi_platform_config am654_pdata = {
 	.regs_offset = OMAP4_MCSPI_REG_OFFSET,
-	.max_xfer_len = SZ_4K - 1,
+	/* AM65x PDMA RX takes at most 4K - 1 words; keep whole words of any size */
+	.max_xfer_len = SZ_4K - 4,
 };
 
 static const struct of_device_id omap_mcspi_of_match[] = {


