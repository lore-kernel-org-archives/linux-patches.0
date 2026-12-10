Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910941;
	b=iLFMeghyFEAVtpxAzHuYQ1E++zIevGkl/HdW2opsfOZMMhZZCFzIvSvZGUNOOwCQvZBj
	 29eYtRWTsYxEz4EfSAQ3Sg/e7nlwniKWy97gQWmUJo+sJL7a2nM2dteinxZV2cXeRM6Hj
	 oYOwl8gENH5rFyf0G7UoqBkica4e5FJGhSwPc0ZqmH81wDZXesx803NnerLnmQ6t1sB70
	 OjYKOTNIFmZ6HLIL69M0zK9tP9Sx01+VIpazoaLyCkYVWcupPvi/UWrAWCLF1aBFmpYmS
	 E0xQ2mt/UODrms/wNW3BugS3c35OIlpa1lLSWRA8P4bYD5YPQn/Q4ZuAuZbEo8baqug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910941;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/uC5wwxcRKjI2LTcEDc57Pg1AwtLaWCRwpw4BMpPufU=;
	b=nB73U7I0mLppq6ZYGWrEwQp/KyR6mzwuDm9LwL4VUyu6OzbZ/GoQAfd0s6uUNRX4/H1i
	 UngggcPq4Z9KKC3KAE7yWnAePo5i5emhWWNdlu7aXwVdr5r4uTTOl+OT4KbiuGDwD78L8
	 RhP3fxUlWgB/hy/q55zQd/zzQxE8BUsELYm4QhPIzT8VcmAfqGLIhuTFCj5iUP5Aedb+l
	 XhAIQhuwSxmUg68QcHu15BzTApmb1p7HcNvoozU1jW/gJ/uZPn5U+gPFlQxM2fmarhJMG
	 BzeD1oD07IxM9euo5lDMU2MUxe1Oflr7ZwmuwNWoou9COZDWpg0+R5a/9J8CTysVeXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Hlmp3AeN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03EB7606A31A;
	Thu, 10 Dec 2026 13:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Hlmp3AeN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 587341F0092B;
	Thu, 10 Dec 2026 13:55:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910940;
	bh=/uC5wwxcRKjI2LTcEDc57Pg1AwtLaWCRwpw4BMpPufU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hlmp3AeNHwmNCvb1L2JCChRk4XGSxBtztnowa4OnAilmTwkoyaKsIrTHlxrFNkG86
	 D2HX7pEyUX/SO7zlb8yoIvA+AvKi5CeDbFfB+Ymv6GToI/KX1q9w2PA/93q67QBsuT
	 N+7IN8jR9dztGwMdzLk8bhu6M/MeofEdIGubB6tg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 292/509] watchdog: ebc-c384_wdt: Set .owner = THIS_MODULE in watchdog_ops
Date: Thu, 10 Dec 2026 14:37:19 +0100
Message-ID: <20261210134031.091309131@linuxfoundation.org>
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

[ Upstream commit b00c038c67ae4b3ca4446f64fba32f9342748157 ]

watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
watchdog driver module from being unloaded while /dev/watchdog is open,
and watchdog_release() calls module_put(wdd->ops->owner). Because
try_module_get(NULL) succeeds without incrementing any module reference
count, omitting .owner = THIS_MODULE allows the module to be unloaded
while the watchdog character device is open.

Set .owner = THIS_MODULE in ebc_c384_wdt_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: c36a483d8007 ("watchdog: Add watchdog timer support for the WinSystems EBC-C384")
Signed-off-by: Ian Rogers <irogers@google.com>
Link: https://patch.msgid.link/20261130225410.98349-4-irogers@google.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/ebc-c384_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/ebc-c384_wdt.c b/drivers/watchdog/ebc-c384_wdt.c
index 8ef4b0df3855f..94826112b8c5c 100644
--- a/drivers/watchdog/ebc-c384_wdt.c
+++ b/drivers/watchdog/ebc-c384_wdt.c
@@ -77,6 +77,7 @@ static int ebc_c384_wdt_set_timeout(struct watchdog_device *wdev, unsigned t)
 }
 
 static const struct watchdog_ops ebc_c384_wdt_ops = {
+	.owner = THIS_MODULE,
 	.start = ebc_c384_wdt_start,
 	.stop = ebc_c384_wdt_stop,
 	.set_timeout = ebc_c384_wdt_set_timeout
-- 
2.53.0



