Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433791;
	b=4P8R6bYatEYWADWg+OYootR2vN2hMZqa+rgoRNZbQMVOc5bRlRgeHmn6liI/WWG17zsk
	 5jCFwvkKS4owCH+ooNfgVq8utkqrmPQ4j59H/7oKPUv9DuDCyhWK9qglWylNfElYpGe5+
	 tONKka/wolH0Ft24yWZ7tebMa3gm1kpx0rmwoiPchTJGx0jflDE+NcveNuItswPlNNsRa
	 kwgGq9IU0270XAkKfjd4q9UujvnXxY6RWL5f4P5hyTCEoDs00dHW4hfqO1OUgt0ZyxNMT
	 xHvZV4HTtFLNsvxTVMFaW2rlpOHpgymTYKPeCcxLS7fiseJRbPURpe2tGsXginSmmQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433791;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9qiTHT8MjV6ZiMnVzPgaLkyak9H9gGWicjcVt2+tKGE=;
	b=JgkZmXUkehMb2DbI4GGHxy2qjnbLLw26q1dFxphOgiFAOqmEAHKiYoBo4xZysuPrwX1w
	 LIYPh/qG9ruU70Lxr5/RBh1vL0zc4YubPC27AdRu2sksXcp4c28FwTP146TweLm11ALZk
	 1ldLJ52KlhjzFR8t0SBuPb2SLT+RNR+I9hPvh3jy4pWO9SOjNbqsRivaSuW1PH8xo6xgQ
	 zU7rqMRB9xobFKRHePBv4kzAkFvTmv7aU3uQoc7GvSv+tLzKy0TWaqxVBwcjHyej1CO8I
	 S58tSYjOMPzZ4+LGcfUv6sDO+GCKJM3jQNHDrF628+3lWlJhyvvH+ddWrIHzybSEzzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bCked04W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F76606A321;
	Wed, 16 Dec 2026 15:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bCked04W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BD551F00936;
	Wed, 16 Dec 2026 15:09:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433790;
	bh=9qiTHT8MjV6ZiMnVzPgaLkyak9H9gGWicjcVt2+tKGE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bCked04WNQs82QrisrgZ79AaeBtCkOFTnCafKK5D8YxccFSE0Seh4H/qci9AnnHvh
	 wVniTO5Nkd5I8m2hlWQ5DlvrodLGlPZujjV/uNYcJaWvv2bVYa7/w+Y/QWnvA5KpyQ
	 /XWdXsHywpCiNU6NJjCrBw1UdoNFPGAWuLFHj7YQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ben Grisdale <bengris32@protonmail.ch>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0292/1124] regulator: tps65132: Fix incorrect bits for VNEG/VPOS discharge
Date: Wed, 16 Dec 2026 15:40:33 +0100
Message-ID: <20261216145349.754601496@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
index fecda3fd8ebc4..b56341b3f6a6b 100644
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



