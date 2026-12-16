Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445606;
	b=3bM3Ap2oMpiCrIn9z9Zi7fWTPSpuzRRIH1bw2TopkOVgJgVp5tLwe6exb11VdQ/T+BpE
	 2qHqHIdGQqGoVoYsfrfdBv9KQ1xXqGly1kfK0ZW8UgXnQDjqohUtz+h8SjLebUYA0k7GO
	 34cOD2dp08HIehkp6GIdKSQUUKZo7Sd4akxCKqJe8ApzF+qm3szZC6SFZIhsvbWLeQ5iO
	 p1mUbn5WpqDKemIP0W1rD6Zw/xMMoyhDpZyTSbbDXYCEAcpozzqhc8IIm6CHjQ77yJGs2
	 SH+HaFWHBsIMzEQCECL7lfHCy084JNxd7wP4xhV17bux0VLvOiXT1Wp2/SH2+B3UuFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445606;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=92/IUlpqx99phyBNLhhzEwpLu5l/MKt7FD09a+ZWNiY=;
	b=VG5j3DWyxuPkZP+jI9fDv4ioG9ND/bkrNnsnaSGw5XdPiARz3ZdrVr9+uKscn9PG/WrI
	 CTELtk9q/hQ146czQ84JDQgrpBZDDwlyAj12CzSZz3uwkTV7ciBwtjrHZITmzroAeGILH
	 phJJskf5Qi5iJ2tt7v/hLojSbQJbk7Vdy0Uhw+QZm0YtSXJq0JIf1UK+A2C8FsAM/3Bqx
	 iqlD0EfOQLeHdP3KXuKgCAW1sJNTPq3/41cIF99gtjHgWF/FhQBVGKB7AJzChWDCFUt8A
	 CFjmNjYXLTeR1fRjuVGMfpxterSB9W8pZJjvaTe/1ZqxJECbM7nY9cz6kcQkcok2c9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BDcbKlig;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DA2606A320;
	Wed, 16 Dec 2026 18:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BDcbKlig
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF9961F00936;
	Wed, 16 Dec 2026 18:26:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445606;
	bh=92/IUlpqx99phyBNLhhzEwpLu5l/MKt7FD09a+ZWNiY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BDcbKligmJHaCn5p9xABroM3W0s9Me1JLs6YFtJ+gtaJa2YWU3n+tOD2G+d9cid4T
	 dGAmDIJbRdcgLwg9o+cCA/+AMyopUkgsO2/3z34GRYQlcrqwJgPqocM9J9K86++Fxt
	 1RcrUQZJBcrtTMNypa587JRKSrVTNRKLsUmH0n7A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.1 520/540] watchdog: da9063: Stop ping worker on system suspend
Date: Wed, 16 Dec 2026 15:52:57 +0100
Message-ID: <20261216145300.560786790@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -252,6 +252,8 @@ static int da9063_wdt_probe(struct platf
 		set_bit(WDOG_HW_RUNNING, &wdd->status);
 	}
 
+	watchdog_stop_ping_on_suspend(wdd);
+
 	return devm_watchdog_register_device(dev, wdd);
 }
 
@@ -275,8 +277,15 @@ static int __maybe_unused da9063_wdt_res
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


