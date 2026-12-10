Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911278;
	b=XTD6I9LnEruOlGhhUxeE9fdCHDydGP4eZnCYM+RKJ3o78JXSsCPFvCyy4J03tYqSjyeE
	 28QMvVHRbhQgTflT0eA4OOdhfR/MMtc66bQeu1ZtVV/s3IeOhSgiJ/7XNl9rRY8l8QK/J
	 SvzUFFIDckuc4TG8vtsWmAFmDyQL3/1u381k2vWI7T+RYbd2zvwgeyqzKHMLc26Eu8vvH
	 6QT2FnK4n2eAT7zEWrwMBZ1A34I+eIucjFkPs+anF9mmHpiz6nN6ED1g0pXK1UI2zL1sW
	 SPleJLQOHgJkZ+9BtRf6xZ51gFeh02BB3uoZRW2zgT+jjlJ6SSPX9haSS/89ylgeK1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911278;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=E+2NRQtH5DkL+rPMtzKSy6jPOIpTKR13/MHK8/AFGdk=;
	b=XJP+StCsM3lt7PP7bL+znEUtSknY+tCELtaf4I/arU50UYmD218MNwnFXghyHPh2zcbm
	 y5Ew61kOs3otH+CO1jPX/qMToZOQF53NIQHYxiZ9S94LCve2VST32tjSEbjJ/ixApzHA2
	 9PiRxY6VZB+fmHZnsV742padTTYYAlRtlETGWr9BU88WqZ3JODw2PNSc+pWbUjn7IWneK
	 6vI54lpcCAwViSAF+ShOX6m788ZllTKNQiAo5F/aHCTIqFZ5drif34xG0BuRYKrHP/Kwn
	 7+RpyDuTRbXyofdPPTvh2N6PbgPYDd5fwdcoKEhHHahKmztNYfU4JgX+F8ENyzrgHJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WjzTmbMp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F1CC606A31D;
	Thu, 10 Dec 2026 14:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WjzTmbMp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8268D1F0092B;
	Thu, 10 Dec 2026 14:01:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911278;
	bh=E+2NRQtH5DkL+rPMtzKSy6jPOIpTKR13/MHK8/AFGdk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WjzTmbMpTHyNmRiSCbKDqbnLc1Ig0UVDEMaFdlNUmq0SK+AjvrZJOdy88hsCDxxEx
	 AwVKLkKmTRGHivPhAHd1gTIXNZ+S6frHxxiQhuvlzidR06UoDwdJF2H5ttjLsrWyOp
	 hq/JeJMSr++LU6vuiXtXJeeuFtvB8ixd/c5z2hY4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20 ?= <u.kleine-koenig@baylibre.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Atsushi Nemoto <anemo@mba.ocn.ne.jp>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 370/509] serial: txx9: Drop usage of uart_match_port()
Date: Thu, 10 Dec 2026 14:38:37 +0100
Message-ID: <20261210134033.162555199@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Uwe Kleine-König (The Capable Hub) <u.kleine-koenig@baylibre.com>

[ Upstream commit 32ba8093a8fe877807e7e4cf25c7f85ce6828f6d ]

Where the uart_match_port() function is used it's known that .iotype is
UPIO_PORT. So uart_match_port() is equivalent to comparing .iobase.
Remove the call to uart_match_port() which then only has a single caller
that is handled in the next commit.

Signed-off-by: Uwe Kleine-König (The Capable Hub) <u.kleine-koenig@baylibre.com>
Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Reviewed-by: Atsushi Nemoto <anemo@mba.ocn.ne.jp>
Link: https://patch.msgid.link/b9287ba4b13b32a11765c0532db5d34843227373.1786697789.git.u.kleine-koenig@baylibre.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/tty/serial/serial_txx9.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/serial_txx9.c b/drivers/tty/serial/serial_txx9.c
index ef56979321b9e..5b574ed276b26 100644
--- a/drivers/tty/serial/serial_txx9.c
+++ b/drivers/tty/serial/serial_txx9.c
@@ -965,7 +965,12 @@ static int serial_txx9_register_port(struct uart_port *port)
 	mutex_lock(&serial_txx9_mutex);
 	for (i = 0; i < UART_NR; i++) {
 		uart = &serial_txx9_ports[i];
-		if (uart_match_port(uart, port)) {
+		/*
+		 * serial_txx9_register_port() is only called from
+		 * pciserial_txx9_init_one(). So .iotype is UPIO_PORT and
+		 * comparing .iobase serves to distinguish ports.
+		 */
+		if (uart->iobase == port->iobase) {
 			uart_remove_one_port(&serial_txx9_reg, uart);
 			break;
 		}
-- 
2.53.0



