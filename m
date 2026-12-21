Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869682;
	b=0HSA834TpgkFek262Tf9h6Au9vCOfdhss2TvaokcdtfhchDZuXQ7I6G/eP0yESLf+YoW
	 0Mi9GJk5JWEAsvqktNNC4Y+WIzAC93sXrc1TdFB6tPTehJAk5Yu4AtThw+hVmu2tHyW1d
	 G3wo9cfACh9LPWX0T4PoJ9BCudtVJmnYYGUKvwatYYStPe5HX4G4n6Y6EBQQLiM3PxhR2
	 l/819DT26j/ikTSp6DOGvqgRobEuXbUb35C34n8MfVIbiDWXVuFdtV17/HIRtRYd/VOhs
	 vd+xYDHCjRr8ULDFFvwPBdBIUxCi8DCE1iW/LDUXS11z+gi/rQTRl/eoHZoLgKem29Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869682;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MlqfGM4Wgl7AIc9b00fyi+WpfPwN2WYcLkrCTPYCW5A=;
	b=IadxaymAvVDJ2BjD5PoJBXhOI1f01lxxBWp+6IIQvzf2tmidk9mKHDeW60hjAAeJz/uQ
	 PGEseOgYiBIoBpi+5YKCzCg8bABdIhkP2vIsUjOe2xqlmLAWMkfnU8i9emzimHGC9Wkpp
	 IEMhhDnpo0zeOzIPABre92PE2mZT3Ijt1+pB3U2eJkmjxAcTiLFReIlF+3bBTo4eKoOxj
	 Ra/pdDL9DBYmohaYFR++t1hM8a6+c3Wvs7kUXeL9Dq47iEXbQ7mMp3MuHD/AUS25l+t9O
	 a7jpOmAjELqSx9MeEIs0AWQewDIEYD4h1hBy6Z7FPQjSbHDoQEcf8rPMLa4GPkc0lIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sgSEkjNe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC98B606A33D;
	Mon, 21 Dec 2026 16:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sgSEkjNe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 453B01F000D9;
	Mon, 21 Dec 2026 16:14:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869682;
	bh=MlqfGM4Wgl7AIc9b00fyi+WpfPwN2WYcLkrCTPYCW5A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sgSEkjNeWK4hePivFCII5TsJSWUxHRXZYhJElNjMu1kb7s0HJkF62gwUghKCVf1Jz
	 iqR4PPEVk7DYRt9K4jNqaXXrrgPK68k4AlGwpoSF7w3f0/2LkZzgfTVaZ4MImvN66O
	 AhEjR/tRC/Aa8jzECLRmu7M3+70uKwUCY91lTt1I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 135/336] watchdog: booke_wdt: do not reset 4xx boards when stopping the watchdog
Date: Mon, 21 Dec 2026 16:51:16 +0100
Message-ID: <20261221155106.476084382@linuxfoundation.org>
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

commit 53a5a34b159f77423d78f33249d77e9ce733c80c upstream.

TCR[WRC] cannot be cleared once it is set, so booke_wdt_stop() "disables"
the watchdog by setting its period to 0. On e500 that selects the most
significant time base bit, which practically never toggles. On 4xx, WP 0
is the shortest period, 2^21 time base clocks, 2.6 ms on an 800 MHz
APM82181. Stopping the watchdog therefore resets the board right away.

On a Meraki MX60 (APM82181), a magic close from userspace

  ubus call system watchdog '{"magicclose": true, "stop": true}'

resets the board at once, and TSR[WRS] reports a chip reset forced by the
watchdog after the reboot.

The driver builds for e500 and 44x/47x only (BOOKE_WDT depends on
BOOKE || 4xx, that is PPC_E500 || 44x), and already uses CONFIG_PPC_E500
to choose the TCR[WP] layout. Whether the watchdog can be stopped is a
property of that layout: only e500 has a period that practically never
expires. Say so in a WDT_CAN_STOP definition next to the layout.

When the watchdog cannot be stopped, leave it running and set
WDOG_HW_RUNNING, so the watchdog core keeps pinging it. Ping it before
that, as the core's first ping comes half a heartbeat after the stop,
however long ago the last ping was.

Fixes: fbdd7144cead ("powerpc/watchdog: Allow the Book-E driver to be compiled as a module")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Link: https://patch.msgid.link/20261212233710.415874-2-rosenp@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/booke_wdt.c |   25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -27,12 +27,21 @@
  */
 
 
+/*
+ * The driver builds for e500 and for 44x/47x only. TCR[WRC] cannot be
+ * cleared once it is set, so the watchdog can only be stopped by setting a
+ * period that practically never expires. e500 has one: period 0 selects the
+ * most significant time base bit. On 44x/47x period 0 is the shortest
+ * period, 2^21 time base clocks, and the longest is 2^33.
+ */
 #ifdef	CONFIG_PPC_E500
 #define WDTP(x)		((((x)&0x3)<<30)|(((x)&0x3c)<<15))
 #define WDTP_MASK	(WDTP(0x3f))
+#define WDT_CAN_STOP	true
 #else
 #define WDTP(x)		(TCR_WP(x))
 #define WDTP_MASK	(TCR_WP_MASK)
+#define WDT_CAN_STOP	false
 #endif
 
 static bool booke_wdt_enabled;
@@ -152,8 +161,8 @@ static void __booke_wdt_enable(void *dat
  *
  * This function is called on each CPU.  It disables the watchdog on that CPU.
  *
- * TCR[WRC] cannot be changed once it has been set to non-zero, but we can
- * effectively disable the watchdog by setting its period to the maximum value.
+ * Only used when WDT_CAN_STOP: setting period 0 effectively disables the
+ * watchdog, as TCR[WRC] cannot be cleared.
  */
 static void __booke_wdt_disable(void *data)
 {
@@ -178,6 +187,18 @@ static int booke_wdt_start(struct watchd
 
 static int booke_wdt_stop(struct watchdog_device *wdog)
 {
+	/*
+	 * Without a period that practically never expires, the disable
+	 * sequence would reset the board: keep the watchdog running and let
+	 * the watchdog core ping it. Ping it now, as the core's first ping
+	 * only comes half a heartbeat later.
+	 */
+	if (!WDT_CAN_STOP) {
+		booke_wdt_ping(wdog);
+		set_bit(WDOG_HW_RUNNING, &wdog->status);
+		return 0;
+	}
+
 	on_each_cpu(__booke_wdt_disable, NULL, 0);
 	pr_debug("watchdog disabled\n");
 


