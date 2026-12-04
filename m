Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382111;
	b=Zdv98ZXtJ053uyAZuYZHfUpIWa2gnK78DYbFO4JPq4rZgQogNLTT1oX6ex0GfQ6Ry0QQ
	 eWsApz2xgDSLGFPM/gDbyF6WzIyTbYl0kI8Uic4EzTZII3FRphe30qndYRlGIuOOZQaBT
	 irNOQQWbsgknWZfE0i2tjPeDXRa2myrJggXKoCKmwb+aR1Zs19ojK4Qgq5OA02ok1WkYP
	 138NL9TTt5T+R5q2G2ro62S6s+J/JAvYU0RWElrsS/HFhtXdX1kbZGxn2IQWprVw49TgL
	 uUMY6Ka0LmBG5C4lUXJ9ORIy8mL77/OZKRBRzl3tUCiX4rUvUqadsGIaQTiELxD3MLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382111;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C3RcM7uwnwmsLhhk2768w7gCmoC8tFotuAOBKnKyQiw=;
	b=pk/MXUiRDr8hxAUm6WK8B9c1CakmTFeaS7QsEhOjS5AwKp4sixFwNgRuJJpMIGPASL9K
	 womohXaj6YQsZEKvz8IDn1BJr+0aHl8nBom9U0zSrDhr8AxtuSP4wi5kkuAm652P6cRe6
	 N1vTzF2c5Xal2hqdZhy9NfGluwTrzz8l7OHm/3ieGYSBXL2aQeA7jvBYs4a04WhHoxbGV
	 LW2i2qdzbbZ/azqtW6FXafTYCYz7YboQ1mOij6IBypoARc1MKf6yVwTF/sZyy3QjFQHYe
	 A42WXKGZRgPzC5zPVW28X8eWDjngjb76Cczg2+RrAb6ldv7WCb8La4UtYgoFEiFtBDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WYT5ZITO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C501606A32C;
	Fri,  4 Dec 2026 11:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WYT5ZITO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A76061F000C2;
	Fri,  4 Dec 2026 11:01:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382111;
	bh=C3RcM7uwnwmsLhhk2768w7gCmoC8tFotuAOBKnKyQiw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WYT5ZITOTBIkQHC+O5IDwWF1wUNCrxyq2fY2k42n3GSgaxpEjH3uQuGHvbd141bEX
	 KBuUKfC7cZG44KGku9NlXTye/15pJ0yyQP5iplWFBNwWXnG8ffxF28eB6MAOiESOa9
	 8+j5vgzj+m5YXvBQs+LXWGzDTUTv2Cj2FiEusGxQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marco Giunta <marco_giunta@outlook.it>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 276/703] ASoC: aw88166: fix backup restoring the RE value instead of saving it
Date: Fri,  4 Dec 2026 19:02:55 +0900
Message-ID: <20261204100635.119323699@linuxfoundation.org>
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

From: Marco Giunta <marco_giunta@outlook.it>

[ Upstream commit b0d43948d45bef795e4769b88179ba598382bc4f ]

aw_dev_backup_sec_record() saves the VCALB and RE values so that
aw_dev_backup_sec_recovery() can restore them later. However, it passes
AW88166_RECOVERY_SEC_DATA for RE, so instead of reading ACR1/ACR2 it
writes the stored value back to them.

Pass AW88166_RECORD_SEC_DATA instead, as the vendor aw883xx driver does.

Fixes: 94e412c28e61 ("ASoC: codecs: Add aw88166 amplifier driver")
Signed-off-by: Marco Giunta <marco_giunta@outlook.it>
Link: https://patch.msgid.link/SN6PR19MB230389321D29F0C88582B4F6FC452@SN6PR19MB2303.namprd19.prod.outlook.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/codecs/aw88166.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/aw88166.c b/sound/soc/codecs/aw88166.c
index fd488fcd214fb..d0806d25d3a5a 100644
--- a/sound/soc/codecs/aw88166.c
+++ b/sound/soc/codecs/aw88166.c
@@ -403,7 +403,7 @@ static int aw_dev_init_re_update(struct aw88166 *aw88166, int flag)
 static void aw_dev_backup_sec_record(struct aw88166 *aw88166)
 {
 	aw_dev_init_vcalb_update(aw88166, AW88166_RECORD_SEC_DATA);
-	aw_dev_init_re_update(aw88166, AW88166_RECOVERY_SEC_DATA);
+	aw_dev_init_re_update(aw88166, AW88166_RECORD_SEC_DATA);
 }
 
 static void aw_dev_backup_sec_recovery(struct aw88166 *aw88166)
-- 
2.53.0



