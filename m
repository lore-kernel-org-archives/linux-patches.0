Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438249;
	b=H98gYFrDfSper2hWdXuFFiZ7Z4vSWTSkAwbkaLGGtcV1BOuOK7ue5PyJ80kTMWR78ueI
	 61m57rQf0Xyi/LYObHo/d4q6k6gRLjq4lys4vcFUIdlWF1arE0/E9j4pCFi5DqQy8v1tL
	 RXcSLVZXdgMj1+Z5yaQFcCJFAqUon/NX+xxoqid4nsvt0iDIKfne+sB+w4/3e66qvyQUF
	 3PZDx4Y9QNshA6WOVYYxdyTCIz4Rg83knwTRwpNMYjlKQeuMBRUjwWSVEpnVUtdsJxm95
	 RYrQH4qJu3ZM74j6jDnsNZ1VK3nTm4oYwAy9yPfi1yAvNAXFtiLat0KM3WPdNWfM94g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438249;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KL/crx8B7FvQnOxkkf7VGDv/+56WlHkCpF+TFZU2oZ0=;
	b=IAvT2TgjLoS8RpRDXOTZI+BzMeBxGo9vSKW5ULAC2CFtLz6uAnLslg2oR8lq/LvtQetd
	 ph+T7UUlUXSVYyg0GtwMv10QmyqbQkAT4vDtCjWdoGhmnumwTyBNGYN6LMHKeWx5cOwjp
	 uuoah2fU9OzecYXr5CaDhTrev8NL1YPhIObwiNXHOBr+eID8FfDq17AvkO/L4OYA2ZJcD
	 n/izDGth1aAs8U43c8LonpPG8iJaXHs70kvVsDcrIxlXz5T8C2QMrgTpPJQ4EgdmmJdD4
	 On2isft+aAWgvaqgtpLiL9CuZaDRbP+2TfA1VwQ6zNuz3FUvhtpqUrs0vRUe4/NX5dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NDSaAIJC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED4C606A334;
	Wed, 16 Dec 2026 16:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NDSaAIJC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9A1F1F01567;
	Wed, 16 Dec 2026 16:24:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438249;
	bh=KL/crx8B7FvQnOxkkf7VGDv/+56WlHkCpF+TFZU2oZ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NDSaAIJC4ZXIJD7QWaT0PKdzJsFA/iuxQxAddwa5uy7gjGwvzSVd0VTo7cePWpz0D
	 D6PvA745jIe8MvPKGti+UxoROR4ZN1Fv690RfMDeLtGkgParAsxm5gk+Hbt2mIQqgP
	 VhAj26sRIXMJzm85lIhYEJV0pxaVmf0IbEjT/Lr4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ben Grisdale <bengris32@protonmail.ch>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 276/986] regulator: tps65132: Fix incorrect bits for VNEG/VPOS discharge
Date: Wed, 16 Dec 2026 15:42:15 +0100
Message-ID: <20261216145335.972898308@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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



