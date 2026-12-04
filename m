Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380368;
	b=DrpxVS5xvYZCBS7nNHLr35NwuzjopZ0Sk2GlmubyrpqRPBtoVjJYfqy1bVmLvQC8Mvag
	 Z0e2atXtsR5flwZWeQOO3WbvQ8JOHxvQRLOPMBa5cpjyc79EtUjJuxeqc1c1h4nXGqeuq
	 JibE6SUAXLmBxpiEaoduCtQMT1JPcAxbkaehjTntTRWIHiPWwe/yijRVUEovjzgNawnT4
	 luYScfDHC+QLPsYSN9ktcEiyrbWJCkfwpF9wntKaFrO/f962X8x4tLh1QkSqNoQRelM6T
	 qJPaqYSwluMHn6rWHHvNyLYm1H3jMUA1zzsso4oa/T0WSh1m8IHTSdb2Hjm5AxkDI1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380368;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n5KqYXu5D0/aDM3d9It10rVrxJUltstQ7V7hwsYlaGc=;
	b=ZyxQcORjFgHzclHpt4fwTTZsfGk2ZzEeCWEwk60N69a4NQhxUTSO9onn8exjRggtGdQf
	 yzmjz4DdAPIP/2fggUk9FDOFTm9BSObZQO9yniL+yhbDx6i1ck/orYuuV5Ko4IViEfE+s
	 MEjnVJ1sD5euFfhYByyJPqK3naQF/IB7PkCbYf8+hmncYKXz5DhOUUMDl8VXjXkTnzu6D
	 KjhNd+Q0bmTLReIfoe/V+LkOm48ik7sStVeOSZlrTE1HhJTj3BjbIXbrdrd5GoSIiNB5T
	 hRraxPJt8yhC0f0xAPp7Axg/0HrrWxAIeqhPHRfewcHB9BfuQxyb3MLg81E5DhWujHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hCxqk1fD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8617606A332;
	Fri,  4 Dec 2026 10:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hCxqk1fD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1F981F00A09;
	Fri,  4 Dec 2026 10:32:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380368;
	bh=n5KqYXu5D0/aDM3d9It10rVrxJUltstQ7V7hwsYlaGc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hCxqk1fDGhKdemraxQEafwXp61QW7XTCb3ZLPwMhUeXtmGXI9aU54Q0sTXkFChmxc
	 85oI9JWWf9iw9CegFT4BIfgxZfIkf74nib9z9zFIuNZ/+bwatxkxUEf3GjWTbyiOTc
	 jri2pQMYRYe3lilR2tvO7NrBNrDVnMlDCPSHHqxM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marco Giunta <marco_giunta@outlook.it>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 243/742] ASoC: aw88166: fix backup restoring the RE value instead of saving it
Date: Fri,  4 Dec 2026 19:01:47 +0900
Message-ID: <20261204100641.520963341@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
index d2a138211c596..010a74ebc99a8 100644
--- a/sound/soc/codecs/aw88166.c
+++ b/sound/soc/codecs/aw88166.c
@@ -404,7 +404,7 @@ static int aw_dev_init_re_update(struct aw88166 *aw88166, int flag)
 static void aw_dev_backup_sec_record(struct aw88166 *aw88166)
 {
 	aw_dev_init_vcalb_update(aw88166, AW88166_RECORD_SEC_DATA);
-	aw_dev_init_re_update(aw88166, AW88166_RECOVERY_SEC_DATA);
+	aw_dev_init_re_update(aw88166, AW88166_RECORD_SEC_DATA);
 }
 
 static void aw_dev_backup_sec_recovery(struct aw88166 *aw88166)
-- 
2.53.0



