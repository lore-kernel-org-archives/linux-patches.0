Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385741;
	b=swv3ArvFLCxGtMSczvi3kLCdebGct2x60GE+9QjFLBaLrxZo5K71b9Di9OnKwJPn1ZnC
	 sxPhDL4TbpRompqzM//gCu8H2/pAoNJBiloZsXsqVrP4cD5Ws+z/s4a+pSS7ZR1ql17W3
	 WFH9UmWi8SkomZ6stJStNj21Shzourc1xm7BJ3UPZwPvhFL2kCti0txNunkU0nweoL07b
	 ajLx5ko4HzuCYx0FF4FkyBvgMUzzeGOrxf0tsPSn+5b/0hNknvWve8UI9cPgt+oiFOFnn
	 bReFbwUqnJwHBto9acBb9RGlfaOtqzlPKRLnkdol5uS9kYFpcWKnmooiaVxesZfn1+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385741;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IHQ/Dtdi/b/A+5VEarwTVI+zFiEpDjCldIe2mdtwLoM=;
	b=3i8ao/KRwEnpQqDo6+pDRdu7wTpIsxg+dxXiMb1KpTd8Eq+0JCvu4rgiU84eynpgoE63
	 acl0jmU38ZwgR5QkmDqaI9ciVRh1fZf4JSL7lkrGK1NkttIcEmfm+HdvsmJFFr3ejpg/Y
	 pxqVoi8kEcMdns+tzKi1eLjaOs20inOEw8p5WJRtJkHMSvQC7th3DYuModpxctC7U04hr
	 /FZLxcNTwfZeWbGXMM2/BF7G7jz/qbURj5/6toubDA6SMxVEtasYn6rOFYTiHA7ShNHqT
	 y1JBpwcdhZFh94VuSrWSKGQZm8PHJNOOTZPzneo9JVzwTIvv+DDGBdp4yITUkPwTiWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XmhHjbAJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84868606A322;
	Fri,  4 Dec 2026 12:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XmhHjbAJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 018151F000C2;
	Fri,  4 Dec 2026 12:02:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385741;
	bh=IHQ/Dtdi/b/A+5VEarwTVI+zFiEpDjCldIe2mdtwLoM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XmhHjbAJyyw2hmqsTyhyrNdFJ+vpgZgMEj/96+TNM69fazCGZbmpSXtUHd5K02Wnr
	 TYirDPuw+6gZ8WOt2wyu1qrM13rbdLx3RaTr1CZxYlcb0EOigcoBZD3MfxosztYjOK
	 iTM13XMcfjp+Q+6SXPngpjT2Mx1QM0H74bvBT9/I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Jiri Slaby <jirislaby@kernel.org>,
	Robert Baldyga <r.baldyga@samsung.com>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 6.6 0635/1167] serial: samsung: dont leak the tty on an RX IRQ
Date: Fri,  4 Dec 2026 19:01:02 +0900
Message-ID: <20261204100718.596490170@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit 7ada442f5ef77f8d53f608a0141a5e88a888ca9f upstream.

s3c24xx_serial_rx_chars_dma() starts by taking a reference to the tty.
If the interrupt is not a receive timeout, it switches the port from PIO
back to DMA and leaves through the "finish" label, which does not drop
the reference.

A port with RX DMA changes to PIO on every receive timeout, that is at
the end of every burst of data, and comes back this way when the next
burst starts.  So each burst takes a reference which is never dropped,
and the tty structure is not freed when the port is closed for the last
time.

Drop the reference on both paths.

Fixes: b543c301c2c5 ("serial: samsung: add DMA support for RX")
Cc: stable <stable@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: Robert Baldyga <r.baldyga@samsung.com>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Link: https://patch.msgid.link/20261027-tty-llm-v1-21-99b0202ae546@linuxfoundation.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/tty/serial/samsung_tty.c |    5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

--- a/drivers/tty/serial/samsung_tty.c
+++ b/drivers/tty/serial/samsung_tty.c
@@ -736,14 +736,13 @@ static irqreturn_t s3c24xx_serial_rx_cha
 
 	s3c24xx_serial_rx_drain_fifo(ourport);
 
-	if (tty) {
+	if (tty)
 		tty_flip_buffer_push(t);
-		tty_kref_put(tty);
-	}
 
 	wr_regl(port, S3C2410_UTRSTAT, S3C2410_UTRSTAT_TIMEOUT);
 
 finish:
+	tty_kref_put(tty);
 	uart_port_unlock(port);
 
 	return IRQ_HANDLED;


