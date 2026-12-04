Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388475;
	b=oJx+JJcHvaVaUcO0tmnroOJUd2MnjaVTSUiR4yqYqQUjDm9EhcwH9CJ72vkSC8W1WU0W
	 0MN/DPIUoW72C9bE0LlFJ4iPQbtrSmZTOjXRID6Zl7/gcK0rm6ppc2uCwGn9Hzcy3AXo5
	 xB9zkKfnsV/d3A/4kfckDSDiFgnPZOYJs5FY6cfdrdVPFAWAZl5NwypVfjiYrGz3kUjLA
	 TS/acUgNxzecftqAFUeRD9VLMueyxivuCgmzhx2w4I3BBYg47CF6C8+cqM1VcRWttJB9J
	 65NY3snMkXEMAUEGMNTZWeQdLiplI99gSZ5CJnkcOGxj349dsxdBffs5kVVgwKtUSYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388475;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wzrb+elKd45ZrOb/MyIwxI55AYFK3kLJLAHufKPWVV4=;
	b=C6WSOtI75n2MyNAb3kAgPfnrttK2zGnj+C4zXHFUCu55Yj5K9bPgK/OdvvueCVMFxidz
	 fcIxHzVB/MKyNw+D07q+q0TcbwYW65d5iC8A6oYYN+VVb51wvVUp/z7X8mjqRst00qroP
	 Zf13fwbglsieHcmUBSKzFHJ2vrTGSiGHyfUh89SgugpujvK1VxaJia4D7ILE+r40Hb2+h
	 Iv+a2u37VXjlreWD4DGl76vgJIGQi++pGLQVug0yqNxyYNL5IsxPWkNmVGA5hSDW2u/B8
	 3UlQSgU7/otzqR03xkKdDKvgHgpFzM3iperDg+XxVQbedR/WADrufD0GQff+HTiMGSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="HOwsJ/LF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB83606A322;
	Fri,  4 Dec 2026 12:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HOwsJ/LF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1D101F000C2;
	Fri,  4 Dec 2026 12:47:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388475;
	bh=wzrb+elKd45ZrOb/MyIwxI55AYFK3kLJLAHufKPWVV4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HOwsJ/LFKMCZccFJcjrHvrSruAVMBrDqdwc8w2U13I9/q2h3gXLtUZe/8rUFyjmQS
	 o6XD0i+NwzSjfzPPstBxdAe9Pbk2zZ7l5OqYawppv0Iak7pvKU7+kI/oZWvGg2cita
	 C2tS9Y3Ik4hKQrDRQWsi5PEKRapzWH3THr1Vhvf4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Jiri Slaby <jirislaby@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Peter Hurley <peter@hurleysoftware.com>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 6.1 0588/1059] serial: 8250_lpss: dont divide by 0 above 6.25 Mbaud
Date: Fri,  4 Dec 2026 19:01:59 +0900
Message-ID: <20261204100659.380075778@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Josef Bacik <josef@toxicpanda.com>

commit 08daebfd63e9054e097eb2653eff9381de43a422 upstream.

byt_set_termios() derives the clock of the UART from the baud rate in
the termios, which nobody has looked at yet:

	fuart = baud * 16;
	...
	fuart *= rounddown_pow_of_two(fref / fuart);
	...
	p->uartclk = fuart;

fref is 100 MHz. For a baud rate above 6250000, which BOTHER allows,
fref / fuart is 0, and rounddown_pow_of_two(0) shifts 1UL by -1. On x86
that is 1UL << 63, the product with a multiple of 16 is 0, and so is
uartclk. serial8250_get_baud_rate() then passes 0 for both limits,
uart_get_baud_rate() finds no rate which fits, WARNs and returns 0, and
uart_get_divisor() or dw8250_get_divisor() divide by 16 * 0.

Everybody who may open the tty can oops the kernel with one TCSETS2.

Don't ask for more than fref. The limits are those of a 100 MHz clock
then, and uart_get_baud_rate() falls back to the old rate as for any
other rate that the port cannot do. 8250_mid, which has the same
formula, treats this case separately.

Fixes: 21947ba654a6 ("serial: 8250_pci: replace switch-case by formula")
Cc: stable <stable@kernel.org>
Cc: "Ilpo Järvinen" <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Peter Hurley <peter@hurleysoftware.com>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Link: https://patch.msgid.link/20261027-tty-llm-v1-16-99b0202ae546@linuxfoundation.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/tty/serial/8250/8250_lpss.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/tty/serial/8250/8250_lpss.c
+++ b/drivers/tty/serial/8250/8250_lpss.c
@@ -82,6 +82,9 @@ static void byt_set_termios(struct uart_
 	/* Gracefully handle the B0 case: fall back to B9600 */
 	fuart = fuart ? fuart : 9600 * 16;
 
+	/* Fuart <= Fref: leave it to the core to refuse a higher baud rate */
+	fuart = min(fuart, fref);
+
 	/* Get Fuart closer to Fref */
 	fuart *= rounddown_pow_of_two(fref / fuart);
 


