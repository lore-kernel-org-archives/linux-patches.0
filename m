Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388373;
	b=RgzQ+iZoOcDo3vg+mhRp5zQWhgA9MZz4dLqsBRo63iRBDJpmpW06skjmFlobnTNo2sV5
	 2RNM6DYQVRDHBMND/G2IknGLLlXMVBSrOcw7UflvYaEciDXnkepwRjNMluBmFiTQdYeKV
	 mE2agDSf16XhDIcajx5qyCWIktu+v5I5yiaBTOgmt6nm1kIQXgd1WC+T1cPAtRyWLBDTP
	 r91BpPzJstC5wmuKmC/5k0fMkeiKE5zNvDEyDqR+nuTzoe75a1xnVzzDHbufUo4b30V0S
	 jkfrtw0VthPZ8rdPF0MGOplcVzd1Zq99XBW533LU39JPLu5aXCcTnShsBOo9NJi5Rkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388373;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MhXlYxHrSH3bVAskdUwG1DbggUN/k6LAgOklrql51+Y=;
	b=qi1/RUojqJmxi09zcxv2ueBQ8MFW0tlEf395to65xEhzCOJxdM+zMi9hmJQSNoFDTS9r
	 IYVFCebm2sZsIrhFAYIJZghKXE1PUY4xs1n+WOiMz69lzvfZR8ZwMaleob07UtdR+V+OX
	 PBV+YMAeR+zSh70p+8L5CNcti+U9yCyhxRbnh6ynqA9+h915MWkz/joA8yNXTex27Yq/L
	 ITzZSbVj10v+mmUUXl9BZ8CGjM6pZXN4y/84paTUC3VhOOmmba3xJ+kKqpbQgOHhgP8y1
	 LG0ITdY7KGYuooNgb2O7E795IqBiUjydOukdVBAezGhzNkztfCEkGhIJJNWiZQ9sUZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tksNEDdD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F2A606A32F;
	Fri,  4 Dec 2026 12:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tksNEDdD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 022911F00931;
	Fri,  4 Dec 2026 12:46:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388373;
	bh=MhXlYxHrSH3bVAskdUwG1DbggUN/k6LAgOklrql51+Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tksNEDdDJdAlh2a8tDrY+T05Fvph8VjR+6QNgW0nrvA5SwT2dHOLLwvSe0btT1psK
	 HGgO5MvcGu0fhSxtsybqmry3CPQBm9vIwQ2OsGgXWwY8yv3CgN29qL4EXGmdXykEfz
	 WcztDFarw/RsqerxRC3Iidjdp2Mqxowx9crkZz5w=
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
Subject: [PATCH 6.1 0589/1059] serial: samsung: dont leak the tty on an RX IRQ
Date: Fri,  4 Dec 2026 19:02:00 +0900
Message-ID: <20261204100659.404306986@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -742,14 +742,13 @@ static irqreturn_t s3c24xx_serial_rx_cha
 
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


