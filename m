Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436162;
	b=KCYlJc3Jddn2Hi3QWfpI56YqAB+V9MHQeR0dTvecXPWwS2XiX4qYykkGY3T2Z5JEiJVY
	 DdhT8ixKLjwBE30eTcc8Vpp/jLUn6clTzw0oKWFfEbu8OFrTlE0bfYhIrzjfxnAuTkP60
	 8E4TY8hRyt2Q4YUrnv7m5lMFjh+J7oeP+FaOVpb6q9vlygXjVsruBF57/ZpUGcASX0/8+
	 hdSc1uR8H6Bt/GIS/gLFbYsjF+d0vxWPf56e4PR81PzypUxBl250ddj9/bUp5g5MU9eDx
	 73DW3UT9kAI8WJ+ND+b6H9KnTH0QU64mq0YyES9SLj6hMNwhUlFXSjdpnBHe7Un0woA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436162;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0fzD2q0FzCsZcm/Pv+4sGipGF/hMNyZ/Byijr0RetqI=;
	b=RPjMeSQg0IbWIJ0oT0kd3760NEY4iPPkRJ8/pAmqDW5D4mo/3Ekb0O8kN53WIxhyP2fo
	 tC6sEJwzGuoH1ZK9S1zaGlxhzWBkE6Inx5qDpcGO/p6qMD+6eLZiQVCbseSuaCMObb9GH
	 i/WzW5SWFGwaGoO/B55oiB/W6HoGwOckO2lu4exX4BuAmRUDbbCwFBttfY54hQ9YB6Mcw
	 3ukuq5J3U/FZgoPe8T3aOaaifw58vXK1Pf+JPmD0lwQ0y2wR3gD4BTEoHKn6cSa+KkVHU
	 DrjaFDf3G7Z6nXHRKYeFp709Q2F6dzmTN+it309UyfK3/of/mRPjpxJ+t8ExfSjwjsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ArZau6tc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A07C6606A322;
	Wed, 16 Dec 2026 15:49:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ArZau6tc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B00891F01562;
	Wed, 16 Dec 2026 15:49:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436162;
	bh=0fzD2q0FzCsZcm/Pv+4sGipGF/hMNyZ/Byijr0RetqI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ArZau6tccIUMWEhBFAVNdZsuDfcDh9blZWsQGHVunq4TsZB/H2i30jFvwiejbAjL1
	 7XyTlNrloQC4nFb2nUj91+W1z4J1BJod6c5wo2sE2cxaxfs1czzpmtFnNENrhjEa1B
	 /u6/NMHme4Foe/f8CG7b/uO/kj9yOz9jIRz+FWqg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 0958/1124] watchdog: dw_wdt: Stop ping worker on system suspend
Date: Wed, 16 Dec 2026 15:51:39 +0100
Message-ID: <20261216145406.812975076@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Guenter Roeck <linux@roeck-us.net>

commit 050604ae00f10fe8baf633ea403c6a0b94ff5f50 upstream.

When the Synopsys DesignWare watchdog is active with the watchdog core
heartbeat worker running (such as when WDOG_HW_RUNNING is set at boot,
when the watchdog is left running after /dev/watchdog is closed, or when
configured with a timeout exceeding wdd->max_hw_heartbeat_ms), the
watchdog core arms its hrtimer so the non-freezable watchdogd kthread
worker periodically pings the hardware.

Because dw_wdt_drv_probe() does not call watchdog_stop_ping_on_suspend(),
WDOG_NO_PING_ON_SUSPEND is not set and the watchdog core leaves its
hrtimer and ping work active across system suspend. After
dw_wdt_suspend() asserts dw_wdt->rst and disables dw_wdt->pclk and
dw_wdt->clk, an expiring timer queues watchdog_ping_work(), invoking
dw_wdt_ping() to write WDOG_COUNTER_RESTART_REG_OFFSET while the
controller is unclocked and in reset. This may trigger a synchronous
external abort, bus error, or system hang.

This did not matter and actually worked as expected since the watchdog
can not be stopped directly. However, commit 1bfe88893808 ("watchdog:
dw_wdt: add stop watchdog operation") implemented stop functionality by
resetting the watchdog core, and commit 0b0ff67cbc2aa ("watchdog: dw_wdt:
manage reset line during system suspend/resume") puts the watchdog hardware
into reset during suspend, causing the potential problem described above.

Call watchdog_stop_ping_on_suspend() in dw_wdt_drv_probe() so the
watchdog core cancels its ping timer and work in PM_SUSPEND_PREPARE
before clocks are gated and resumes pinging in PM_POST_SUSPEND after
clocks and reset are restored.

Fixes: f29a72c24ad4 ("watchdog: dw_wdt: Convert to use watchdog infrastructure")
Fixes: 1bfe88893808 ("watchdog: dw_wdt: add stop watchdog operation")
Fixes: 7985dcee602d ("watchdog: dw_wdt: manage reset line during system suspend/resume")
Cc: stable@vger.kernel.org # 6737912c236a, 7985dcee602d
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-4cde70aa-2cd0-405d-a626-7b41bfe6bbb7
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/dw_wdt.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/watchdog/dw_wdt.c
+++ b/drivers/watchdog/dw_wdt.c
@@ -652,6 +652,7 @@ static int dw_wdt_drv_probe(struct platf
 
 	watchdog_set_restart_priority(wdd, 128);
 	watchdog_stop_on_reboot(wdd);
+	watchdog_stop_ping_on_suspend(wdd);
 
 	ret = watchdog_register_device(wdd);
 	if (ret)


