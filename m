Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912296;
	b=Ee5goIrHPCPaeVvCf0goWsuxVHQp/oBHU3SI14Yh3cXofZUaw/wAaBa63EVEoRpDnOBG
	 4LupOZq5y7OAp9Q7d4JrYz7I9Y5VUzm5Ej6Kd/Pa6wFPVk7mnGuBQMWatnbxcqgMiObLP
	 XQXBOEWHhdhGu0KoyDRetMtxpU5zxgqL17aUfnff/u66/uN127I2k2RHAytzPpdThFyZI
	 SMPP1AYopx5AKzH3/EW2aAA796jV9P5y2K/3FEUfWgvrm5ZawNp+dOgFCVvtg9Q2QKykD
	 ZN2WtEu6uCxxcgOwPWdbdajA+Y95yyR7F4gqNYYcgqY1/IOLIkhQ4MMCyCmJL8UNfrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912296;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r0aSjbq6BhpzfhuxVCjAsuGslX3JQtSePDcQSlUktkQ=;
	b=Wk78Ii0ScgbEHhx6zHtxNYSvMk8GW21i4G88VK7ZbLPUymt1uG33JkrI9n4hmJQd5Xkw
	 7MLw9Aa6i8zA+m7gNQJR39jQIQufriac0nIFsLnzWmDTtM0pEYZ7LeYYhHE96tzdMLXGo
	 w4pfxcuYJkBzxGV9t15FMy1/vJRi3qHC0Oq4QrwxqkNlFxPtKQBlYuKR//3sgMI6VyIGX
	 dTfbdhcPZwMtfSP8DjvJ+vA5OqJi8lY0gwCP2KaJNCQzXVOZmXXCVDk/yM/NXUoWa3XwG
	 t0tswsnw9vnRenfr6kct/RedqF4a8Dsd0kzc/MzpfQQs+e7u96jvZj/KwOZ4K8lj4Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YlKX9Dwf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C53606A31A;
	Thu, 10 Dec 2026 14:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YlKX9Dwf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 469701F00936;
	Thu, 10 Dec 2026 14:18:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912295;
	bh=r0aSjbq6BhpzfhuxVCjAsuGslX3JQtSePDcQSlUktkQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YlKX9DwfgOyQmyFjLLw4rb0kXopqJa1UIPCNxLyeVHrJ3QxesF7+PpF7wqemBTt2B
	 xxN9Vy2ltCST72g0n5JWcg07jXUw5hKmg3LrblaWe3HwQxljdNglusCsl2RipXg3gK
	 dz6c70kVomAcwaMSc0tW4B16WlTS6KwINRYkBhxE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 263/588] watchdog: meson_gxbb_wdt: Set .owner = THIS_MODULE in watchdog_ops
Date: Thu, 10 Dec 2026 14:35:35 +0100
Message-ID: <20261210134038.862112911@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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



