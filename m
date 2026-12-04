Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388905;
	b=a2qPsFzfLMzxSKpQIVKEoCpo38+6dUoWAPiwSAxOH4Cb5RyFkr5oii188rxGfXPM17ju
	 6dw2DajAxE3QeCuNBpJBhyC9P1b8ge2aqS/nFTvnATdYWZ5YvU93hP235hTNad4uckzpX
	 +OON0VUO4LVVuqJ3jtKG8pAvIIjbqmhJuf9XMbc6BxodBiMQx/LJZ4jnBoWEzrurOsEPM
	 9tF4P42Emb2EyvLOsaXhv37JwMzSKIB5hZCTeo/ADrXG/l8ejumUcOELM5yhLWVmklEQa
	 XWW60pWvAfhl8Y34ExkPUVqUn48u16ms/R9fHikH2qLHjE77oKSa6h85+/euIgT5EQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388905;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=utv9AFaTUQISmRSIrBge112nsUdOIAsLF3Ggp8UNQPU=;
	b=nZedIqelFHSkvyEWdDc46Rcm4TAyoQNorw1qCDpah392lLV4bDOiDPhjg28mCG9Ajsim
	 pI0hZPtijLoBpNRTgwTvYhL91Db8W1ysScms/456phljjEsSOCX23D3t7MV8J2v3mnXz5
	 okBjiHfB9o9LuAz6EP5d1cf0IbLGSuKVyYHOGynv9AhvQlGREegDOAUrCbpkcm2XPCyLK
	 G0+TtWvFqkFX4J82UQPXzZLTH+K3T2vc2OZzzpAJXPlux/CnJaOaN7toxHnyApKPkEkcO
	 ufoDlAPrPLi1BwgD3ar4dkBLjgU/hv65h5Z8frYqQWhg4s8z//xroCcb7sfp5l82/PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EYIp3qSL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555CC606A332;
	Fri,  4 Dec 2026 12:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EYIp3qSL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BACCE1F00A17;
	Fri,  4 Dec 2026 12:55:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388905;
	bh=utv9AFaTUQISmRSIrBge112nsUdOIAsLF3Ggp8UNQPU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EYIp3qSLfRbkcRwMp7qswP9dpcrKLjnUQCAPQgphkzhPx9FwLiBUUCyKiucMLSWE1
	 9Zdx6ckYLzXwfGb8mDoeo/JkFfpdKNZ7M5r9OxbpM/TMSPO+akgjeCGh9iJbYZgIu1
	 aQHTvGMhGB41yFnhqmPRu4f5KLnXaUFGjijilsuw=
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
Subject: [PATCH 6.1 0758/1059] serial: rda: free the interrupt on shutdown
Date: Fri,  4 Dec 2026 19:04:49 +0900
Message-ID: <20261204100703.646199360@linuxfoundation.org>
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
index 9deb1c11f743a..fcbc49508d467 100644
--- a/drivers/tty/serial/rda-uart.c
+++ b/drivers/tty/serial/rda-uart.c
@@ -477,6 +477,8 @@ static void rda_uart_shutdown(struct uart_port *port)
 	rda_uart_write(port, val, RDA_UART_CTRL);
 
 	uart_port_unlock_irqrestore(port, flags);
+
+	free_irq(port->irq, port);
 }
 
 static const char *rda_uart_type(struct uart_port *port)
-- 
2.53.0



