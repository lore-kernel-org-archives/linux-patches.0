Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444020;
	b=VQEAvC1v5sLeuivwPkizngyPDmAzemB7ptMZlCzPSCVWRu7bZa2fFDkFrBoyKymo8ERR
	 bJxa25NaU0bpHr3w68A2vaQ73FpQjLWL5qbAKZC3f6ejnnHfw9wXo0JVP68IdfYaXvhey
	 QeilPN57JMCNNiu/ifzeLt+lpBBoFRlCeHUymFCxBwQKrqLcEVsxXu/x7j/+1mltvlve+
	 44z7ZF5iMgSGh8HNiYwIQ21lnRp4bOq8O1tKUg0j47C67MjVJVweOaudW9ztDHaP1P2DR
	 mCqOrNDt7YwRbfsEEskutye+JelpS3tgjFFuGHr3KVsBk81CQ0LMA5uewF1EuEkN3IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444020;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sGHRu2NtAmQSbMYdkSJhZaMISMVbu3NXyS1EnCmumkQ=;
	b=SyTq6kUkdHS942d8rSUKGUomS66J3CINap9sVx2eNhL+V/jTiQ14YOY8Wr8M26Mp5zEX
	 S/2vDKXnld3Umz0KvGoiAqTUxp5N/y91HgXEKRqoWUW4qo01WoKVAIZVv82hQ+8i6rVpO
	 /duHnsEQfsCw53GLoFOt0PkTvKr45LYsiTGQZoLxRLST62ISlHY5/ykOn/jziT0B7NUfL
	 YFKidG4EC1IQt+UD1YoMEAv6EsIeZZorKCKCvRvJwrAJ8ROU+l+1WnaeGM4cTHDHs05aj
	 6JINFyNufsQOX0t8Uw2Dm/oRI6oK2qUjMn7NEbrvn7ddGqYbNvbryibX5fuodupFeBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dCGtwfRi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 850EE606A337;
	Wed, 16 Dec 2026 18:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dCGtwfRi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D83361F01562;
	Wed, 16 Dec 2026 18:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444020;
	bh=sGHRu2NtAmQSbMYdkSJhZaMISMVbu3NXyS1EnCmumkQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dCGtwfRih4R9nh7RskDVREqCzkP8FuD07Y121ocojKfi+nNwTiOu1/2sJrA785R5i
	 BBqXkuUZc6TmgHXDXJxWlMWmy4MhaYWeJaDZIAKx/Khh3MTqzPYrzLPlxYRpcWGvD8
	 A2DAGznE/5dvfPr2tlBlLODLCvLOHt7sRfqinxRQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Liu Chao <liuc63@xiaopeng.com>,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 593/631] watchdog: aspeed: bound the pretimeout before scaling it
Date: Wed, 16 Dec 2026 15:52:49 +0100
Message-ID: <20261216145310.004433720@linuxfoundation.org>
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

commit 62d7bde5363b4b7c0b4a1284662e3a4324c453f6 upstream.

The driver stores the pretimeout of the watchdog in a 32 bit register
field as a number of 1MHz ticks:

    u32 actual = pretimeout * WDT_RATE_1MHZ;

The pretimeout comes from user space, and the core only checks that it
stays below the timeout of the watchdog. The timeout itself may be as
large as UINT_MAX / 1000 seconds, because the driver advertises
max_hw_heartbeat_ms. Multiplying such a value by 1000000 overflows the 32
bit type, and the truncated value is programmed into the hardware.

Bound the pretimeout by the maximum that can be scaled without
overflowing, the same way aspeed_wdt_set_timeout() bounds the timeout.

Fixes: efa859f7d786 ("watchdog: Add Aspeed watchdog driver")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
Link: https://patch.msgid.link/20261211101656.1859897-1-zhugl3@xiaopeng.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/aspeed_wdt.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/drivers/watchdog/aspeed_wdt.c
+++ b/drivers/watchdog/aspeed_wdt.c
@@ -209,10 +209,14 @@ static int aspeed_wdt_set_pretimeout(str
 				     unsigned int pretimeout)
 {
 	struct aspeed_wdt *wdt = to_aspeed_wdt(wdd);
-	u32 actual = pretimeout * WDT_RATE_1MHZ;
+	u32 actual;
 	u32 s = wdt->cfg->irq_shift;
 	u32 m = wdt->cfg->irq_mask;
 
+	if (pretimeout > wdd->max_hw_heartbeat_ms / 1000)
+		pretimeout = wdd->max_hw_heartbeat_ms / 1000;
+
+	actual = pretimeout * WDT_RATE_1MHZ;
 	wdd->pretimeout = pretimeout;
 	wdt->ctrl &= ~m;
 	if (pretimeout)


