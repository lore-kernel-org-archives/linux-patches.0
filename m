Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868776;
	b=vNDdCIZAbpxXhghlrMzbixYkAJmXeQvwyH3aOPMmIe1e4LHfZIVVX2je3Qkdp6sRl32t
	 XLbw8UtorWk2+CaiyfGwv6YTJoDW7pWlg3eepXEkuRJFLbwDgn2GRJdBNpI/UnavKx1Nj
	 47YT17yrhzlcWY2BrNn8Qn8HhOIzDD5xB23DnBaOot26ieZKWnEShP3R+2/5NR7Q7V/J+
	 JxO6YMWaDEDbH93jlKiR1Gaew4wt7ixRkMUoVOfAMZdJDreDGi3gqL6dSJnq0AoB/KQ/b
	 LciuUH01Y4d9ciLoFRmbtEsaJ2nxZT7Pr4lSW2MmytwxBU291JcCHkieMKWQ35oDB3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868776;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=22f1ndUzg8gcfGdT0OVDTFsVyFIK1Z4LmUNeGpQUo/4=;
	b=GdnQXumoGCxLWP4dxKK3bkSEnB58mMHlyLwHSuje+j3o83qQfzIq2XsFD3b4/R3dJQFu
	 NU1Bbbeo/3SeU623gQ+RSS3BBoKoTPLa2cIBPw4KkkJUvwTMGjojHl1Xhxi4TPcYZkYmR
	 zyRJdo2yNF5z8eoziZdR8UZuLyvAjJev0pKVJ7IkfXeMFFd+zqfbUjEJ69aUq29fOAi9M
	 5zRrgC2rpODrK0cFPV2Slin7/c21T3b97bK0Em6KyftXlqTuCuEvpwu3RX5uZA9oqaNoY
	 oMLvYbjx5avLQLDn+xKZ9FQvc/ZheAQ1xb5Ir4g2yevpl7NWcctCK6doDLbjMSA+I/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0KQzEB9j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BB2606A31A;
	Mon, 21 Dec 2026 15:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0KQzEB9j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2EB11F000D9;
	Mon, 21 Dec 2026 15:59:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868776;
	bh=22f1ndUzg8gcfGdT0OVDTFsVyFIK1Z4LmUNeGpQUo/4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0KQzEB9je1qgz40Z9axRQ7f1Xxy0hrToB4Ptk0KZM981SApFPBVgHOmeBfq1zyZNZ
	 36ynmKvFB9MVetwbt4n2ef7t/O/XsR84VyhveO17unmCIml+DIGPJJ0+cDFCHPtN2W
	 Q49juhU1BTlnZ1TZVgfNLpsNjGY5xtJaU2PuyLVI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 133/359] watchdog: orion: apply a new pretimeout immediately
Date: Mon, 21 Dec 2026 16:50:33 +0100
Message-ID: <20261221155109.165555124@linuxfoundation.org>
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
@@ -391,6 +406,7 @@ static const struct watchdog_ops orion_w
 	.start = orion_wdt_start,
 	.stop = orion_wdt_stop,
 	.ping = orion_wdt_ping,
+	.set_pretimeout = orion_wdt_set_pretimeout,
 	.get_timeleft = orion_wdt_get_timeleft,
 };
 


