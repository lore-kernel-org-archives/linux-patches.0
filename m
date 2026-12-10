Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914477;
	b=PI1a0OsTCva3cl1Kqa34+5TBIN2Kuy1tQw6Lru0KW4sJCUEOs62bnMiP+82t9YgKrXg2
	 labDEDyFsAzTdgNHA862tEtQE7rW4F1lgTF3PEkhO+tAa4SRlk8+UDsf9jrVzZE5uRC3B
	 H0JVM7Flzh5QrB8Hvq5KBZ3gNo6akHn3ovuPQmVr9tdMxh0FSJFVGY2fi/j5TF/qSaCqk
	 4D+Hde6ZIpI10E3AJf26J9YSZsY/5qf92pruapqol86t50Rga85IVleMhfW1SuhbiDizF
	 V6PAD+EOdM6gwUd3BiKLvBKMUDmtomsbrVB3a07o3cOPtcCz3EkHkbAAVr1dinRznJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914477;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y2toRaq5e4brdp5JR5UcJ/CzTm8PNCw+wFMVDhSXgj4=;
	b=SNZpbDTuhVohd2wSC/M5lkO4s+ttDjtjTPNchVICnZbS2JcydJPAw/gsedxR/wPw06+a
	 DMPJ02JXZfwkY4mmxMPoB9yvXMbJSw8eHfDYklvgQFhp+V8UOdki87N2kFDYOXBwXDAXh
	 xsJKW34G2rd9jQO1+wvT6fMqMb3+4WdMjGYJbR0mVwG76f5ojGraPlOECKqsKqGpawr6H
	 xGaAbuE+lnT43Iixr53978GczyllSRo0e56vwye3+aJgr3AZ2lxPM31jfZvHeJVATX/jN
	 iRR2t3eJfSa+dE/AobN/XaSnPoXTqhO3enYhKZSPq/PS6te7RUUdSwLgVB68lrLV3zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rNrYFl5y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5193606A31A;
	Thu, 10 Dec 2026 14:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rNrYFl5y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A8651F00A07;
	Thu, 10 Dec 2026 14:54:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914477;
	bh=Y2toRaq5e4brdp5JR5UcJ/CzTm8PNCw+wFMVDhSXgj4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rNrYFl5ystT6iVaMRWTzC4B/+1Bix0Qr2GepGlmgSaFQerHStWYisdn4Bj3nPTwzt
	 IRU1gj9iT/IhrRaIHs12pPXZzKi/miqN2dHEe9LJ/KtfsM3yxyTf6SnRygFtr6aKzf
	 liompmhb7blJmivP05dk6y76sk91H5ypKvAjeYM4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 265/592] watchdog: ebc-c384_wdt: Set .owner = THIS_MODULE in watchdog_ops
Date: Thu, 10 Dec 2026 14:35:36 +0100
Message-ID: <20261210134039.209682860@linuxfoundation.org>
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



