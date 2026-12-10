Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914510;
	b=qOuKq6uBqRdNZyGDti99jBJpP51bphoZ9Vzqpr1IWn1EYBZk/OJmvbaD9TFkQl9fwlve
	 SQMloHv6EP1wj1Rve3/HAqdwQMM7ajcJ/eRXJRK40X2Eg42Zr79zTrw/eMf06enjvYVf7
	 1TXnxZjUHfOGcUBafGChfYHCByAVf8A/eUpDb419J82AjNaWW5YCAfgls3rdE0sZy3hlY
	 tTVC8RStLzU8+EUdyFVg0TmzCDDvM/+EqFod3H7Ug75Xrhz8EBjVgd9wwZWy9gnKHWaQc
	 v8e02kTmcIfnwFddbPnwWYTe9pNg10hAYBx5/D21nbJIaslLQgNydBfQGu7VKcOBLyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914510;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xgddxEeWDwuvwmOoqYIhXaIjCo7QLMaIKiTEIAslmhQ=;
	b=SdwbHSNMUjghFhb9HD0MFn0eh/F9mb3CgeBE9Bp9N4SH+Ejrh9+Me3csjA1gDXSLSSzl
	 +YaSxz1HOXi2KzFT/fv5m6kjfGJrjMq0321qk4uPAAHqwMeNN0ST+UsDmIvC/MLdcnz27
	 see8/3IANrsOf7lqF8Srt7ICfeojnMxRrkgi5JYaPmRmeYkP7+MJnzQA9motcBNqEQorA
	 N2M6QZzdbhTliwZhumHIIzOxisl38/TN66okNE6gbXxaQXWnM5X4ugkj+la9nH8EDOn0E
	 xMOmOiYahnr/OekMOpr4mPS2HvpXRrySY6m1cOnv1NV1glKQFWoFNGDxKRVn7DudxlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="n/FxooR2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 683CA606A325;
	Thu, 10 Dec 2026 14:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n/FxooR2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B76001F0092B;
	Thu, 10 Dec 2026 14:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914510;
	bh=xgddxEeWDwuvwmOoqYIhXaIjCo7QLMaIKiTEIAslmhQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n/FxooR2wKbZKMI1HEE8ZcpOOvmcS1lGqNmN+SGVs6Uz8qQiY71Pe3WEqblAiZXBD
	 AHySB0cv1tX2qfjrQMnV57f3J7HrBbLRNEPf5nySchT2EZE69NFiVihzyDLkOk5jDP
	 2IePZfc6IYSFrZ90Z8Ho1Fb40KjGJv0Fdz3wLPrs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 266/592] watchdog: max77620: Set .owner = THIS_MODULE in watchdog_ops
Date: Thu, 10 Dec 2026 14:35:37 +0100
Message-ID: <20261210134039.233033209@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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



