Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917303;
	b=cLFICPYwNlSiaeD19K7izv6ycH+VXZFx9b8wIzGGHC/ZRu5iDAUrMqhJpm1Zc6GPa4Mf
	 3bQoxcFXJP+vjzce8Y6+AJwDSRC4FuQpjdACB572kZrsJdK2Rruu10rV6gjrajNrac4Tk
	 5wJr3ZutjdThHPwvy5ISgy2QdQeQi//7GTGWqbtvd+NDkMcle4lSVbuFsnhZja/pMAvLx
	 ErhBLgIBStFvRW3oYZ/nMrUviVrIPdx//TgbO1/9IN9GFxfbcGfwi6Uhmo4h3pJTCWC2a
	 PKIN/eXiOuZzqlLcaSYiBqKjE3J3TNG5TwzdIKeyVNBmNXknLuwkmbcrng5qIMpx1Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917303;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n1pUfrKNNR0IggBU8uZKsYi/Tr+6zsC0x6NfhM7JUEU=;
	b=F75cAOJhA7JI+AMnjt5Ld8ZCohGi+7Qqvpqvt+jCTrc1uth/TAHPLJJVs28yb/1YE+z5
	 wA2orDgCWUyoA00KK1mIhrJUrmeKqKqTDJ1MMg24OgCa4wU8czdwDtlKEpjurzQU3j5lb
	 uI36sz5DKmnpSMv0sR+H7jVUvNQcuitjlQsPSMoVT+E+GRVVujH+8RLoNMtq6YXGq5rkU
	 A86e+PiiuvLA24HsydY34vCjfzyNKeKMFlNFm4AED7jG1dr11nSpE/IBYQ+tTPt14WOFI
	 H+Cq7/FX2Vps1KNANkqIehTpu0hliQ3phudqFqQ7skh/ORH+ZO50yeUU2xbnJJqe2cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1CmWUOX1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE372606A31A;
	Thu, 10 Dec 2026 15:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1CmWUOX1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31C6F1F00936;
	Thu, 10 Dec 2026 15:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917303;
	bh=n1pUfrKNNR0IggBU8uZKsYi/Tr+6zsC0x6NfhM7JUEU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1CmWUOX1IUBeo4ZhMOyFV4XhmZUpCRq6R8sp+NQGUGtJfifB+XcA9sP61rCAgAO+j
	 6ZR3srxSAkgYWNbpA+DNKNufGnSYScg7YKx9eIz6UJnJawbEV3fkJdf7IwfUNNmtqQ
	 nTl35ylvPNG7EXR71NFZIOEO/PP60/3lE3N8ANWE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 181/443] drm/bridge: lt9611uxc: report a failed firmware update as a failure
Date: Thu, 10 Dec 2026 14:36:24 +0100
Message-ID: <20261210134024.903127611@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

[ Upstream commit c8b47ff592436c2dabd8001c6a5e653f80a40e64 ]

The check after flashing is inverted: memcmp() returns 0 when the read
back matches the image, so a good update is reported as "Firmware
update failed", with a hex dump and -EINVAL to the sysfs writer (and a
failed probe-time update for a blank chip), while a mismatch is
reported as success.

Treat a mismatch as the failure.

Fixes: 0cbbd5b1a012 ("drm: bridge: add support for lontium LT9611UXC bridge")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Link: https://patch.msgid.link/20261125-b4-lt9611uxc-fw-verify-v1-2-7aed8dec8018@oss.qualcomm.com
Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/bridge/lontium-lt9611uxc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
index 784266defe51e..292127088692e 100644
--- a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
+++ b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
@@ -791,7 +791,7 @@ static int lt9611uxc_firmware_update(struct lt9611uxc *lt9611uxc)
 		goto out;
 	}
 
-	if (!memcmp(readbuf, fw->data, fw->size)) {
+	if (memcmp(readbuf, fw->data, fw->size)) {
 		dev_err(lt9611uxc->dev, "Firmware update failed\n");
 		print_hex_dump(KERN_ERR, "fw: ", DUMP_PREFIX_OFFSET, 16, 1, readbuf, fw->size, false);
 		ret = -EINVAL;
-- 
2.53.0



