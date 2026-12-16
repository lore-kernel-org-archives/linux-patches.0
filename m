Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444026;
	b=ayJaiajI8ZpmMPUzKo2RFZGUscCfAvQeRoa/QxL8aZL5Mlq8RzQ9PA3JUxGL84EFTlYb
	 VNEbkwoGK21ta8MMnJhwRYr1Yv8yKZS6X0BciQNM6iS2emqR1HIHYBE1CqtAD4/k/M1eb
	 hETd2gTw7xf8KbkxNvaeDa/5VsEFlMcB3eKpDS6o9+BE+Vpa0o99Kc5EmJXHBM9vTQ1Pt
	 8p59BaiGgmFvVJcPR0i3JpCSVdTonin54G2S6M/C3aOYu75bRvrO+oHFw6Y2MKHoaIjvQ
	 p7WS8v38Fz95SMozURSbcjplJeEpm6eOl7CTaTaWNZUZqDG3TNvG7gdUkjArsyLQz/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444026;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e/LkYP6rwxC7ROuUfFV/TF/fl3G0Pwwa93vVcG+rUQI=;
	b=bzHt5j2Qg5J2LUAbklGoiIRytrHQP6RLYGg1yQp3x2Y1ftIoL/ZORZykW/BYTKtUihE/
	 hdzMCyBfI9bnY3K49G9ZI+KpLTsqbodrmD/JoYYU+b4nDAhDUoglHEe3CLjmwDGOZQjwI
	 8+DFurQEmqF2wMqqHek2Qz+SAsOGBsjNui9EqHs1Q0AQzjsUJMyFplSFX+B0hX1GvIoB/
	 Nv4jw2NGzjYsJfXfjew44LEHkv5KywwJnGy/99TBV4QQ7VdFaqDpR3Oid82YQ7Ebioywf
	 fPiSOh4eOfFfGFd8Lkb9tbT1v2spsOXK1wOV/dQkMN++oa85jY5vNXlxuL7NhW29PFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=chKsBKZy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D8CB606A321;
	Wed, 16 Dec 2026 18:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=chKsBKZy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62C061F00936;
	Wed, 16 Dec 2026 18:00:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444025;
	bh=e/LkYP6rwxC7ROuUfFV/TF/fl3G0Pwwa93vVcG+rUQI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=chKsBKZy6HdzxIU9z4DANMRJPlktvwMgDjtAEkw7v5GTujpLtGrxhFTdijbVqUAwi
	 cZM9YlPJ2+udGfJHBn+WFgHV0pMp4HONSynFTjTaPNgz6viOVp5KPMsKdBd9evEVjL
	 PP9BUWgeUTeJefEpxwUubHFTB8cRGxXasR6Dyvtg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 595/631] watchdog: da9063: Stop ping worker on system suspend
Date: Wed, 16 Dec 2026 15:52:51 +0100
Message-ID: <20261216145310.058785321@linuxfoundation.org>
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


