Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868959;
	b=3Hn1s00ifp9B0u1HN7C0Deh60LfwhAkcNkG4Rm7dtyZYVFK4kMzOWCBsCfFypUAnB/OM
	 dQiwlG2g7a8A0nHsrMOb/eZti1dW+kdOcuqK7zUr6ecEg5xVpjPnplcIk3WS0FUIqTiKo
	 4/Rg/arQ2KdTmXe/f4nIG6IAwpSsWh6ywEYmY/sAY0aSSYJYTfOyf9yHinGzwjgSD4Jmb
	 iOq/YbgMfb2O3OzkxkqPcdQjWLVtnbT5KjikdzM7i8H288ItCjO2cGEzzeguCxpQv7nK9
	 blZu3mXfc5RD5W+e0nM8EdP3OnhMQbLZ8pJF261E8Fuf5X56qdGPTOY33VRO4jfCwAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868959;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qQs0+so/ymvFMHhoxIcRxyx52ZkuIE2HFBCclMw/pZg=;
	b=AhXUaaJBxQUmPbF3RhrjQww2axHPdyNLJgFe3Rp8MuDYlKkPEj7NdNmjFwvGg/mTzacM
	 MH/rQBdzFXDIIUizKttx21GJP1JpxZW4Uu7Xz1Q0S3lelPWTEAdSQT1ZZkoYPaaeaVV4d
	 +zXpbvNa5AhvngXE9CbqIlH2QQZlMh1JttMTrU6tR3eR4PYj372PnHqggwpol7oLwxEZJ
	 MK6v0suPyQegpvSwY19VOcSJxAFb7E2/pj0ref0etfxp6gsAYMnJ4wt3linl5ohHpkaQz
	 4zzDn1Qt6kIZHa3XKHU+dZKOm6MJQVPQe/xKB3NXpq2yoy4dG0cngSeSXrJAQADIDyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HvDN4Bxt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C7D2606A31A;
	Mon, 21 Dec 2026 16:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HvDN4Bxt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 395ED1F000DA;
	Mon, 21 Dec 2026 16:02:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868958;
	bh=qQs0+so/ymvFMHhoxIcRxyx52ZkuIE2HFBCclMw/pZg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HvDN4BxtfXGHacQPVQd87lPNfCT5hpgEnVT8KcUHuWJJ4GUG5DLnKwtp0OwXyZzIp
	 q9f4DXIwi5yurlq/T0s/1szAdezu784T5Ia1+n/7XoSQK9JZ5beb3uQqvRKrBo81vS
	 mTuM4t3MAkw4tIcF1s4S073aCkoowifi5GzlufjI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Markus Klotzbuecher <mk@mkio.de>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH 7.3 204/359] spi: omap2-mcspi: align the K3 DMA transfer limit
Date: Mon, 21 Dec 2026 16:51:44 +0100
Message-ID: <20261221155110.804880545@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
@@ -1555,7 +1555,8 @@ static struct omap2_mcspi_platform_confi
 
 static struct omap2_mcspi_platform_config am654_pdata = {
 	.regs_offset = OMAP4_MCSPI_REG_OFFSET,
-	.max_xfer_len = SZ_4K - 1,
+	/* AM65x PDMA RX takes at most 4K - 1 words; keep whole words of any size */
+	.max_xfer_len = SZ_4K - 4,
 };
 
 static const struct of_device_id omap_mcspi_of_match[] = {


