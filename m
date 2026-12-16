Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439750;
	b=rLzWcxhgvkAF32RQX5lxi/8oP4DIpJcSMRrhChgNZU9kpHdCah5YQi3JvkhIOgZnqN2j
	 vLSds2n2YL30vSC6E7htITAITUu+WXQYtuN95xfmwkHni2pzZSVlSxZ8ZYB9ON74Rh0j/
	 LQNX//onpx/2oB8BhCWruwPQ8bPNZ56eNPL2ADs+s3kJVxdQvQTjsgR49TbOpPgnMisvq
	 LbQPBdVExyhnpoKoD3VbEkiKW9sgjk+XamoJymCGe6xBPlSy9j3SNsgGhyVyWfD1z/I8z
	 U2SPhren2uBXbmPJFMzBKcDjvCaCs6uLm2NDclE8oUtdL2KT96+oQ2KJUEUBJ1D2KoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439750;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rcaLLhmL2z+Ak/ej7qtBO7hxVaywRQen18U4ed2T6bU=;
	b=wrYWJ2IhsfrYhJSUwd3kyKl01FAJ0RXvLblrIjU0/V8FUuFo7U86yYE3+I2DWh8XwNEz
	 24gy/b7OcJPfzVBvi8dGvfMLPBez8wbVIbSfvlHcnAsPoguXGCqj/QGPN/7galvsgKhNw
	 r/ESCIyINi2xl0md4xilwvUb9LjjPlp60mIDh7PiNy7v2aymSsl2xrIcTmEtgYsLGvRl7
	 KEkJcWwksXxoXeeTBQ6/lpKeRW7cIpu1bEiqCRAR+wNb0AIFOPX72Xq9BcOM3AhgAiVt6
	 84IxeH9neP1nXNNCaiDHwtWHHQLCh58RF5UvDY3062+zvemHUCjEhPFZ88hXNn1j9iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pjWPeLE5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24932606A324;
	Wed, 16 Dec 2026 16:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pjWPeLE5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77B901F00936;
	Wed, 16 Dec 2026 16:49:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439750;
	bh=rcaLLhmL2z+Ak/ej7qtBO7hxVaywRQen18U4ed2T6bU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pjWPeLE5Jr1e11ln4w+2YpJWn+c/pAybKytrmeTnLAOjNVO/iD107c1BiNwEQZa8e
	 oD8pz69/TapLZy4kvdCbSFPQFrXV7Z7xcRUDhv1SUnXaJmtutLlrAoWNXW46abBMJj
	 eXsU0NKF+YlyHM2Q3EGU+5+kNbdAL6ySTChnLpzA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Liu Chao <liuc63@xiaopeng.com>,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 809/986] watchdog: aspeed: bound the pretimeout before scaling it
Date: Wed, 16 Dec 2026 15:51:08 +0100
Message-ID: <20261216145348.312797350@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Liu Chao <liuc63@xiaopeng.com>

commit 62d7bde5363b4b7c0b4a1284662e3a4324c453f6 upstream.

The driver stores the pretimeout of the watchdog in a 32 bit register
field as a number of 1MHz ticks:

    u32 actual = pretimeout * WDT_RATE_1MHZ;

The pretimeout comes from user space, and the core only checks that it
stays below the timeout of the watchdog. The timeout itself may be as
large as UINT_MAX / 1000 seconds, because the driver advertises
max_hw_heartbeat_ms. Multiplying such a value by 1000000 overflows the 32
bit type, and the truncated value is programmed into the hardware.

Bound the pretimeout by the maximum that can be scaled without
overflowing, the same way aspeed_wdt_set_timeout() bounds the timeout.

Fixes: efa859f7d786 ("watchdog: Add Aspeed watchdog driver")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
Link: https://patch.msgid.link/20261211101656.1859897-1-zhugl3@xiaopeng.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/aspeed_wdt.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/drivers/watchdog/aspeed_wdt.c
+++ b/drivers/watchdog/aspeed_wdt.c
@@ -211,10 +211,14 @@ static int aspeed_wdt_set_pretimeout(str
 				     unsigned int pretimeout)
 {
 	struct aspeed_wdt *wdt = to_aspeed_wdt(wdd);
-	u32 actual = pretimeout * WDT_RATE_1MHZ;
+	u32 actual;
 	u32 s = wdt->cfg->irq_shift;
 	u32 m = wdt->cfg->irq_mask;
 
+	if (pretimeout > wdd->max_hw_heartbeat_ms / 1000)
+		pretimeout = wdd->max_hw_heartbeat_ms / 1000;
+
+	actual = pretimeout * WDT_RATE_1MHZ;
 	wdd->pretimeout = pretimeout;
 	wdt->ctrl &= ~m;
 	if (pretimeout)


