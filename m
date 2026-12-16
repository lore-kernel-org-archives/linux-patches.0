Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442205;
	b=TEBvF+1mWyiSd66AfL+ATFlEDzjsWaoInRC23iJoGl/hQk4PCtR4a3ck0SbLvRaDD189
	 n8uCz6UlQvUfzgCgjINdcS9smauVF/zaaNRgybOVX09kfe0ymMj5s8yZYBUgpmm0IKYL1
	 WceT4AfvLeYua0a2w9kTgSmK7YXRSOzxVUE/15kll8UmkLNWvqANU7eV6ma2k55zaTGdr
	 WP+xJLtssOKiF4RMOP6o+N3YpNBlAkNVhXOckkSKVdy3BnQ+ug+vVQy4EcxbdlGLjoV26
	 1La5cB+kPbqlYTp1/Z+sBX0yhRIsBbNP6mG6gjuwOoq2cHs+pe/2hI62Lm3YyWfB1Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442205;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/kPikyP2CFJzuuUivRhvJZMNagFKWNStlXt4pDLZ0Xk=;
	b=C/8/P7kMSpnwzoF+0xqocOK1AoX9fJ+5hS9jt0yOoSCJK42CYb6FMR2YG/Oylg1ryUY2
	 0UAEUrt9dElh0IRq7B/3lGIHHRZxisbA/oICrbW9sgk2+gDB7HgFuWVRzTUPHLGh/isso
	 iq4vgqoJZPzsc0yHRAHRtxBAHnVCwSRT7zaQjmEklQk/ioXFolQMbGVNffE48JZhXzzYE
	 mZH3uhrL88Wf+L0sbU0AS/arf+91kd83OrcyZVyBd8lbnpHOp4ZyGnY2Q4jkhTyFwtKjd
	 5BlUBvHqhUja1gd8P8+sPTxKqeoB5vMGZGzY8Avm/VRG6MiFIM+seMcB8zFMYXJ+Xzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zDtaCm35;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BEDC606A324;
	Wed, 16 Dec 2026 17:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zDtaCm35
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9DFA1F01562;
	Wed, 16 Dec 2026 17:30:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442205;
	bh=/kPikyP2CFJzuuUivRhvJZMNagFKWNStlXt4pDLZ0Xk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zDtaCm35JgiYKS17pa9yq7hNs1hzuKcLTvyW1vxH/aZjgIYgiBsFKQhFa8QJi75o8
	 sCpLiFBEI6zav+PetxygQm9n5KBeRp8I+3CX6cQT7C9HdBopz7KJ5zd/gbHmmwgH57
	 C0HhHdhgFwyYhlrjVOPeqP6NMvl5XdOYI61wHS1c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Liu Chao <liuc63@xiaopeng.com>,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.12 698/747] watchdog: aspeed: bound the pretimeout before scaling it
Date: Wed, 16 Dec 2026 15:52:48 +0100
Message-ID: <20261216145324.105548525@linuxfoundation.org>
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
@@ -211,10 +211,14 @@ static int aspeed_wdt_set_pretimeout(str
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


