Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442216;
	b=37jrJKpB6CrIQF/SuCOLro6NaqU6/XYxioxXKqyfIxfa1D5ak32lvt+1alsT5ZkigaMq
	 1d2skawPvMV3tXub0CHHiUdHdfjLxrAR1Vk8eZV/qd75x1KhCj7qG39CZq7lizk0qN/Vz
	 3mEIgwUI+RFJUAieqINlUsxE1EgPUCWhaeKh0MO8k+er+xPwA/v4suKKONZqcJcocr0Qg
	 sI5hKg2cOeRDIP6jYwLZCbxxnSsOt1d1doqv7SSyOt0kNp71G4JtPfrth+jgpBJlpZP0r
	 949PqCKns/e/tSuX+Xxyj5++8cnin4S58+z3+ztBZgDwQrsiy6GoTjpC4Lf4r/Ymr2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442216;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9LWUe2wpyCkx7qLylyL4rmgJPd8ecCeYGldlBWQ3Ca8=;
	b=oiszZOO3ksFQe/AAzALhd0fxqmEaPdn7hozDqcE7tpIDfqeC0nZkujFThYdFXwIZCOnf
	 xdjBW85OiLuQgQfL1aywPe4UzXNhS/xHDc71B62L29RMY5ISdFyfD3fr/0E5czE8g+QsE
	 8bTzhwVR8BuDAy/dHvUEBAIM8EcO0uRSfkzoaRdIp6CXbc0VcN8FolBAQugkAlvGa8Fl/
	 pR0p0QeH/F/Mc+RVAourYOC0mxYmosJRmu8TriLDt5Spe3SF7xQoSsXPs4LwJ7yT5PuQJ
	 6x6z6sEPGiHF1S0HVtYNYZiEb1s96WDPjY1mjx8b+aN4zItwmr3Ej/cYhhehyqDQpsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y4Qp4kHu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D6E3606A322;
	Wed, 16 Dec 2026 17:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y4Qp4kHu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DED9B1F00936;
	Wed, 16 Dec 2026 17:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442216;
	bh=9LWUe2wpyCkx7qLylyL4rmgJPd8ecCeYGldlBWQ3Ca8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y4Qp4kHuwVnyGCRU4vQ+8k1V08/7UXWXcSydKe3/umDty82az2pylDrziJGkUe0gp
	 Uyjq0fyol7LWbapuOoF6mk+vuNJ8HbvXuV6J8wNBHLX4Dbl/f0dhwVlYrQRRnQfLEQ
	 48UMur8z2KZOWu/lRdcd5vz79x0tDqdsmaJVvZw0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.12 701/747] watchdog: dw_wdt: Stop ping worker on system suspend
Date: Wed, 16 Dec 2026 15:52:51 +0100
Message-ID: <20261216145324.175562109@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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


