Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869700;
	b=EDGfXLPJv00UhmNwVftqmxw3AP2tqC/izKsAuGoeOSK4ehGblU7sGAAKuUslUIydaT6C
	 mVZF0VITJcLvtgC4JBy1SCN1qZQtm5i4BY4sgPhBgwT3P/Hh1EAv80ZE8a3XRgNuCc4Cy
	 NDalxtiQJTik+9U+nnCc0NDh8YfjVEHQaEA/4COQw4Hc7IMDT62KXexx6MOHaZHTlymk0
	 bEbI8klSD6ujLMiRTIweGRitw9glJi5sNAwvgd2anwf5ObvDlYQEzpAGXB+W4aqErbR8w
	 SOjptrW0NWN09aLZt2rp3kvy+/Z7mwtm9L+8VNYFG7nZPSQYplddemEVsPmihb8Qyjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869700;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V5RFube6M3cS4RuaqAsTHQVY7xS0IXGn04K6pO5waKY=;
	b=Z3z1MJ8raCqxRNRU0Cu3C7iwBcwBFg6FLtkdSPzcWg8JLhkIZkMMeKH9SH0n6JOfoobt
	 wFT2lsioR8ZZ2rWHLmJIxcZU8E7GRGA4bBdg5sQy9xm20MhS7afkBDenEVv5Jd0ZBF/aF
	 BCCxiunimwXgVkobRlZjdM0f/SJTFV3WNBeVehZNaC9+FNO8Ra3NkTVm8p5UnomuqQJNt
	 5Cgwax5aeT9yzc1AckvxANIKA64D/JSDkkedxaTR1HvjBqYEoOCsmifxhIj93NUgPQToF
	 yR94in5FFUHr9A+lR45t1VSvT9ubHGHvkC5fVwgPaHCO8UeRYAcwu3BegLpJAvKe/YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HfMZHb0M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2E7606A31A;
	Mon, 21 Dec 2026 16:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HfMZHb0M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DABBA1F000D9;
	Mon, 21 Dec 2026 16:14:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869700;
	bh=V5RFube6M3cS4RuaqAsTHQVY7xS0IXGn04K6pO5waKY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HfMZHb0MrvlIUvAislBw7vMXTBOY5SW6hj44xIOjUGTSck31h8cjayDx7GlvyFDw2
	 IE33AyT7ah3tzdUcuwz3d0gwtQCyNlkJifwZ/Z8mBageEVrl/gij5XIXbAjuQvIwMM
	 zjrlszxyVAftqOl3rM1o70uQJcJvPnimK+fzoYks=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 142/336] watchdog: orion: apply a new pretimeout immediately
Date: Mon, 21 Dec 2026 16:51:23 +0100
Message-ID: <20261221155106.639817681@linuxfoundation.org>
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

From: Rosen Penev <rosenp@gmail.com>

commit f978c65244748da1289eb7743d596f003cf042a5 upstream.

Without a set_pretimeout operation the core only records a new
pretimeout, and TIMER1 keeps counting towards the old one until the
next ping. On a Linksys WRT3200ACM, setting an 8 s pretimeout one
second after pinging with a 10 s timeout produced no pretimeout event
before the next ping, and setting the pretimeout back to 0 did not
cancel an event that was already counting down.

The watchdog API only allows omitting set_pretimeout when the driver has
nothing to do but store the value, which is not the case here.

Add set_pretimeout. The pretimeout counts from the last ping, so when
the watchdog is active restart both counters with a ping.

Fixes: e07a4c79ca75 ("watchdog: orion_wdt: use timer1 as a pretimeout")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Link: https://patch.msgid.link/20261211221604.263555-4-rosenp@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/orion_wdt.c |   16 ++++++++++++++++
 1 file changed, 16 insertions(+)

--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -193,6 +193,21 @@ static int orion_wdt_ping(struct watchdo
 	return 0;
 }
 
+static int orion_wdt_set_pretimeout(struct watchdog_device *wdt_dev,
+				    unsigned int pretimeout)
+{
+	wdt_dev->pretimeout = pretimeout;
+
+	/*
+	 * The pretimeout counts from the last ping, so restart both
+	 * counters to apply it now rather than at the next ping.
+	 */
+	if (watchdog_active(wdt_dev))
+		return orion_wdt_ping(wdt_dev);
+
+	return 0;
+}
+
 static int armada375_start(struct watchdog_device *wdt_dev)
 {
 	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
@@ -379,6 +394,7 @@ static const struct watchdog_ops orion_w
 	.start = orion_wdt_start,
 	.stop = orion_wdt_stop,
 	.ping = orion_wdt_ping,
+	.set_pretimeout = orion_wdt_set_pretimeout,
 	.get_timeleft = orion_wdt_get_timeleft,
 };
 


