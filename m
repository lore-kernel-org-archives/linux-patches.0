Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436159;
	b=ft9OZUBoC/CU05E2ryhk5d8G3A2kgWRPL2e83rgnvc3ywIMHuzq9uAvzBe8DW4AXSPLe
	 wWWRW2VWsJLqOj8z4XE3eWjZKmwUcWwogpIqg/7tNxZso55xs8D4VEfRgIxfcjBsbjcbi
	 RqDgB/wUa/FL1kH/Y4UV6V3s9rgY9YX+q/75hdn9fZfa1pQtA0BUrP6kx7euSn8zYW9oY
	 yVe4GbRjKOLGu5L7N/kgMoJGbcY2Pi4MiwetVg0pbMT0oSQa7lRAXVYtCNZ31hHEwnr7S
	 UErVyipBrbi3mi4RfHJOJ1/gglkP5oOyE0k5t6Ggp7651eSCGin994NQN+tU/HhoLSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436159;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5C6YAB1OXdPTl1ijOpYaDh0Fsqqt9IEKIxIvjsHO3OY=;
	b=ShzKRhrPn+p6oPEYrYCHM/GkCU1UJOWknvXKMQrH3YoYdTShX8HUjRqQguLCb7pKuvn4
	 qYIfllz/mjiJ6+qiOwa8zbNxMu4zZdPMtleI1jpxFmMLD/Jf3Rc0JyjtDZID6JaV8ZTI+
	 IHCqe+46XDGo6muhFXCezKmaHvpczuYGdUhqQvL75oAIMAUiPcbGmLtOi0AuBDWhsY8X/
	 wVUN5eRFFiWda6uaTxaUG+LGOeUFGq1A1dqcWrplMMZ/dUSSqqhNgey3kBkLVwRs+M1cA
	 YPCkhkpoJyYlgN5asjwh5uufYUFYARPMCYBuKxsLsUqNrdNAL8IrZU2Ym3N8jIvIfBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WO1Q7ABk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C717606A31D;
	Wed, 16 Dec 2026 15:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WO1Q7ABk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF49A1F00936;
	Wed, 16 Dec 2026 15:49:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436159;
	bh=5C6YAB1OXdPTl1ijOpYaDh0Fsqqt9IEKIxIvjsHO3OY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WO1Q7ABka2rhOlqzfeFKL0jLnWTg+Ww3olNyeC6sO58bvr+EC7DPxP/iH4uExIxjN
	 AgZrEfsfggb4A7jivW7EACoQvdSgTXwVfARvX8M1ieUak78N14zvLiWQfGOfOVz5eo
	 vkpos8xEBObYZDIhIUwF5oC+Qn58jGgC6U4m6Lz8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 0957/1124] watchdog: da9063: Stop ping worker on system suspend
Date: Wed, 16 Dec 2026 15:51:38 +0100
Message-ID: <20261216145406.785809645@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 4b4c4f9cb85cb61626d70bd9bc47942b70335530 upstream.

da9063_wdt_probe() sets min_hw_heartbeat_ms and may set WDOG_HW_RUNNING,
and da9063_wdt_suspend() stops the watchdog when dlg,use-sw-pm is set,
but watchdog_stop_ping_on_suspend() is never called.  Because
system_state only switches to SYSTEM_SUSPEND after dpm_suspend() has
already suspended the I2C bus and returns to SYSTEM_RUNNING before
dpm_resume() restores it, the non-freezable watchdog kworker can issue
I2C transfers over a suspended bus.

Call watchdog_stop_ping_on_suspend() in da9063_wdt_probe() before
registering the watchdog device, and record the restart timestamp via
watchdog_set_last_hw_keepalive(wdd, 0) after da9063_wdt_start() in
da9063_wdt_resume() so watchdog_dev_resume() respects the 256 ms
reset-protection window on resume.

Fixes: a7ceca4398bc ("watchdog: da9063: optionally disable watchdog during suspend")
Closes: https://sashiko.dev/#/bug/linux-896288e5-bcfa-4a54-b0d6-ddb5d024eff1
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261208125014.4059679-2-lee@kernel.org
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/da9063_wdt.c |   13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

--- a/drivers/watchdog/da9063_wdt.c
+++ b/drivers/watchdog/da9063_wdt.c
@@ -260,6 +260,8 @@ static int da9063_wdt_probe(struct platf
 		set_bit(WDOG_HW_RUNNING, &wdd->status);
 	}
 
+	watchdog_stop_ping_on_suspend(wdd);
+
 	return devm_watchdog_register_device(dev, wdd);
 }
 
@@ -285,8 +287,15 @@ static int da9063_wdt_resume(struct devi
 	if (!da9063->use_sw_pm)
 		return 0;
 
-	if (watchdog_active(wdd) || watchdog_hw_running(wdd))
-		return da9063_wdt_start(wdd);
+	if (watchdog_active(wdd) || watchdog_hw_running(wdd)) {
+		int ret;
+
+		ret = da9063_wdt_start(wdd);
+		if (ret)
+			return ret;
+
+		watchdog_set_last_hw_keepalive(wdd, 0);
+	}
 
 	return 0;
 }


