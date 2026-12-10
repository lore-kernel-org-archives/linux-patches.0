Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910938;
	b=U6GLG5B4y13c+88mt6ZFP7B+W9hwXkpdfb/G4QQ2AsYxM5QRQ09CXOWk30y2SrqPpA0f
	 UXjl7yUsYyeZKFhsTtKGqh+biJaYSZBf8UUmQNY3qe5wOtQ9kO0TsPMfap0QK9f/uhNgF
	 OHjCfro5A3eV+/V5wxBmc45Wz7o6hF9VDBKjnR58xVS+JzlstE8c7Z4Zvdh5zlDxcaSQq
	 QNRNmOQjC8LXzbUUuFRhD00Kg/j27eNr+bihzUn/FSkLJE3VA6ATUXKg5GAkS2FLRnFZG
	 ToDt+925QefDRzcgOCAHU6euwTa4tPNcMHLfV3QGQAQ8GJg//UapQ1tLACjjziLSJhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910938;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=blgQOZaS7hb2dagGsyrna9HfF7Wssv9QhsXzjP3LJKs=;
	b=0AJQDNpZ/q4/iNvCC3wSYqWY+jgNyCeiSiWU02gqlxUqfKbkFayfEtdoY09IRk+qFatY
	 0vkPpncxHUAr6GdqtOGNKmgIUyNwkj/Du+iorU+tHp0+6lKMKkL6vbMa06679IZoukiZ9
	 r4sUTjZGJN0LHXONk1E1JVCexL7KR40SgjtZEuhaNSn0SkxPeDBRfck4Sal5C97WjCqPn
	 IgP2Ht4yfAg0JweLN2KdKLuQBOtyJBKZYBaecPth0gGz9QKMgTU0OpE3rLFUZN6jVUAtV
	 8IZlUC2g7hPJRQvfp88S2NI3lWw9YWTosrrxsjDNmmm8CT1ZeC3XhwzYV28Bwnrewiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yJa2sOCF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35700606A31A;
	Thu, 10 Dec 2026 13:55:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yJa2sOCF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88F3A1F00936;
	Thu, 10 Dec 2026 13:55:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910938;
	bh=blgQOZaS7hb2dagGsyrna9HfF7Wssv9QhsXzjP3LJKs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yJa2sOCFMjeV3EJTkjYvpvps7hxMurfm31sNeu5DPAMeNdtHjVg3CSQUcaZqxNuIm
	 6iLpHzW8BiGzNYu22eQJzoyQybnY4+M4Hj01eKdEkphvRKpcTgcNgRZKvB7uzGRRs0
	 7UG5aadv7iAwLfSnpxvsGY3VD0Ktq1desD6MnF4s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 291/509] watchdog: bd96801_wdt: Set .owner = THIS_MODULE in watchdog_ops
Date: Thu, 10 Dec 2026 14:37:18 +0100
Message-ID: <20261210134031.063658499@linuxfoundation.org>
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

[ Upstream commit cfd50f48288e3f4373ce3374e1febdeb63d81551 ]

watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
watchdog driver module from being unloaded while /dev/watchdog is open,
and watchdog_release() calls module_put(wdd->ops->owner). Because
try_module_get(NULL) succeeds without incrementing any module reference
count, omitting .owner = THIS_MODULE allows the module to be unloaded
while the watchdog character device is open.

Set .owner = THIS_MODULE in bd96801_wdt_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: 09dad69757b6 ("watchdog: ROHM BD96801 PMIC WDG driver")
Signed-off-by: Ian Rogers <irogers@google.com>
Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
Link: https://patch.msgid.link/20261130225410.98349-3-irogers@google.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/bd96801_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/bd96801_wdt.c b/drivers/watchdog/bd96801_wdt.c
index e5a56f53b4192..852a2e87888aa 100644
--- a/drivers/watchdog/bd96801_wdt.c
+++ b/drivers/watchdog/bd96801_wdt.c
@@ -94,6 +94,7 @@ static const struct watchdog_info bd96801_wdt_info = {
 };
 
 static const struct watchdog_ops bd96801_wdt_ops = {
+	.owner		= THIS_MODULE,
 	.start		= bd96801_wdt_start,
 	.stop		= bd96801_wdt_stop,
 	.ping		= bd96801_wdt_ping,
-- 
2.53.0



