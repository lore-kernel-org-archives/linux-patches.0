Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916804;
	b=Lar4np18V6HuAoRE5Y1b0d3Q5GYOWYjlYBqLLUKd9TpLLyi/iwOSPC6FNTT9B0cKQzDk
	 QaBr30PlIAYZ8jacOgkQOLbPUpWJD8NClP9PlHRolrM0kRYG12YtLHXHzF0NcFKtsX6DB
	 XuKSUNtBwX8ElvE42II3hNW4V7l918Ml+4193gKP0dSbYnpWbD7cKNrT1ZFnj3EuVGZA2
	 udOPagLtbbfV/WU7h64AUPDaU9hh8YhTT4+KcqrUFREj6MSKTulzsDHy56xwXIyxX0ML8
	 HyE6dyrw+9mvrqZXb217zhhd3hG1QyL89TOB+0+umHf29ndItIWhCd87P1x8QfzK//A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916804;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Djg5uJTwDFQP25M0TJlYvJdz4tS3PvbzUUClDI6QRyA=;
	b=RWkXRP8zWOiewJmAFSUqxu5M4u7W4/aUt97KDpdt31Rau7cPvxEb5xqSAWymcyhH7XXv
	 q1df1ZZ4Cj/c+2lSJ0Q3ACL6H3ud44WyJzRgLTKFF04fqZXj9BlYpsnKsJATpg8pdD5or
	 tWlZI0VpugAPwiFhGbKzit8qa5hOq5TZvLThPfZveA/YJ7K5Yd003/KSqorw8YoQjxbMU
	 6x8YMvH4YTF6hLbmygxztiSBTTQK4Kemqf6rcdVl5vuMlhDvDCDUxvYK4sPWgDXpVaG81
	 edjqhQah5MpUYqRBc+fRnBGOwRXlowI+jc4UmBWFrj+7rDXe9NMAgsda5KAVAyF2a/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d0VVbezF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7785B606A31D;
	Thu, 10 Dec 2026 15:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d0VVbezF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C38871F00936;
	Thu, 10 Dec 2026 15:33:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916804;
	bh=Djg5uJTwDFQP25M0TJlYvJdz4tS3PvbzUUClDI6QRyA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d0VVbezFbiJRox3J1E3Hk/ULe6U+xjxf0gAEeNs3XunXcGN58MORTGlH7jNWrKOXg
	 nL/A3wSxOtofc/uXdwVdhrR9EK4rO9/5f6ZKGezx2zOueP7ECK89iOUGgDO6Mp3E/7
	 bEcnh5cvD1r/99XWbljAympEu96jfGfVIUEFqnfk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 479/502] watchdog: sbsa: Evaluate MediaTek WS0 workaround after IRQ fallback
Date: Thu, 10 Dec 2026 14:40:27 +0100
Message-ID: <20261210134035.815659456@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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


