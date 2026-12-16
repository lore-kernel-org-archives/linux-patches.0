Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444028;
	b=EA5OFJc2B54dksCb/tYWN6xCao8LCXbEN1wkGfSaGnhwsngTxdBI1CNaOpWb1WOTodiJ
	 YZ+C7xjL2sbOrLyRzH7H6NQZKadjEugeuPzpeQcWYmPqTQF30eqiojTxHvyErIMPfXb2R
	 +uGRPO082LrF/uGk7uu8Twh2TBj2maZDR5X8NDtTrLQZeFPgmVE+ZfRTRqrRTiAS+szLN
	 mrnF5GuHuyfM1NYT/XoDKvSEL7oLmd5UMJALDgxplmPthxGuPqrFz0Dt2x6RRMVto4NsG
	 9VJC0RFisdwRrXGeSDoBQGJkGIiLIVT6+r7CR6pzDTXKYdBaRsQvn/ynEHRBVDX/SxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444028;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZPrMOvNkI2INH7bEwb6POfzyiQ09jYWBAT+ofXjhSPg=;
	b=2osQabHAFZtZvwcQS/HUXnSsW4/hNE9Tws/xH3qzUps/nr+eziiE1fWlEeUTuEOCFxj3
	 B8bEfF3UStW4mR7g34FimW+HmTb+cusR1E8KL6GsYgrc1mAj40l70cw0Ya9DBb0fVEz13
	 W5R40+7LPiSGz6tNVqUFJdupCMud+Kvh8LoGOtRrUeFzBoHmgOpWsKB5KGCXkg952t+Qa
	 kcwXPbGP+RR3WmjhDZ3yLpJyAcgjMHLBt5W1Igst85lPI+kBv9gUPO4wj5Cv/mMvA3ZQn
	 WuX7IjS9GQACyzpZWhsfIyB4rG/MGRs+auo1H25ExevGhmK+JljuN5oRzsbnnagMTNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yz9e3L3Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C98D2606A33C;
	Wed, 16 Dec 2026 18:00:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yz9e3L3Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27CD01F00936;
	Wed, 16 Dec 2026 18:00:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444028;
	bh=ZPrMOvNkI2INH7bEwb6POfzyiQ09jYWBAT+ofXjhSPg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yz9e3L3ZR1is5HxHiTPaQOyJCyDzzqlzdCHn3JILNVFsCCTX/tWYqjKEZ/HxzEcLf
	 hgDqtjXFlD7Y7Di6deXxi80QAuIZxN9YjqIPG1edcO1D9KdU4Hk4v4/PRCMeGNSeW9
	 mytX3ME/BhJ9bsN1+mhs0PXT7XKBxRkkLSCOYtYo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 596/631] watchdog: dw_wdt: Stop ping worker on system suspend
Date: Wed, 16 Dec 2026 15:52:52 +0100
Message-ID: <20261216145310.084764533@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


