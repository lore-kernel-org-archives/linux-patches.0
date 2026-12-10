Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910946;
	b=ox8wvDXTUsNA4o/Fe7sqHkMcxamAB6cN9616nASMh+LlHN5MjEzOD0RKSkysiT3EwLLo
	 SPYKbBK94kolgjbAXfNwTOREKzc+RA5zhismgcY50IMo2mvUv1cM6DsumHzkp3sH4Izun
	 Rktw9Nd1Ld71cagMla07+Fo5FZIP/hQBxyiAya3eDAz+M90ViLSUXjJFZATwCq7cKSAFD
	 FPxw2ix3BVsEzPnBku+WnbXpm3OHmeRlramA+JC2JguA7kVi01rzDunIYKPesAlRIiV8M
	 lqC9lbDHkGJA1hyEm7yp2ltc1XRPsFkVBGUv1YOJMwaQmVKmC8pXmAbaT1YoYIclZ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910946;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6QglxfCj6ou4T4Z/SgN/W9luBX/XWLD7buGkDs6X4Is=;
	b=JtUDKjswfOYRb0uf1aTTBzxYkDW7ke0H5+A0CC1cdCi5m+wD40YJ6yG7ZpkPrwaEySsd
	 Z+HiWHNBjd+YpK+Hp9aJJ6sTeu+4VAnPj1CKGe5H/tKvTUcMJcRcON70kYQTNfXDjmaRs
	 0YHnE4tSmDACqnCMc7KRswnieBxkJyi+sumStq+ZPWQ58yB7Qz2739DFcvDNa6J4ZTf1P
	 Gl5JDuFyeDdIwWlibW02WDpi/qElIzJ+SDGkOhx+mNrhvKud1ZPL0E6ZQ/zu5wDZAuJWS
	 IP4PYvgRx409fzuAeW+tHErYQGYAK0RmbrbEGz60LO6xFPEAJ9R3KHFT9t5JCnM8J+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TrLc0uts;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7770606A31A;
	Thu, 10 Dec 2026 13:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TrLc0uts
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 020D81F0092B;
	Thu, 10 Dec 2026 13:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910946;
	bh=6QglxfCj6ou4T4Z/SgN/W9luBX/XWLD7buGkDs6X4Is=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TrLc0utsKhPPT4B8bqJ1fv6ctabzuVG2YMIhVmKmK5jxwgzT4IgTvY0EiJpHXyQKf
	 PfninKIbeShzi9TPsydQpFv3UyGEf56bTdcmApPMTpi7sHMu2hdW1YpcUAoqAiBjjH
	 pCNulpaC/8xI4XNPRWin7vjB7ngmJ3SmCYTjdTKE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 294/509] watchdog: meson_gxbb_wdt: Set .owner = THIS_MODULE in watchdog_ops
Date: Thu, 10 Dec 2026 14:37:21 +0100
Message-ID: <20261210134031.146347011@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Ian Rogers <irogers@google.com>

[ Upstream commit 0e4eff5bace439028089f7b81ba9b59cc86a5b78 ]

watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
watchdog driver module from being unloaded while /dev/watchdog is open,
and watchdog_release() calls module_put(wdd->ops->owner). Because
try_module_get(NULL) succeeds without incrementing any module reference
count, omitting .owner = THIS_MODULE allows the module to be unloaded
while the watchdog character device is open.

Set .owner = THIS_MODULE in meson_gxbb_wdt_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: 683fa50f0e18 ("watchdog: Add Meson GXBB Watchdog Driver")
Signed-off-by: Ian Rogers <irogers@google.com>
Link: https://patch.msgid.link/20261130225410.98349-6-irogers@google.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/meson_gxbb_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/meson_gxbb_wdt.c b/drivers/watchdog/meson_gxbb_wdt.c
index a48622d11ad72..6dd36a2886992 100644
--- a/drivers/watchdog/meson_gxbb_wdt.c
+++ b/drivers/watchdog/meson_gxbb_wdt.c
@@ -107,6 +107,7 @@ static unsigned int meson_gxbb_wdt_get_timeleft(struct watchdog_device *wdt_dev)
 }
 
 static const struct watchdog_ops meson_gxbb_wdt_ops = {
+	.owner = THIS_MODULE,
 	.start = meson_gxbb_wdt_start,
 	.stop = meson_gxbb_wdt_stop,
 	.ping = meson_gxbb_wdt_ping,
-- 
2.53.0



