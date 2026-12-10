Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910859;
	b=bDMXKBTwD4q1Nnp3LqhE5o0FciBr378W8HPJhp+ZW1Lz49Avfwt9Wo55JttScUJhBxnJ
	 5q2frDGD0div4iNXPwNGdZKbm1Ff4ehPioZelhkbbr6AItINlQNOuwitE3pxKWnIgZWJJ
	 QhBtSZ2jAwRmSisDvC50SJ9lggZuyFY5CXWb/w3T6Skg5qkT2OVfduUicw92wQSW4Aenr
	 FzaMKGgxFzLMIvU+xop1Ok1/bkJNeKk9txNkIpxh/GS90ttpS/cv9ALgR+uImZlyOyP1b
	 V/nWPTzqnsqqgYKOwwZjIcRcSA0oU9GTbioS3E/EdVP68Cvm1Da5XGxDrV30VksCTyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910859;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GgERWRRHndE/PVC3ArQ7TSKJ8Ifq4M1ybafygGotgb0=;
	b=LLcV1rAyVaW2FsgPM/7c0qquBx/PQmjyhlegxZRZR+9qCzE/wNk75ez/GwvhwLGsxMPl
	 4tmzWNM2qocX6WEioyhijqAZ4McfCV+FTpvJwlFw/qz5c/2u86bOL9gZ4YM7l/pZgdeQ7
	 yckhHnoWJJdejTD/spmBXs0r3orONVUcCBhnjpRytRcbf+By0gEL0q8JdVW+1VHWIw8v4
	 WKCgagrfPb+NDCUMqbsFUbhItGfquJ5nK8RLrc2Dtpabr76jurEHVTdS5SjznvzJbmcm9
	 ViBxxHzh0AqU/slXNPT6NywFu+aTTJ5i1XmfrFF+PFI8DxIfNOLO4CAQEEgV5tHo7uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Le4kv0Jh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7FF8606A31A;
	Thu, 10 Dec 2026 13:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Le4kv0Jh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D29D1F0092B;
	Thu, 10 Dec 2026 13:54:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910859;
	bh=GgERWRRHndE/PVC3ArQ7TSKJ8Ifq4M1ybafygGotgb0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Le4kv0Jh/iGir5fkvuF1xW7PrPL5s2Jqni1pvsi9cIZZrJPDeq/H1bTBYz4QiHmIj
	 ayxH77BxgBEC5cHefSXzMAYa/XnFoRszUq4glm3h2m+JF+gEO3+DjSbivfKmMG1Gm5
	 QdCMr+sg9I0pc5X7ExvGMr1XhL6sXEoqRzeqAhbc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 262/509] watchdog: atcwdt200: select REGMAP_MMIO
Date: Thu, 10 Dec 2026 14:36:49 +0100
Message-ID: <20261210134030.313064611@linuxfoundation.org>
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

From: Pengpeng Hou <hppiscas@163.com>

[ Upstream commit ad3ba870704b545a5093f147fdd6fdcb40b92a43 ]

atcwdt200_wdt.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but ATCWDT200_WATCHDOG does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: e4e0848ad046 ("watchdog: atcwdt200: Add driver for Andes ATCWDT200")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Link: https://patch.msgid.link/20261130130243.78456-1-hppiscas@163.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
index f7d0a0c2c0ef1..9123f72b2fae6 100644
--- a/drivers/watchdog/Kconfig
+++ b/drivers/watchdog/Kconfig
@@ -2149,6 +2149,7 @@ config WATCHDOG_RTAS
 config ATCWDT200_WATCHDOG
 	tristate "Andes ATCWDT200 Watchdog support"
 	depends on ARCH_ANDES || COMPILE_TEST
+	select REGMAP_MMIO
 	help
 	  Driver for the Andes ATCWDT200 watchdog timer. It provides access to
 	  programmable reset and interrupt counters with clock-source dependent
-- 
2.53.0



