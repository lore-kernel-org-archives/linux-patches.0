Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441006;
	b=dGrR2D6de/1l7E4vs/plYk/YZ8IZJ5LyL9WOmEOolQ6wZLDnYD8rrTAIG5pHUXCon0PE
	 sF+H9qclXSXXbIpJMCPhGaBf0kdPYkQ2AUqwuVe7mGNGR4MAaKqdaGh88wBPzxbadXr4Y
	 AH7EQwiNIs3t0DBx57QZjnLoZXP0oc2rNHTp5lXpFBxLmD5N0J7eKOcrRbo6ZVPrlk7R9
	 KcL5OGm4RUyYkd1NEWKOcfsvpmHEia2znOOn9H20w/OApwDfuIBp3OcGSTEROJT5VPDwy
	 1XnRXYom21e4ljGEJwiQG7Pjj3jZqTKl7wKRQrDyj9U3LwetbWzGtArLtoLbVsTQwuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441006;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DP4y88IFI1iLs9bVB18FouC18PQXMqEcZZUDSPzxQ90=;
	b=yRK2OqCP+8MkRJysOQaZdtgS57ztUyUdMLRX4nDhHag9gR+3u9gsWVXcr+WYlPDYihBN
	 sGuevdHc04smslZ8XROevoxWgu3f8scAu/C29VJGgEyTeS7bIrGa8kC6ZU+PpUPNeHc0T
	 i3kkQHr28Kix63qA/9D6Hl1/7Y6X1/DAB9QTwP/J4KA683SlAysRXyYEL68MZTNHqrbtK
	 EIDKmgFSovWPkvuTpHdGZA8vSOv5OOEuzOurjA0JiRJfLgT8GAznBovYr47GQepDYwJmB
	 c9QvDYa69tbhKGpFfrwuEODKTgIyV1Iu2VGF2mshGEa4YvCAqPr8bCfK7T83zttcLqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=la17k8kE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ABFA606A31D;
	Wed, 16 Dec 2026 17:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=la17k8kE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF8041F01562;
	Wed, 16 Dec 2026 17:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441006;
	bh=DP4y88IFI1iLs9bVB18FouC18PQXMqEcZZUDSPzxQ90=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=la17k8kEiUfezmywH0Zg+hdmyZ72TyAWx5I+Brccv+BDyMwf3pJKIBUxx4dzbRppp
	 BLMBrLUdyEW0zHF6F96eouutS14/wryBH5SZ17UOWGK3Xap1hm0suwrBriCBmrN20O
	 GQVuQ3HAsA1yLF+sFkQtVV8Ju78k20nlXIOw8iSM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ben Grisdale <bengris32@protonmail.ch>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 271/747] regulator: tps65132: Fix incorrect bits for VNEG/VPOS discharge
Date: Wed, 16 Dec 2026 15:45:41 +0100
Message-ID: <20261216145313.191805613@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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



