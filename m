Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444023;
	b=Fs3QOJbjDE9uQjBnqks2hjcwEB7wt1KCqADj7mC+NneXJgvTFYV/Zdz+dsAlh0QfIs/S
	 J5XF9g/uue283fW/ECmBDXONxfLSMiKp10hlxwuv1cbh8LkUCyYMBj0d1yD10k6HxHrFa
	 siOm1ugcg36BMP8g7FEMLkQisJQJEAs3dK3P2XkuAS9EqGjCCfhu+CfAgjcm7PbRkVKCT
	 n2dKyrez+wZPMjdyKEnbv/hlnN9Ue2ctPjOR97xS2qJYCFs51wg2hHl2FeLJOhPBHWWZ2
	 3jjrFdlc/OOSIR+vziHYfq5AUT8hv17bT5IpYpHnz8QUO8XmF9an8GMPm3WBV786saA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444023;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T76RTh3nuoj24AlWhyyhypobfuTsvnISjmrTu2qGF9M=;
	b=Eqi7d0KIEU8xPFCyZ3qGZekIolUdf41YO2MzFcXXFK3w8oDj94bZlUz3sO416HEk7Yp8
	 rj7YSu08wmnowUtIiB+QT4h/myWEfG5QeuOZtcoqjAr3h/silWTW0SyW8P6TKqBO0XOFW
	 RdTuSqE4jnKg7hMx1CShWUQDYMhzegLdKDgR2eozldQCCQPrlWlRUxpegUQ+SI/auifk6
	 83+qit6A3xbdFWm7qr5VljHBnknr8FU2aKJKSeIC9GyS0Fx3aKILiaRgWmKRvUD4x9b2B
	 zQvv51Z4TRsAP6XgzNcoID20aP29/eQbzW7VamJYchxIoXC74uMs/AGc2kag3/PJIUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bgocji6T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49FDE606A68A;
	Wed, 16 Dec 2026 18:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bgocji6T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F4D91F00936;
	Wed, 16 Dec 2026 18:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444023;
	bh=T76RTh3nuoj24AlWhyyhypobfuTsvnISjmrTu2qGF9M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bgocji6Tghh7w3mWNK+DzBjfbwQdwHey8L3WFyrf8GaOCScuQW6qntgCTiXZ/Fgtf
	 T9voCgiiRTEUwxK+Bj7FdCo+ljAKp1j4eyxcXVIe+EUING30SDHlT/R7i78fct1rBq
	 i+xwkdhQ8688+JMPUkduADDt1uLL5pjc659z3lwc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Liu Chao <liuc63@xiaopeng.com>,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 594/631] watchdog: aspeed: bound the timeout before programming the reload value
Date: Wed, 16 Dec 2026 15:52:50 +0100
Message-ID: <20261216145310.033061349@linuxfoundation.org>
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

From: Liu Chao <liuc63@xiaopeng.com>

commit 08569b1a0aff7c6b1fee91a94482099b293b136d upstream.

aspeed_wdt_start() programs the reload value of the watchdog from the
timeout in seconds:

    aspeed_wdt_enable(wdt, wdd->timeout * WDT_RATE_1MHZ);

The driver advertises max_hw_heartbeat_ms, so the core lets a timeout of up
to UINT_MAX / 1000 seconds through and expects the driver to clamp it. The
register holds 32 bits at 1MHz, which is exactly what
aspeed_wdt_set_timeout() accounts for:

    actual = min(timeout, wdd->max_hw_heartbeat_ms / 1000);

aspeed_wdt_start() does not, and a large timeout makes the multiplication
overflow so an unrelated reload value is written when the watchdog is
started.

Clamp the timeout the same way as aspeed_wdt_set_timeout() does.

Fixes: efa859f7d786 ("watchdog: Add Aspeed watchdog driver")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
Link: https://patch.msgid.link/20261211101657.1859918-1-zhugl3@xiaopeng.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/aspeed_wdt.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/watchdog/aspeed_wdt.c
+++ b/drivers/watchdog/aspeed_wdt.c
@@ -164,8 +164,9 @@ static void aspeed_wdt_enable(struct asp
 static int aspeed_wdt_start(struct watchdog_device *wdd)
 {
 	struct aspeed_wdt *wdt = to_aspeed_wdt(wdd);
+	u32 timeout = min(wdd->timeout, wdd->max_hw_heartbeat_ms / 1000);
 
-	aspeed_wdt_enable(wdt, wdd->timeout * WDT_RATE_1MHZ);
+	aspeed_wdt_enable(wdt, timeout * WDT_RATE_1MHZ);
 
 	return 0;
 }


