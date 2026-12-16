Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442929;
	b=uBUS+wl6Ovia0L9CYRDx4pOlI95WpfeG3QdxuOGKee+yK96xKKrUUAD03YDTwuvWpmLW
	 /g+H5IT9465O6m2X64bIbLtnjnjZcWZWrxBZ8IScqs5+sqxXUVPykw+9UD7gWKKbCKjtC
	 gtICDwVApDQ2Q90GA8VzJlTreP3G5jR6pOVeVFcfPkqDHtsGU7HEIBCIwOk2805T2f2GB
	 UbHcliKJ51QvKDyO0/+I4WYimqY7yonr/0Uw38wRV35ctdrGNuqi5VY/wZHrztzpcE694
	 Zrbv5J8Y5FxD8WyndnPGJnYT1LDNW9Hi4jPLdBEU2ObQA0qsTsGAJnAop8VIYvf4EjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442929;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vgpLwQBAJFIXVNRqwcBoYIzUnLgOq82kixvfNvlaBo4=;
	b=rizaX7P8PrpLZ2cjzlHNveQhn2OQSknF5pK13pLins6X/ipbIt/EDI4t3XnVin/Cozps
	 qpmojz9WTmj2Fuy3PEybHXx7+OXhWEnDHKSEZF0UxAslteD84tFQzkL/8KotNXf5mRtrd
	 b/QUlnZdfAJxDqXnJFCT/GD2RQ2Yc6vVSuakVc9JKIKBGq7/86jrWdBfPbsf9wmNTE/jl
	 hFxwTsE2StqGftOhXJaRTbdVjUO14Ftg8Zq8prXtyxJbLgZgMdFIoLjZOtWCdnTNwZySJ
	 1D3SFKkdylttl1HUenO6bOvcBUQwwFeWXBy6wb5l3dL01gPTZAroR3Ca4Mi3Teh85Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0uxcpSLS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A03E7606A31D;
	Wed, 16 Dec 2026 17:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0uxcpSLS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B254B1F00936;
	Wed, 16 Dec 2026 17:42:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442929;
	bh=vgpLwQBAJFIXVNRqwcBoYIzUnLgOq82kixvfNvlaBo4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0uxcpSLSN/IEmH3xUvqg0gWP0dLTDizIUNtISNX3epaCQOeDOgi20TcSN7W3zBtzc
	 01EWKgsVTRHVP9F1Ed3yuWnsj9lh7yvj1BwlKuf988HvFuhAK2n8TMDvjRlGBIUnh4
	 L9B0P6tvi8THCGNrIqQvpOvT4JmzTRPcgMMhcBVE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ben Grisdale <bengris32@protonmail.ch>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 212/631] regulator: tps65132: Fix incorrect bits for VNEG/VPOS discharge
Date: Wed, 16 Dec 2026 15:46:28 +0100
Message-ID: <20261216145259.762373711@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 9c2f0dd42613d..5c693c3f93612 100644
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



