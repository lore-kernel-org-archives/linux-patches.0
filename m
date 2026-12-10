Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912290;
	b=DhTE6H0RzJqCSwUc18fprVyDdDT0LqLia9tZlEuYe83E+Ocq2gzsIHdJixiEn6Fy1tJ9
	 UbVvCVkWfVXdWlATm6r7g98544Jk9MF2E4BM40ghqrNO0M2/vpmt6mKxLv8PAJ6RlID7s
	 PpBLy+J+2TOpj/dKbel53GvdIPYYfDhvmRnit36LAym0n2r6EioK/iKSuW9zFCKveAkwe
	 89/kQ4q7INK4nMNBUmI6BUY3mkXVvdLKmwnhdwgQQGeIPqp8WM0wNr12CRxEtDrQ8pPsc
	 g5xPZY5dWN9K3AhhWuinMNiZD2EO5mlaXVtNeiWZj6ad5O997J9+8LV9S6Py8cWvigQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912290;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KC7wKvyWUp8Bb1+SYqXR/i3/PXdHXKUG/RXpZKRdDXU=;
	b=4+cBP0vtosOEoEmHetg8LtDsc/4f/Q+F6D0Mn4DrckdpDWRfKyAv029hs73wV5fWubzR
	 3Te092Z4Huw4urNLB8UgHtwpqikvlLSJ4VJHLdwa3MovrdVsTTcAGVrqOoar3n1TYKVEH
	 3H+p2L/Jugk6qgrhUiVHA+LGo/PI8HpNnh39JywoC2e9VrTA1lENsNo0PLzk59ooq7OoJ
	 1e/WKeDTDQ1zEjNxJADpsmfeDJe/uSAD7F2RFcX1MSgDChHuI4RYHdfzFp3qGJEAo2To6
	 HDchQ2r2bC6EBdOH93fsApONSYbZmRb1McREpljtTIdxpd9qU+Yfwlq2zVmpDjc30gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nlGcqBss;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CBF606A31A;
	Thu, 10 Dec 2026 14:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nlGcqBss
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B80031F0092B;
	Thu, 10 Dec 2026 14:18:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912290;
	bh=KC7wKvyWUp8Bb1+SYqXR/i3/PXdHXKUG/RXpZKRdDXU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nlGcqBssGjOYehnRhBPHZN1BlKj2jkVt572hfj8q5Jqfqycrn4eWfb+U/3GL5X9Us
	 sEpjkZ9Ae2L8Mqxp7mAoDPWfV6PsNAduVsRYjYX8C+TFEo9HTEwUXs8ucYN22FtKkH
	 QEPfHOFTW0IDtTXGs6kepzU7ImFa5BWWHQ3ILl40=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 261/588] watchdog: ebc-c384_wdt: Set .owner = THIS_MODULE in watchdog_ops
Date: Thu, 10 Dec 2026 14:35:33 +0100
Message-ID: <20261210134038.811874953@linuxfoundation.org>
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



