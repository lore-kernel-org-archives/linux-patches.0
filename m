Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912287;
	b=QgZA4kcnyy99bgQ5VAT2lzLTETgNX9k7BsBdVKkxadKAfRGA0XFYtNobZRobnnrcNuRb
	 41I4DevhaZZYPRArBbhmZw5PFcOXN7uxn3MEFlIkiEPq3mI5a+Ey3+Svoz8AYLDICl/5I
	 BimEcoHoP3D1VMR5DhqpsVw/wtJuwOyJHPiR8kx/+EvM0/eXItuX7CaGAW8YeVU5HOCcp
	 Pdk7sAyR/cZSoKLekB4d75F0ysGHnmKBalKaX6dDsZcyI4UJfmF6PJIi/4PCA1AQXbkrm
	 8CviueTa1TjETR0vL5cMHqrWAqEXsuiAkoVVRmaAx8M1T1sUOE2WLq2TyHYiGWVseRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912287;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kH3YCUmhUHsjYJA4rBntpXpNs9HVBe4lXAAueNCWIak=;
	b=gklxMDC/pgAQ88fC/rWgy5qlFMln+tHO+1lG745rEiw3BkzqVe8BOfcc0Nq4kQYakFvb
	 Vav3dYATscZklBwzsmXYqU1aZRPMLuycrhWJUt20N6JNLXoYfhsyWmp3sdeCqCl9VCfY6
	 AyMeeDa4GrvLBe+W2n+C6XVtxy75GrfEtLxOD549MaQaeSsolxhA6ArA2soJis2omDMNG
	 I71/TA9ZuMqq+zgo8J4j1GOjfL9OTmZdnvMzUVBU5p3WMpWvzUkFTGxB4tn4Tqg3/1Qlf
	 uT2IEDF8J/R6rGqgs7wEVkC0RfrGImuWcQAL0c+jb+kHQPtN0y3avbSxF+Eir2n5CPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RY4Omk1r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D321606A31A;
	Thu, 10 Dec 2026 14:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RY4Omk1r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECBFD1F0092B;
	Thu, 10 Dec 2026 14:18:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912287;
	bh=kH3YCUmhUHsjYJA4rBntpXpNs9HVBe4lXAAueNCWIak=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RY4Omk1r3w4A1nQ0UzU9Z02HGMkW4Fvw1GPG3PqoeSXdZ5myhmEvkocqXZyaqIpAJ
	 KOByif0o/wW1RxcEka4IMQ8xgJkHfb156a86eGXVkt23lEdlG3vxwPy70HNGeUXtJm
	 SWfyqsrnkE/wYR2WzlZPK8SyK59znRWvcVY3sOpQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 260/588] watchdog: bd96801_wdt: Set .owner = THIS_MODULE in watchdog_ops
Date: Thu, 10 Dec 2026 14:35:32 +0100
Message-ID: <20261210134038.784691308@linuxfoundation.org>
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
index a25b7cf1488b2..ce74089d792ed 100644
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



