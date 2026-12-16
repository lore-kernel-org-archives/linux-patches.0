Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439756;
	b=uV6FyKX+ccwzr7efw1JdvwHbVetsHNDY/uYe5zylPuXhD6nzM4T7cvNT9ENiJV9awEXX
	 Zq7RD/Y47aT479nl+QXaEd4Ft1n1m7aDJF7nAiJ0+Bann/1SJdG8oq2IgMdmz7ZCQJa5p
	 uJPLdC2pOx1qzGDdzKqBjmBbQ381umlMAqapmLYQuOjGbB5ioSRShhy8x3Yeo5FBdhnis
	 +2lzG7GjcmY8phyxOkbgZZppC1Rd1jBP4eq/GVFh4nz3XqxZfY3OepPXcJNgtX5bnqJ+Q
	 SZmstuDchPLn3B2c1v0P0YuhTtnx573Du0CWvQ31vD4l1WMvAlRlRK0PGpl9Bdec+mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439756;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wavqj3+Erlo0WHe/9k2+1tWQAig7eEfOBEAqF7BZgZA=;
	b=umJT9ch2becw7Wf1HZ91n2zoX5D+UGhN1DS3s56BCYRoWN8Rjf8c/q93bbLRr0+RPaSW
	 a4RuD8Faths8LxTGz+72XiqyvVphmmjWpM6i3W0tjI6+gULiAv7tnyadvPWNwdHAIl4+R
	 YrnJcPt/cnCF+jxrsSVif/XVv3Y198qDYFddwuk1ibdudLl1F6Y4tqtpEnaZZVZ5r1Xhf
	 R3drFcSIAGFPyLNoNdQ/2gRw9teDJX4uDje/tPCea6g8dOpSEh794M5LSmdjOJlj3hnO1
	 AXrgq4hfIczgYex9Yr1XoRbt0H3U7RQlHLVvbzPm7aIYZTAgw1djo35MVCt3vt67DxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QnQtFLr9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44223606A31D;
	Wed, 16 Dec 2026 16:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QnQtFLr9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46A691F00936;
	Wed, 16 Dec 2026 16:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439755;
	bh=Wavqj3+Erlo0WHe/9k2+1tWQAig7eEfOBEAqF7BZgZA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QnQtFLr9SF44mf7dnn68DQM7UlN1h+af8p36bKLrz21RElk3+S855ws+0yFRbgCdQ
	 ibQXTyWd2iDo/bbip5LHIa5vHifX74Os+4QOFPKBYORzLJUbeDLZRd3btMu6RxXs7O
	 mGGp+hPZ1gTfTbgCcNYYwYaP9J8V0Ec61jmtE8fU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 811/986] watchdog: da9063: Stop ping worker on system suspend
Date: Wed, 16 Dec 2026 15:51:10 +0100
Message-ID: <20261216145348.359059850@linuxfoundation.org>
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


