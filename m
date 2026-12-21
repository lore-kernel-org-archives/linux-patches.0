Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869342;
	b=JVKyqS0MkOo+8vj/y0M3UEU0hTcRcBlzkAVfbtEhSMVBaVwACy1+qfoZoBMyOojlsZxa
	 iyC7l4h/Espw66fFNJ7cz/2CzqIeh07V9+2OuZ/r+Y+SuJLNa21PlwYG7Nn05jQgjXnEZ
	 k8VAdE2cCU7E4lddcWfA26LqpdyGS8owf2ydo6xQUQc3n5iqI309sFbXkY+qZ+DsJeGFR
	 CQXSNqgcSh+ob8V2NEwq8UPORIEtqQsM7fbdo/eDyoInfGUVaQEW5zIh7lG+dncQoDslg
	 ry0oPiW8qTPCeT++89YDTDPqx5iFrHoaoJkams1gzqh945Q3Fi4OP53CWFUILq9VZ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869342;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TQ2imCJGjp2J9BSd7FQY4BbdUuVkv19nZosVANt1ddg=;
	b=Ydc0T6hRpEvR+X4bo8DAW9wKi0+xB7tRMyyYGrEgxTc4fKsdHG0rDTm42xyGcnplfqVA
	 oj641AiO0L5devQ1Nv5nBMbvD9F7i25OjJIxQ4bm5veaZNdpjVTrRRyY+O4BeajmrL7sT
	 72IrOHi//mtloSa5dFJ5JiAbgkaFX9Tu+Vz0GL6nkIBj+cgXq5yGO2wKzTPNn9MS+MMoH
	 kDkT6tbnR4fgTH1cXDGaS7HeSskC+RFP3cODshHMiQg98fA8185X4dBtc/FUnPAVETUNS
	 6i7n3qF20VGcEy40S+RIEi7ZRH8en2b54HGx2u3wYW6/DuVptKJ9tduKXJZKsBm+4Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=glQoP6LG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A2A606A31A;
	Mon, 21 Dec 2026 16:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=glQoP6LG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54D231F000D9;
	Mon, 21 Dec 2026 16:09:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869342;
	bh=TQ2imCJGjp2J9BSd7FQY4BbdUuVkv19nZosVANt1ddg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=glQoP6LG78bNF8m8Ybw1n403Cwkeuqm9kx84aFc7ii1CGBxdy9oa6l3DZHnont46l
	 kf1ZC0HwT3SLOQw+te737UwLXDZ8OEPSgz6q7vZPP3aM29RpHtbG1Mp5np0MquoVe1
	 SZO8AGPqRARGncULkjYd12CIhXaWWopL9rkC2Or8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Petr Pavlu <petr.pavlu@suse.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 356/359] watchdog: Replace __MODULE_STRING() with __stringify()
Date: Mon, 21 Dec 2026 16:54:16 +0100
Message-ID: <20261221155114.291962018@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Petr Pavlu <petr.pavlu@suse.com>

[ Upstream commit b152ca999c5f11fefdd156a1182e022fa22ebed3 ]

__MODULE_STRING() has been an alias for __stringify() since "[PATCH]
MODULE_PARM support for older modules" [1] in 2002-12. That change also
moved it to the graveyard section at the end of linux/module.h

Replace the remaining uses of __MODULE_STRING() with __stringify() in
preparation for its removal.

Link: https://git.kernel.org/tglx/history/c/136839a1b4 [1]
Signed-off-by: Petr Pavlu <petr.pavlu@suse.com>
Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Link: https://patch.msgid.link/20260922-module-string-v1-1-c18766690185@suse.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>

Use __stringify() directly for the Orion watchdog's nowayout default.
__MODULE_STRING() is an alias, so the parameter description stays the
same. Limit the conversion to Orion, where the pretimeout fix expects
the stringify header.

Include Igor Velkov's change to load TIMER1 in armada370_start() when
a pretimeout interrupt is available. This path already enables TIMER1
but can start it with a stale count. Loading it as armada375_start()
does gives the subsequent fix the same sequence to replace in both
start paths.

Stable-dep-of: bfa3d0ae0244 ("watchdog: orion: arm the pretimeout timer only when a pretimeout is set")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/orion_wdt.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -22,6 +22,7 @@
 #include <linux/err.h>
 #include <linux/of.h>
 #include <linux/of_device.h>
+#include <linux/stringify.h>
 
 /* RSTOUT mask register physical address for Orion5x, Kirkwood and Dove */
 #define ORION_RSTOUT_MASK_OFFSET	0x20108
@@ -246,6 +247,9 @@ static int armada370_start(struct watchd
 	/* Set watchdog duration */
 	writel(dev->clk_rate * wdt_dev->timeout,
 	       dev->reg + dev->data->wdt_counter_offset);
+	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
+		writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
+		       dev->reg + TIMER1_VAL_OFF);
 
 	/* Clear the watchdog expiration bit */
 	atomic_io_modify(dev->reg + TIMER_A370_STATUS, WDT_A370_EXPIRED, 0);
@@ -720,7 +724,7 @@ MODULE_PARM_DESC(heartbeat, "Initial wat
 
 module_param(nowayout, bool, 0);
 MODULE_PARM_DESC(nowayout, "Watchdog cannot be stopped once started (default="
-				__MODULE_STRING(WATCHDOG_NOWAYOUT) ")");
+				__stringify(WATCHDOG_NOWAYOUT) ")");
 
 MODULE_LICENSE("GPL v2");
 MODULE_ALIAS("platform:orion_wdt");


