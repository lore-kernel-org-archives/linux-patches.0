Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917267;
	b=O93U1l2b6mGdtnYpRSAkEQf4tKi4j5Pub+n/iu9SOL14R6CHahDLKh/pCqBDxp88b1HV
	 U3YudfvnhIvOtxVMSa+TKGPBP+zR0V2YSEP3imjme3IpEGwmHWHr9EuhiyrtxZojkgeLe
	 309ozSlkR9bdcKjBA6tLzQPwgZTLYJP3YRAIAQU1axl5Cf5ztFPCn/5bAe7RKRwJ54aYo
	 CZtd8g8PP8vwHpQLAKDsT90axn78J5Khn+Kz1OCllorboZjqtKBEhvjLtTByZ6E8+F53g
	 kkcJeG8jm22yh9y2cOMa+xRgHQ3+277cgByvCwq1q+wiq9RNjswonzX89Zx5RPlUrMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917267;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bUxUXWOuH87UpBJ0bdlvwGzmVIk+WWxjum2BHw02XFw=;
	b=2afxHfn2nDvWkOUQ42JZCn7/hZ3SY4lXeqonOmV2+NAlyRQYjW7HCC+/w7XoCsddLqOH
	 hM/f5vpUe55opOAdHgeuJDfeQdysIcXWgadmCpfDAYj+qWF7BigkXctfuDPIvFtoD5dtT
	 ++v+yGxi3ICW0bAGcRO/PnygyqYa3aU77yeFqpRXVbVCv9UB3rk4WhrJsUszI870zVCxR
	 1lQl2UyXC5m7Tvd0nAL/agX8ZMqJGa8w0Wt3NK0RkjTFfVtxgcNoCvPXT5HblNORktF6k
	 heK9aQ4pZJUwRv+1BV6giCGqGGI0Qut9xr+qyOQBLVSrHzwbMthvBVKa3yYoUqnFOyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HIN9jchC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F3A606A327;
	Thu, 10 Dec 2026 15:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HIN9jchC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBADD1F0182B;
	Thu, 10 Dec 2026 15:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917267;
	bh=bUxUXWOuH87UpBJ0bdlvwGzmVIk+WWxjum2BHw02XFw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HIN9jchC90NezTjBnLZrxUzfTQBYiXHVmxfzX1L0IFNqmcQNwljr9aF28J1jWZ6md
	 EabyU+V2pKJnfYX94pOw8n5Hi07VGSSY6iq9jjprdOrokdsFHZ809Z0KPl8E7u1c1h
	 WFYmiMtVJ+C60oz5qzjVB8V8VjSa8nRBlExRlI74=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 169/443] watchdog: max77620: Set .owner = THIS_MODULE in watchdog_ops
Date: Thu, 10 Dec 2026 14:36:12 +0100
Message-ID: <20261210134024.562643532@linuxfoundation.org>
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
index 33835c0b06de5..b2ee0c8df3032 100644
--- a/drivers/watchdog/max77620_wdt.c
+++ b/drivers/watchdog/max77620_wdt.c
@@ -149,6 +149,7 @@ static const struct watchdog_info max77620_wdt_info = {
 };
 
 static const struct watchdog_ops max77620_wdt_ops = {
+	.owner		= THIS_MODULE,
 	.start		= max77620_wdt_start,
 	.stop		= max77620_wdt_stop,
 	.ping		= max77620_wdt_ping,
-- 
2.53.0



