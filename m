Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915370;
	b=YzMbF+TQYliN2mA2GXE1vxVp+Jjh/5mBxc6rbmeXQFPIzCRVoH4IlXRlud2vWNSZ16Pp
	 ttRo5pW4l/ZrqNtGv7RMYSqSUHWOxjGi0fVgYwvYWP2UnbAqb3b5LQwyknpORYCe5gmWc
	 bMDRBAEjr74ZIkJpKk9XvykGtHJXa9aWQtGv/LZevG3AjxEa9Q+SW8Ru0xd8NpCOoW0Ng
	 0iaN0iNiFOFoN03n5ZG5zuoiywy5Pk8ywWcP5cPsuVKYGDrVlxo6v282ES5gGcAPnlQWZ
	 NwpEULUqFVD+bPJcGAq+isPZ7mDH/cp2BfsemjJs5qwtwGctsQLLOiXhhzfrUeqrMiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915370;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uepTFW1dY5Pr8jFC21hYaJ4kPcNoUAfK2ZvAYOgyLOY=;
	b=ejhIt9HV7d4XT4F0LbCjXzJ5Kz75RAztLIawJQysjx0M/xxSGyhcIfjc7RFt83BXv1ct
	 jcq0yVDAK26rMjHTfO1Qubsx8BQrWOYAs0Vdvm34aMwNCSPIJRgGosp5gl6pEfM9iC6yS
	 7wWR0VJX8ozZUgK3l1lWyR2h4n7t/5AzrLfn8mrA+g2G+cYehhuxgcg6DOr6DwUYj0o+3
	 SiyD9oOyTBE/15RJya/IOVwm393cqpcLcymOoJY7V87ZjXAJKBKs1wGg4DgmIFQgU0PAS
	 kQZ2KEL/qVQXLvZtqhHyFIOyLQhTbuvSDUAge9IaPek3MSJ/9PXKSswpaqHLpIjNvrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=116FzUjp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA2C606A325;
	Thu, 10 Dec 2026 15:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=116FzUjp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A08EA1F0092B;
	Thu, 10 Dec 2026 15:09:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915370;
	bh=uepTFW1dY5Pr8jFC21hYaJ4kPcNoUAfK2ZvAYOgyLOY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=116FzUjpokb5drTnnyP/q0X84AukTbwSghJqpIUiXCCgrcamlRGdyCOCGvCQGyFSm
	 f/PFN0XiK3Ea1bFLRVLxPgT7N0Rpj64wgchbmL+93KlMhtdp8lKTnThXXSux3aN9DS
	 9mqsz1aIGme9xk+Y+7xP9Qt0D90T/K5asnyEyVCU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.12 562/592] watchdog: sbsa: Evaluate MediaTek WS0 workaround after IRQ fallback
Date: Thu, 10 Dec 2026 14:40:33 +0100
Message-ID: <20261210134046.400667300@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

commit f4bad0cee5aeeff5bfc515d8973d06279d050a82 upstream.

sbsa_gwdt_probe() calls sbsa_gwdt_get_version() and applies the
MediaTek WS0 race workaround before attempting to request the WS0
interrupt.  If platform_get_irq() or devm_request_irq() fails and the
driver falls back to single-stage mode (action = 0), neither
need_ws0_race_workaround nor wdd->min_timeout is updated, leaving
MediaTek rev 0 hardware without the workaround.

Move sbsa_gwdt_get_version(), max_hw_heartbeat_ms initialisation, and the
need_ws0_race_workaround check after the IRQ setup block.

Fixes: 48defdf6b083 ("watchdog: sbsa: Adjust keepalive timeout to avoid MediaTek WS0 race condition")
Closes: https://sashiko.dev/#/bug/linux-01e7e345-bbe4-47e2-a2be-00d65eb15869
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261203173039.1142495-5-lee@kernel.org
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/sbsa_gwdt.c |   30 ++++++++++++++++--------------
 1 file changed, 16 insertions(+), 14 deletions(-)

--- a/drivers/watchdog/sbsa_gwdt.c
+++ b/drivers/watchdog/sbsa_gwdt.c
@@ -328,20 +328,6 @@ static int sbsa_gwdt_probe(struct platfo
 	wdd->timeout = DEFAULT_TIMEOUT;
 	watchdog_set_drvdata(wdd, gwdt);
 	watchdog_set_nowayout(wdd, nowayout);
-	sbsa_gwdt_get_version(wdd);
-	if (gwdt->version == 0)
-		wdd->max_hw_heartbeat_ms = U32_MAX / gwdt->clk * 1000;
-	else
-		wdd->max_hw_heartbeat_ms = GENMASK_ULL(47, 0) / gwdt->clk * 1000;
-
-	if (gwdt->need_ws0_race_workaround) {
-		/*
-		 * A timeout of 3 seconds means that WOR will be set to 1.5
-		 * seconds and the heartbeat will be scheduled every 2.5
-		 * seconds.
-		 */
-		wdd->min_timeout = 3;
-	}
 
 	status = readl(cf_base + SBSA_GWDT_WCS);
 	if (status & SBSA_GWDT_WCS_WS1) {
@@ -372,6 +358,22 @@ static int sbsa_gwdt_probe(struct platfo
 		if (!action)
 			dev_warn(dev, "falling back to single stage mode.\n");
 	}
+
+	sbsa_gwdt_get_version(wdd);
+	if (gwdt->version == 0)
+		wdd->max_hw_heartbeat_ms = U32_MAX / gwdt->clk * 1000;
+	else
+		wdd->max_hw_heartbeat_ms = GENMASK_ULL(47, 0) / gwdt->clk * 1000;
+
+	if (gwdt->need_ws0_race_workaround) {
+		/*
+		 * A timeout of 3 seconds means that WOR will be set to 1.5
+		 * seconds and the heartbeat will be scheduled every 2.5
+		 * seconds.
+		 */
+		wdd->min_timeout = 3;
+	}
+
 	/*
 	 * In the single stage mode, The first signal (WS0) is ignored,
 	 * the timeout is (WOR * 2), so the maximum timeout should be doubled.


