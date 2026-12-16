Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444697;
	b=OXlz0BCq/1PU+mkyNzk15GHtIGfVkK4OwPAiADlbdKQPftf3CVqlqYSznRKmHbUuRqea
	 reM4ZGhCP4S+Sy77UxAAgxLRoYL3HseOsj0Uc2x5YekWpg/Nm4s1lcws+32FLDL4AADpq
	 AvyP22eL8PffW9ubxAQQADxLnZus2Hq2ka0/uPo7AwfSZmmO20FqPNcBFQP6iwDwZpHIY
	 9x4jA9jsbMLkckJ4c4bs3Enm57JQxUiy6sIeLMCskAkpKJlyYFM+Mw2QzGlUWI64OBdmC
	 39y4ls8FCu1lUEAlndMOvg8/MPILnZuYMmCc+YTqs8o8aok2va8wpCcwNmYAMg07wCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444697;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lho9uWEWry/eBnwdegtZvvm5iKf/3ExBS4pMnD25IyA=;
	b=OGBFWL8E3p1U1AnFDnL+Vcet8y9wVBx/SIdXEugxZE9pq5yqNucbVn9pffpnRXrmcqtb
	 HGW7Jt86F029SzYosoZ30QuWmYMxcPj9kQ8cu08ZuLsc3NJWizY8j0O9y2TY+WgJ98Jgb
	 qJu5IKvEWIGEfkJME0dWGftuU3ZtiWvY3zXgN0KrSWJvh5DH8ugfuZD6hmtFAtjAEK3X0
	 Abgo57xpX+QCk1DHIhJEjbPlNoEEhzn6zOBxbgiubgpunkuwVodhimjuz1obFyBqeP8pH
	 qJRXLvMzyz3PpdbBLKqo0mWRWbqapcWFtg2/pLCqCDlu/e2ytuUp0jjFyjJ3JdAXNDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y1iUAJph;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9025E606A332;
	Wed, 16 Dec 2026 18:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y1iUAJph
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A73691F00936;
	Wed, 16 Dec 2026 18:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444697;
	bh=Lho9uWEWry/eBnwdegtZvvm5iKf/3ExBS4pMnD25IyA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y1iUAJph0wF3tEPUBMs3HvsGODNueDD5/BNXWh4rVC4XMcIon4y4vyJL9TYlGX6nA
	 74MrTJKZAUmknQkIMsxVfGPHzXTZ+TNDWD/S1SiNtk4cxfL6HNXE+BYqeaP46cEfHZ
	 cCqT2QSZmF5Wok9x5Ixk1zTTj56W42aQmfzinkC0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ben Grisdale <bengris32@protonmail.ch>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 198/540] regulator: tps65132: Fix incorrect bits for VNEG/VPOS discharge
Date: Wed, 16 Dec 2026 15:47:35 +0100
Message-ID: <20261216145251.630941317@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Ben Grisdale <bengris32@protonmail.ch>

[ Upstream commit e9bc5937517b64b0ed34b3e73e4b1630a4505ecf ]

According to the TPS65132 datasheet [1], DISN (VNEG active discharge) is
bit 0 of register 0x03, while DISP (VPOS active discharge) is bit 1, as
described in Table 6. The driver currently has them swapped around, so
setting the active discharge of one output changes it on the other.

Swap the bit definitions to be consistent with the datasheet.

Fixes: 77c129bfefc8 ("regulator: tps65132: add regulator driver for TI TPS65132")
Link: https://www.ti.com/lit/ds/symlink/tps65132.pdf [1]
Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
Link: https://patch.msgid.link/20261111-tps65132-discharge-fix-v1-1-c796428a5d43@protonmail.ch
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/regulator/tps65132-regulator.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/regulator/tps65132-regulator.c b/drivers/regulator/tps65132-regulator.c
index 0edc83089ba2b..f3af6b1e9f1d8 100644
--- a/drivers/regulator/tps65132-regulator.c
+++ b/drivers/regulator/tps65132-regulator.c
@@ -37,8 +37,8 @@
 #define TPS65132_VOUT_VMAX		6000000
 #define TPS65132_VOUT_STEP		100000
 
-#define TPS65132_REG_APPS_DIS_VPOS		BIT(0)
-#define TPS65132_REG_APPS_DIS_VNEG		BIT(1)
+#define TPS65132_REG_APPS_DIS_VNEG		BIT(0)
+#define TPS65132_REG_APPS_DIS_VPOS		BIT(1)
 
 #define TPS65132_REGULATOR_ID_VPOS	0
 #define TPS65132_REGULATOR_ID_VNEG	1
-- 
2.53.0



