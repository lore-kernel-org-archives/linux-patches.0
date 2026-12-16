Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439753;
	b=boEJjLnXQoV/hSiOhxpeiJfN3XJu0fiuJeSx82m7pQEE5kE5/C2IVLiu75BAL4ZGLq8k
	 IJW1pKeyAwHXeOx8KeyzXX7c7pDTNTOCPpNlY7fuZEDak2r7qRvnBojWxIAR1wUnhCoI/
	 1ZGks74Sx1VaT/tC9f8fssjG7GtZa121f8bamD2EYU/MEKLad8PIH//AE9o94cQyiOTTD
	 MlhZA9pK7SImuKzDm3c4xb8v1utWJalOswNoB7lCCKaBTQpQK6mRklsyO4ALvAAnNjLVu
	 Ze1ewq1Lf0X+XCSpnxWw1bOKtw4FEeaAoqqjDzm6SzDaZhXnp4kS127PxdLTntYlFag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439753;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qyti1t+IhABOJYzWfCTOvHEhP/zD+pn8OC74FDpoF7E=;
	b=yuG1OJ/UP44nkZ9qvibYHplYUKkh45BP2Jk1CPSTU9v1LCnUGNHjdRx7Ri/rwdV7jW/s
	 gQHHTzXz8X3vffflvfSHFjV2HVOjrBOYHIV9qU8Ijk+d5cZEyc5Lh4tDxTVXUZEx9zHUH
	 miJCZ6VgSyLDopvZs4xB+arOiOQ4x4JxWgX76y7n7oVxjftANkKc9JGvx62mpctUBB2Dw
	 1+NGKMWBaTIFygJWiDerVACR6KbkG/TyE1RIPZDTBorkrtLph3GH/yAwQrIz/gILiL9Ei
	 yOW9oyc5p9m6j9A6j2W6CNSMyXQQ37HrzSpN+7bk/EWqRjMfyQ0dLxpbA8u6AR+Z/KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xZ9Hq8e5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C016606A31D;
	Wed, 16 Dec 2026 16:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xZ9Hq8e5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5970D1F00936;
	Wed, 16 Dec 2026 16:49:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439752;
	bh=qyti1t+IhABOJYzWfCTOvHEhP/zD+pn8OC74FDpoF7E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xZ9Hq8e5QM3M3NbLFFLiAo7IdkS2BZ7T3eZXzS0hZv/OgBt/mjPboPzpwkjHBG10I
	 Q+UY9mrFhRwV2FRi0HRcH7NpnVt7jGn9sJ5SVVO6oIwC8YhGlQSbD4RcLFqxRJvVsr
	 neqVVh7VM80GK6sQADSJwVrtqTYzXODqzFOkkv5k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Liu Chao <liuc63@xiaopeng.com>,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 810/986] watchdog: aspeed: bound the timeout before programming the reload value
Date: Wed, 16 Dec 2026 15:51:09 +0100
Message-ID: <20261216145348.336013059@linuxfoundation.org>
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


