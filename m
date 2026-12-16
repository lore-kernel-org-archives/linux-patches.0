Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445603;
	b=Sd1DpoUKboSSY4fPU6XxdmOjlRsFXVJoh1VRBhepdqmfR/jk3e7MVWuoAuZMA81xFuMH
	 DLH7sf3sBdGezwCl1fFv6sKnGl0Ev8IfP+XN5RtWPuJyrTRwJcsS5Qd84j9PDc26nBu6m
	 p3QH/Q/E0+D0cOiPWvjUgbwOKqifQrt9XVJVMnyCcY59VtGG4RaGwQQc4KH4Yqxw5HHOt
	 T6crZys6MTVMpidm8AFFfqkwvDr+wpZnfY5H6QHtHkBdjkpNlOOsNqzIwgWDxIuYSj3Rr
	 DRPXVrXu9OuObmsQjltf8rb2w1lKanFZGAoU1CXdFR0BtPvMS+7U8WAFHfDUZ5meANw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445603;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4SICGPedGxNIVYi2glVxvZpe8Q6m/7V+KgM7PFT7Epo=;
	b=aAX9wq0EtJEuCOSuqG25+EeGsaVAoRB9dJedgYXBM7GmISuAxSAgGfCLlL9KugWyNjND
	 SrObTnNStBUvJ2s9c46RRfE5TNujeXu+Xwc/w6qTNbXp7w25QNuzf+UwLqln+1GnrvYLy
	 iyk2w90UXgGpj+eHX6sZIhodVgLLxQClndDLfzbghEuFIJp+4BCdNTTbx2z9NAflQhSyw
	 mqp1qXLkU7/7tIuR9ohE5zMR1qaFmhpkwcp9eKXSJbRrSw8os6m6XVRAQMPWxx4wTnsHN
	 uPgcveuOiwxT94mjXr6PYrZWCrCrVf3yp8KU1S6T41o9SAwwCBDZ4urEl/nqWhlufiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uvItHwYR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C70A0606A320;
	Wed, 16 Dec 2026 18:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uvItHwYR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AC611F00936;
	Wed, 16 Dec 2026 18:26:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445603;
	bh=4SICGPedGxNIVYi2glVxvZpe8Q6m/7V+KgM7PFT7Epo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uvItHwYRipDwtTxwnLTPH/A9zfPmMeyzSk2dgJSNTx22e7lpz3ODTvRxLBElEdkId
	 bHQcRpte836qy0UxZfRZMU7yUyIRpZAwz92LINZMWGIY9SE4aTqNpLNLO2Avak8VEK
	 prQKCmy/AqUqjj+mULbDEgFODuHGe6/RoPsmnN50=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Liu Chao <liuc63@xiaopeng.com>,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.1 519/540] watchdog: aspeed: bound the timeout before programming the reload value
Date: Wed, 16 Dec 2026 15:52:56 +0100
Message-ID: <20261216145300.536164599@linuxfoundation.org>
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
@@ -119,8 +119,9 @@ static void aspeed_wdt_enable(struct asp
 static int aspeed_wdt_start(struct watchdog_device *wdd)
 {
 	struct aspeed_wdt *wdt = to_aspeed_wdt(wdd);
+	u32 timeout = min(wdd->timeout, wdd->max_hw_heartbeat_ms / 1000);
 
-	aspeed_wdt_enable(wdt, wdd->timeout * WDT_RATE_1MHZ);
+	aspeed_wdt_enable(wdt, timeout * WDT_RATE_1MHZ);
 
 	return 0;
 }


