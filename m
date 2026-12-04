Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386084;
	b=RCvpyH/qXtvhr/cLQAYuCJXfjmuK1X1oYaRNJGHTc/uNARggd1XpO22eVNLlIiWPqZT+
	 eTcQ9Kvi3e3XpWYj0uOfwAm+X+FM3WBvQYOTa1R55jmej7R9dt5X6vmfmB2q3kBRc42Wa
	 UvcbZaND09CUXnBxWCbxDVNz7XDQZrtKUd0pJEvy6cTC/9OcFFowQUA0yspitpaCoya+m
	 aovnK9SYRgR6AhMpjdMFnTnXM2EghIPOkJ3ZRXk71ywBbBKIGrlHQV64qllyVYSSYCtmJ
	 hyI0SycWA06tZtcJiIlXnPGLk6Z/dlb/nSRH0Lt8tlzZGDxCrR+Amf2X+vHLV4y3TaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386084;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jRELWD3PWIq9qOM/qGi0+DjFFZDU7yqTJIlR60AQnPg=;
	b=LSxkjyMFZvujenTb3ww99PGDMTsuuBj30nw1kVRIlWrTTPJhZrtwinGxuP9qlNEFNmN6
	 a6YBA32OHIwRnL4BmhldfaFBngOoDGj7Nzo8vje+sC2KCHCTxOoO7UukmdkjLliDvTVZ9
	 26Z9mMfY7Hrzus7jU5guzvFcs+HQcYh7sj0EF+T+15YRAhusBj/LDjdr/PVT4jlUmA5jr
	 H11X7qLlTAApmyyQyZiJBDbcqtDaS00yUwKjsYBRkb48J4DI7jfoliHulmOuKkl833OnF
	 9JSdnCFa409XflrOwBIH/Yc3U/zxwAfdul2nD+e0PEJjnGcSWjYvkJpTvphpTujbq5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="R/ffzMvU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37EB9606A322;
	Fri,  4 Dec 2026 12:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R/ffzMvU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4DA81F000CE;
	Fri,  4 Dec 2026 12:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386084;
	bh=jRELWD3PWIq9qOM/qGi0+DjFFZDU7yqTJIlR60AQnPg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R/ffzMvUjKYSjW9TN37lWfsAUPVuv+g++3rGuOQb3Y+HYcxOttYmgosJVux6smNuc
	 GJpQ3PSTEOvtEZPZzMuDgG3dAC1aHGewiCvfuvkXDvnNT5uGbf5k8y0f59iHp4iqCw
	 S9hOdezsNqzqVOWSHl9ORP9oXYBmK1GEzADl2jP0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	=?UTF-8?q?Andreas=20F=C3=A4rber?= <afaerber@suse.de>,
	Olof Johansson <olof@lixom.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0821/1167] serial: rda: free the interrupt on shutdown
Date: Fri,  4 Dec 2026 19:04:08 +0900
Message-ID: <20261204100723.506668865@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Josef Bacik <josef@toxicpanda.com>

[ Upstream commit 859f7c56709b161a72b629b6f2f1384dcd374404 ]

rda_uart_startup() requests the interrupt, and nothing ever frees it.
It is not shared, so once the port has been closed, the next startup
fails with -EBUSY and the port cannot be opened any more.

Free it in rda_uart_shutdown().

Fixes: c10b13325ced ("tty: serial: Add RDA8810PL UART driver")
Cc: stable <stable@kernel.org>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: "Andreas Färber" <afaerber@suse.de>
Cc: Olof Johansson <olof@lixom.net>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Link: https://patch.msgid.link/20261027-tty-llm-v1-20-99b0202ae546@linuxfoundation.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/tty/serial/rda-uart.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/tty/serial/rda-uart.c b/drivers/tty/serial/rda-uart.c
index d824c8318f330..f8b59ec3a6e0a 100644
--- a/drivers/tty/serial/rda-uart.c
+++ b/drivers/tty/serial/rda-uart.c
@@ -476,6 +476,8 @@ static void rda_uart_shutdown(struct uart_port *port)
 	rda_uart_write(port, val, RDA_UART_CTRL);
 
 	uart_port_unlock_irqrestore(port, flags);
+
+	free_irq(port->irq, port);
 }
 
 static const char *rda_uart_type(struct uart_port *port)
-- 
2.53.0



