Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442213;
	b=Jda16QfikxkDCUMkUsVMFw1kMJA3esH1vHBtr5ZOae/ba7p5nX6fh00o4YdvpcH8mnCp
	 UVR/jsoVDjhrIrJ4BJFokpwdJO7vWzDtJqCT/8w4R6llYptliKnlfzmgQlQEZx6CJUGmo
	 KljeAMcLxMg+YeEy8uOMNCCQcGSiGr9YFfRnKkv8VC4MzvRozgNgqx+EAE3pl7SDyRQS4
	 M0wDyGiTDwyMnbk378rcsirpaWEnHP9DxJLl4uwL850sN9e8MdxCTE1BdXtNnKMVzCA5U
	 T2krqPtaMoUPJuL13/cLGWbtQ19zILtaSwnLeJk0YtrRb0jNWfxzIyyojQ6aBI0wYbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442213;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+GiTsyLT+GfupUO7YKLq1cUTGfhO9reoTmAQYeuqWf0=;
	b=hLQP5424jpSIzfBD1z56Tp7yvacFUB4gbUyI48xr7Z0X67Kcd/xoVLUgzCEWqP+Mld1W
	 eDlrjBar2etBvX54+zIjbr8tFQO5kltgl5p4/brovo8J79MnaNqMfJGqcwgaOQMzxy6v/
	 9KA9KU3gLVBQLj9O28i8ozapvmoEBB7IM8lPS9b7/hPNgMPeYHvbsu6zv0z3SjvrSaRLU
	 IR9JxZHhLhFdxVf2WGxwlu41nhGDNPQcs+boyy8FKjn+H5ihq/MQKKSiO3VAtyMkR95RX
	 CqpZYox7Ni7jZIuF8QNiiPF/p8IChdnnymvF6yWOVdQxR9QOgkvSpwsYwluD0Erur4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1trsKGdC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F69606A326;
	Wed, 16 Dec 2026 17:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1trsKGdC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2059A1F00936;
	Wed, 16 Dec 2026 17:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442213;
	bh=+GiTsyLT+GfupUO7YKLq1cUTGfhO9reoTmAQYeuqWf0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1trsKGdC/nUhjeumojjzAkZ3IrlSkaOnwOGEz/O4ukFULXrNWmjKjc7NPwqIhSmxy
	 JvfrT2SUbki0rSu90euibG0nXnYguxG/c6/mdJm11CkBfV1IElfv2cQO86/2WZsIB+
	 w7cVjVIJe8MRRmw2oygJh7iES19KZhhN+driSyO0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.12 700/747] watchdog: da9063: Stop ping worker on system suspend
Date: Wed, 16 Dec 2026 15:52:50 +0100
Message-ID: <20261216145324.152616318@linuxfoundation.org>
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
@@ -261,6 +261,8 @@ static int da9063_wdt_probe(struct platf
 		set_bit(WDOG_HW_RUNNING, &wdd->status);
 	}
 
+	watchdog_stop_ping_on_suspend(wdd);
+
 	return devm_watchdog_register_device(dev, wdd);
 }
 
@@ -284,8 +286,15 @@ static int __maybe_unused da9063_wdt_res
 	if (!use_sw_pm)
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


