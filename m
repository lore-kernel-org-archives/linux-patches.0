Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917264;
	b=Dxx7jzsPCHO3axdZfS3xI5SPd1iQ6gqncE2j70PQmEpcytx9LoMii1pUbXbRarvMzNyS
	 eHYoIK5RFy0dClWXj3m9l7Qr6NB3Luk39BVCT5b8Mh6jv29+2MOjo319+j4gstawQVAnV
	 kntyq4FqH1uJQq1R8ehykzllo65oPe2PHSMEC7UBqpanwCB3RzZ9xUgfUmJ1hULYbgu2k
	 EcRPzQyP35C26cpjshv1lq00mwMfXUFZqel5tAEnkixBVgBL1BBjZPaViu4sS8ArBRzOz
	 HsE6t/G4pOJvlGevv9HIA1Ob8hQGtKS11pTkH1xL8O8Y0sOdJBfF9a+lyemydQYtx6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917264;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l09a+za5lF3B/5FhtQGuUicCg4Uy2FjF5pTd0+TA0dc=;
	b=fI1HD8+RU+qaD0Fa4akmMqJlaF4yf5tm6Rc/E2aVIScZpnkTtlwoHuZRlCads5czY4GV
	 HCIL0A/ksGJKv66BCQnh+g8EAJAbuTaUZQjzFkUOPRaonzuktc1AtFS3FJt4y23uCrReO
	 i7+yJGUvwYdzOyNnud182OCU7Jb/Ds3KYnL/+6x1Mf+RLqSf+d3ucRpf2xOXEf2GR+CQr
	 XRYvU8Y+JVIWvOb46T2qeCiUN8z8vTWS8kixK83HRzHAZQiwy1DBHq1DWJ3tWl1fqjMdd
	 Jr2ZnzQEGWgFKnh2G1GZf1ihzdpEgaMkagm1JGJLjqOaAy8Pj5/O1M+AZeX3coKV4bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N6Utsvp5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DFA606A329;
	Thu, 10 Dec 2026 15:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N6Utsvp5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F34021F00A1E;
	Thu, 10 Dec 2026 15:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917264;
	bh=l09a+za5lF3B/5FhtQGuUicCg4Uy2FjF5pTd0+TA0dc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N6Utsvp5z48iy24/dHS8GfxFzIfMmaV1n0i5UKMAvde9lqp4Wx6XOF2on0ElCFXTO
	 tMvagAljmeS/9QX0nRuBy1fMtGhO+a4t7D8cLSEiBLoj1hDCrUjzWvhvZthpe3nCdA
	 wFC2/5LedFZCknFimyH4V/iIk2a1CQCg4DRorb6M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 168/443] watchdog: ebc-c384_wdt: Set .owner = THIS_MODULE in watchdog_ops
Date: Thu, 10 Dec 2026 14:36:11 +0100
Message-ID: <20261210134024.536121601@linuxfoundation.org>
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



