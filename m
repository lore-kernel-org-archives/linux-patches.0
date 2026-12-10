Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917270;
	b=OuswMSys/JE1UIgQutxJ0jf4QUj5ZPFWcWgzRJadsFg6JGlpNo7jTsbYQW8kGqTrzirZ
	 Pce9StuxILl6zMJWCXBTyx5MV02KwEwcKAbQARMi8UtQFWrP0Jy8tJimNJoRQaCE35QH8
	 R2wpAK44u6Vl0O029xtLanel8ioK6blxxhDkd4vtIonfJJfeVSKVYodGE0w4BSmGN7wVr
	 wZOt3xfc+VLTUNbgCA+zkM13DIvcVtBg3zI1kMivgS5mbXlDIM6fvlylb2QRdZLTzTcYU
	 XnU0ciW7T5DgrQFqChDSvPQ70a12CmOAeZMtICNqUTM5Mp9dmEbWPUeCGtaSwNm9c2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917270;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9iUD3vUIFhBGqUnn29py3XBc4KjRY1P/jW8q8axkkp8=;
	b=g+Qb4A7B9mnR4DR3hdfFJusK87tnF4xmJSvg4pEZ0eSwtPVaJUzdsQPQXW2X4jX3VpLZ
	 Ght7OOkbyO27p2guwmjeTPg5OB2Nc1eSmDUr6yfgJqLQA0WPZLidIOoj142Ej/naHUi3/
	 Z0IsbLkkc56vDfsrgRMk6Ksv6k1TQp/Da7yunBEo9ke87KW3/zs2/L8GP2HT/ZG0JRYgq
	 1ZnYuffr+2USfdVtBS/DDTl+1cGW3kXMbZS3s1a7oymHBCbd47vxPIsruiCUtq21/xtil
	 EFa1uPDSUvvS6aRnDh8CT7EoYnE0XzQB7FrZYbm2WCrmhOJ0frcnXqU23IvUM5Z+r3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tnujN89f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFBF606A32D;
	Thu, 10 Dec 2026 15:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tnujN89f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89E781F00A07;
	Thu, 10 Dec 2026 15:41:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917270;
	bh=9iUD3vUIFhBGqUnn29py3XBc4KjRY1P/jW8q8axkkp8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tnujN89f6uNLW+ajdwrfza5BHUerwlq239eXHEYqeUDEDwfQsIKFQnn016JZb/XZL
	 Qtj6yjcX/aR7jCEf2gFoVl4dWfpVS/UprRlsbVNU0yHgDwg4CgV2vAuFESkymkHuSn
	 DsiwUeIgj4PSV4j8Uoa8QeWv4VDIUiR3En9zX9vc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 170/443] watchdog: meson_gxbb_wdt: Set .owner = THIS_MODULE in watchdog_ops
Date: Thu, 10 Dec 2026 14:36:13 +0100
Message-ID: <20261210134024.590371580@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
index 981a2f7c3bec2..1da4c53210439 100644
--- a/drivers/watchdog/meson_gxbb_wdt.c
+++ b/drivers/watchdog/meson_gxbb_wdt.c
@@ -104,6 +104,7 @@ static unsigned int meson_gxbb_wdt_get_timeleft(struct watchdog_device *wdt_dev)
 }
 
 static const struct watchdog_ops meson_gxbb_wdt_ops = {
+	.owner = THIS_MODULE,
 	.start = meson_gxbb_wdt_start,
 	.stop = meson_gxbb_wdt_stop,
 	.ping = meson_gxbb_wdt_ping,
-- 
2.53.0



