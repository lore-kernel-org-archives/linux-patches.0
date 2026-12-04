Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379841;
	b=rLE2HZ7PleaUy+G9Rns0I2a8WyJ2KkTCNn3db9FnCtIS1SUEd5DB0Qt5+T/3xVvQ3U98
	 cH/DB+7JjoY9bzB2+bDeUwtFHeceer3gh2hNL9s4cP5cbULCCUBMlyPLpkQ94jEWL1/NH
	 EJzzRX9DR/nJE8QqFJWUl6Fmra+HZm6ZiEor8il5yFLIy0N3EJRMVu5SechL/5ea1ra3w
	 zh+l4c00VTITPTvcKIfwX8qMYKiGZj0puA3U+E0usFGgQDS5dkVdFOunXTZsiAEdIUAXN
	 VpoCQKUwYwpUV5DdLBHl8QH97ClbGPzRrR0YsyzoYumFbWJryCwxuAb/ylI7B6ncntA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379841;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3RZFSneYh6/x+ujY5bwV2K/0ngsofkR3ICp2aeF5L9k=;
	b=Av2s9wU35hXeGOgfIYYUVD5W7BoP7gzEoISL7lPLrr2nqzyWQDLnHV53KotGrTD/6xSS
	 QOUWQUHgs6Z2d/xWmI69F56hQuVF2sG8XhSWwVn4U9+PVb2dhKCan+nM7lYuYABVHq4F8
	 TmD3XmYJEWHEyaX01cNUA3IUUeCgGcorcuQsMXHY1edp1ufqsbljGqUf9bVjnAVKDpuwY
	 xNTv6lwLM9XSpCO1wDbpBIJf5BtgpsAAYdmd8vEPdQkE3mHPN8L8ndbCXIu0t1S+qmI1q
	 XvizEtYaqvIpPIQKgJ4AtZGHiNlcXwiyNQ3JMu6Dj1GGpKj3SnzNEZQtv3ukWA2XIEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FVD7AIeD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D425606A322;
	Fri,  4 Dec 2026 10:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FVD7AIeD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 041FE1F000CE;
	Fri,  4 Dec 2026 10:24:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379841;
	bh=3RZFSneYh6/x+ujY5bwV2K/0ngsofkR3ICp2aeF5L9k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FVD7AIeDO9yRh1cU94sPuzHtT9UNQ/4QHvGWH2csXPxW68Jww43WaIj9VeC2parUz
	 X1d/6YkISzdPL91cbTCh2pTRqGXdNkCw+OmgZgwXeEm7BuxU10tQuGgkNhsP/fefub
	 mAa8kOD7XFWm3WHY5Qz/ywx9xuZU8ShlQeRFukUI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anton Lundin <glance@ac2.se>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 053/703] hwmon: (nct6775) Handle dual use registers
Date: Fri,  4 Dec 2026 18:59:12 +0900
Message-ID: <20261204100629.070467134@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Anton Lundin <glance@ac2.se>

[ Upstream commit ca1abdd1a9b9ce51713a18c8905bf10579533c3b ]

The REG_TARGET register has different meaning, depending on if pwm is in
thermal_cruise or speed_cruise.

This means we can't assume it's always word sized, so we need to handle
it differently depending on which mode we're in.

The code already does this, but the register was configured as word
sized for the speed_cruise mode, which would do the wrong thing in
thermal_cruise mode.

Fixes: 6c009501ff20 ("hwmon: (nct6775) Add support for NCT6102D/6106D")
Fixes: 29c7cb485b32 ("hwmon: (nct6775) Integrate new model nct6116")
Fixes: 437b3c2a4bdc ("hwmon: (nct6775) Add support for NCT6126D")
Cc: stable@vger.kernel.org
Signed-off-by: Anton Lundin <glance@ac2.se>
Link: https://patch.msgid.link/20261109082511.851377-2-glance@ac2.se
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/nct6775-core.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/hwmon/nct6775-core.c b/drivers/hwmon/nct6775-core.c
index ce2cf1f229004..ed17b00433109 100644
--- a/drivers/hwmon/nct6775-core.c
+++ b/drivers/hwmon/nct6775-core.c
@@ -1152,14 +1152,12 @@ bool nct6775_reg_is_word_sized(struct nct6775_data *data, u16 reg)
 	case nct6106:
 		return reg == 0x20 || reg == 0x22 || reg == 0x24 ||
 		  (reg >= 0x59 && reg < 0x69 && (reg & 1)) ||
-		  reg == 0xe0 || reg == 0xe2 || reg == 0xe4 ||
-		  reg == 0x111 || reg == 0x121 || reg == 0x131;
+		  reg == 0xe0 || reg == 0xe2 || reg == 0xe4;
 	case nct6116:
 		return reg == 0x20 || reg == 0x22 || reg == 0x24 ||
 		  reg == 0x26 || reg == 0x28 || reg == 0x59 || reg == 0x5b ||
 		  reg == 0xe0 || reg == 0xe2 || reg == 0xe4 || reg == 0xe6 ||
-		  reg == 0xe8 || reg == 0x111 || reg == 0x121 || reg == 0x131 ||
-		  reg == 0x191 || reg == 0x1a1;
+		  reg == 0xe8;
 	case nct6775:
 		return (((reg & 0xff00) == 0x100 ||
 		    (reg & 0xff00) == 0x200) &&
-- 
2.53.0



