Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913300;
	b=v6uTp+wa9lPW6zeZQUdk1lOlvm2QhWSUrGshBlHp+rU26dHpbKbYY6gfRaImKRGGeyM4
	 8pqxJ4ATs8DM9TNX2OYRwM2e2vp3XbrPHph00hw5Ldb8HJlPT3wl6oyeuyvBc/6allsEm
	 l7pSdbJVrRDsJNgf/kSdLmnVzraQdYtsamXafeK1/95rsEkK2kAD+uXWTWA7MZLobfRm/
	 pfY013Dq9JI7wqHNOVspD/AsrULgt5FgnaXhW/PdWXSIqiI2HtWYxAyAd7kJ7ZLp52Qri
	 VFz5UjgZ+wH43M8KVYisl4mxcz4jsk5ayTcC7K+Naont1jrg0k4Iyeumogi0N/FPIVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913300;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=a+k79z4aDdO4NIKu3aJmpmsl+4ytYz35OOY3POErDT8=;
	b=ES25oE1sdrFjqfXkv07JVhDMg12AOFH1qNq6pVp2VtZadUwFPTf+aUEoxptYpXQcUQO9
	 rXsZkmbVFQtBYGXdyA+2ozC5wtomvw8VmE4A5mdsJO/Ei2u8AwrWVP36M719M8VV/67Ik
	 INprktx2PvCn4zCPOXO3D3+AoOoRNk64X4wpAiHWPuIs/VUI3DTxjcLjF1pGKfovkwWWK
	 GbKiGii+M4UIkOS0gjrVKDFWnjBKVy85xDVyi7pJAEdVV4dx5Q/sPdAsKmtOzpnkvlT0g
	 XlDG9ZK1N0jgiBSfFc6nTUHnQpgkRvjrJSkHUriOWchfaTSGttHefErvqFzpP8nJ2mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FDnzG9yp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B02606A31D;
	Thu, 10 Dec 2026 14:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FDnzG9yp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAF821F00936;
	Thu, 10 Dec 2026 14:34:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913299;
	bh=a+k79z4aDdO4NIKu3aJmpmsl+4ytYz35OOY3POErDT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FDnzG9ypdrVN6jQrVfJpo2HYklFnjPKH7qCO/QA4jMEoXSWE5t36GaCWJ0Bo4y+Qo
	 KyIZvB5brInTMPwRE90J6+XQ3h15cf4ZhJzPv7zJjOfkX87L0oSKOyfJwQEwQ4/ExT
	 17gkMa8aLsyZG0yjg8GdFPpTipkFxR71p1QgwMTs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20 ?= <u.kleine-koenig@baylibre.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Atsushi Nemoto <anemo@mba.ocn.ne.jp>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 448/588] serial: txx9: Drop usage of uart_match_port()
Date: Thu, 10 Dec 2026 14:38:40 +0100
Message-ID: <20261210134043.313136412@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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



