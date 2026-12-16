Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442208;
	b=GdOy0koqKoQfCU1wIkBJpJlWkFYgGKRCwhlkLheRch+RKD8Bt0pK+Gc/21XMDPzN5r9k
	 7k/QhO/b/lAPenPjGxhLtW/8QUpt85u+97+04x20ml8z9XekR8p+Xif49bbKRz23xPllI
	 U6/EI/0+VgSlSVIM6ljwFZADH/WHq4VrGGQS66yUE4j19Xd9jk9N36z0HRd9CywA901hs
	 oD5QhNC9H/AUaHDTGa3pt6thNZuWbh8vhtUcWIRHX4Z9sAmWNA0duGmkS3uASRU05GL7i
	 T8cdA8aaySxfqr3QXgWZDFlEgqY2wdewx4fJoQIQuT+rC7vILGQkM5OrJbP50jLkGBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442208;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n29gtR5LUnBg/s42xeVbBMpsBpfUNJNDymbfbauXAnM=;
	b=gawfHfaDKAwfNl3vMmIQJi4Nmc26lL7DXpZpBMPf35DrmRHQICplYBwYw7/VosqR636R
	 dCufiz+/jV+5yT3fPBQBIWxItMLnoDhlKzVdjeit/izRrlGMkdHDkFU0R8q01FZ38DdXW
	 8LSnZSqaTrJFgaNE1YfX+3ORF1umz7Uy3tI3UGmMrcQOvTV63vL4pp+TR7XX+iRpETxlb
	 lRkOvUCAlCM9D3lUC9tETz2nlHvINjwQ27fy0HIfQdwv+CeCKa8XL5Gcuo97M4RbXAuGC
	 l/OaHbTF+E7PAm1dT3/G9AyQBnJ7G0Mv4wRTLHYACJrY5UrHp9BiNiVYDbXEVvSlerg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fRbgFO3J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8447E606A322;
	Wed, 16 Dec 2026 17:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fRbgFO3J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EEAE1F00936;
	Wed, 16 Dec 2026 17:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442208;
	bh=n29gtR5LUnBg/s42xeVbBMpsBpfUNJNDymbfbauXAnM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fRbgFO3JcKIK7kB6lKEycEysk2G5PHApwVxnJhB85Q/jAHLWdNvus4jjR/akyZ9P8
	 CvfNK3AZMJX3TW2uDWuTxBVFbyv4djsIMeZ/YCAe2Drj8yjBdeXl5Mt7pP5PtMkK5A
	 QlF9sttEzO+Ngc+bj5AvPr7qX6gySbZUPwAfim/s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Liu Chao <liuc63@xiaopeng.com>,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.12 699/747] watchdog: aspeed: bound the timeout before programming the reload value
Date: Wed, 16 Dec 2026 15:52:49 +0100
Message-ID: <20261216145324.128647905@linuxfoundation.org>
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
@@ -166,8 +166,9 @@ static void aspeed_wdt_enable(struct asp
 static int aspeed_wdt_start(struct watchdog_device *wdd)
 {
 	struct aspeed_wdt *wdt = to_aspeed_wdt(wdd);
+	u32 timeout = min(wdd->timeout, wdd->max_hw_heartbeat_ms / 1000);
 
-	aspeed_wdt_enable(wdt, wdd->timeout * WDT_RATE_1MHZ);
+	aspeed_wdt_enable(wdt, timeout * WDT_RATE_1MHZ);
 
 	return 0;
 }


