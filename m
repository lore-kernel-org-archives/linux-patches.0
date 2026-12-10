Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910943;
	b=AcJWAFdw8eXCxV6NqwIR9V3DGWdeAFfVrG9r3k1fzNP+/R4sVH/YM414feiQw2+NdTEZ
	 U4IHOABZYcqkWbV1QHbJRqW5LwQNiv/o/LndUJBzHv7H+P5WQaufFpzUZKvGaUVVtSxMo
	 FKM+s+qKQGFTTvsn6MpGucBUCatB8WqWrbE5BUezvykRw+U9qolQgJoJ7Ryu7X/rqN0Ft
	 CrOfRxSbhbnjQtA2X8YDi7oeYwwN0X/tH34p5JK9oD8sQS/HmfvFbFCQOhQcbK6VgQJbQ
	 S4j0ixkpINVQJDprcoPD7PkmLBkNSI0TjVVVZaBoLs5f/P2xZ0Q3LcQYV+7vf9fr2zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910943;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NO2+sfF4ZdG9k2xD3mVgTMHalLGWjI3aNXfhNyS7e/A=;
	b=Ec2kkCTvzC/YLCPQpOwucmL0j7rh8tlIzQTARUIwiYeAzkguB755Uem1DuvuPUcNrDIH
	 IMmm4BUkAYOtnkJ9JKB7VA6OkkcSLs3x4uYZpKpyo8scaEm5Ys0t59iTBLIrEQoxPcXPy
	 kxcIhEli56Euk5ga1P2GwSh4Axl6AMFGMsYMb8s59RyXv0wh181Lso3pb9CwhV4vdzDLd
	 jkW/5k8wRlDRLx1KjL7DgS5p72ZiFIpcwAMIQs0RbBzBePaqhQGGTo88dFUZAZEhjZqJs
	 z2iAt7jhYrvKBhTd8y5kOk/3e3vK7zGpht4RvkDsd59IAigooRYtRkoERlYCxAszNWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JLzzpHyd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C30AB606A31A;
	Thu, 10 Dec 2026 13:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JLzzpHyd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 248521F0092B;
	Thu, 10 Dec 2026 13:55:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910943;
	bh=NO2+sfF4ZdG9k2xD3mVgTMHalLGWjI3aNXfhNyS7e/A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JLzzpHydRrxmCU3s68LSzhMh0vynpuuaL/GNbl8YreQQdFe/UYtGrieGs9qPgL5xB
	 H/dvMeoVkNNjv0levJyDLfWmIGo8r+7Lc++RVyW9nm5Et+yIN29aIKNPH1L0ZQdkiA
	 dNaDGBXiLx4o9JVm8Xo5M+Y66AHXK5WkNIuebTmU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 293/509] watchdog: max77620: Set .owner = THIS_MODULE in watchdog_ops
Date: Thu, 10 Dec 2026 14:37:20 +0100
Message-ID: <20261210134031.118665270@linuxfoundation.org>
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

[ Upstream commit 169059a389b5b49d4524f9bdb5caad2005843ffe ]

watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
watchdog driver module from being unloaded while /dev/watchdog is open,
and watchdog_release() calls module_put(wdd->ops->owner). Because
try_module_get(NULL) succeeds without incrementing any module reference
count, omitting .owner = THIS_MODULE allows the module to be unloaded
while the watchdog character device is open.

Set .owner = THIS_MODULE in max77620_wdt_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: ff3bb2f5c3cd ("watchdog: max77620: Add support for watchdog timer")
Signed-off-by: Ian Rogers <irogers@google.com>
Link: https://patch.msgid.link/20261130225410.98349-5-irogers@google.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/max77620_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/max77620_wdt.c b/drivers/watchdog/max77620_wdt.c
index ed5a98cea525d..4420d971220a4 100644
--- a/drivers/watchdog/max77620_wdt.c
+++ b/drivers/watchdog/max77620_wdt.c
@@ -147,6 +147,7 @@ static const struct watchdog_info max77620_wdt_info = {
 };
 
 static const struct watchdog_ops max77620_wdt_ops = {
+	.owner		= THIS_MODULE,
 	.start		= max77620_wdt_start,
 	.stop		= max77620_wdt_stop,
 	.ping		= max77620_wdt_ping,
-- 
2.53.0



