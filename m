Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912341;
	b=rFiwNxjVjViqTeqLigrtjt21ILmjBdnpVQBud4TxFUigxnJziNpEjkBX2vewU7SeAnwJ
	 5Idpx9UZDDxE43LEfd236OR8P40/4X/zz+wTeat7/KGnzwykOVIWMlM6hJYCaVfS5zaim
	 CRtnLj/tGYC4CzWMOGYKlDTr6yqNTq3NsePCJT1HWFjFY/qGrOu0Y0uJTlhWaQdKcwCUC
	 uixYEmcLbsC7Zd0OInUNAnXO9WAyEvZh5oKoHhgAhBsr5Ch4uIzLP6UF9NhiqrsL7trYh
	 lRS72a5kQZisvu4Jyun0HBw1L9MsJrvhY61l48DB+6QMR1cMzzML7Ko7Zp8Aw1grdIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912341;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jVWutcmTeGFZ8h3N4nBIXNw9FjD/qkgR1dsw5Hl4H/k=;
	b=yt3qCNtok+kVaL34OnUNBNfR6SWTdbR11MaNaiArq022xifxj6ay3GvkE/R8Um7njRsG
	 SNrG2xKZq0waixbh6TzS+BCXHbr2mLxyn8CLFOFG66nkd7ci3y2RB0VAZTt2eihKuLm4N
	 E1Y6fvEYYuYXqevg9644ZvnJH8df6Xa8WCpDfRUBKyP8CSOUUsYp7btHt2ADBmnSEEfdz
	 eFxRwoq0MICr9Va6CoBLy2ghQXms2yGPe0LybiGy7uASl3Tlxyn6WYM366/QzdVDF3itl
	 L8cm1/plcZPWobvnLpkRKkvCZXVSfeO2bgE7+Kfz0kMnbJGUG6HLTi/gdS6N286xZeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pJzT01bw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B529606A31A;
	Thu, 10 Dec 2026 14:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pJzT01bw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B699A1F00936;
	Thu, 10 Dec 2026 14:19:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912341;
	bh=jVWutcmTeGFZ8h3N4nBIXNw9FjD/qkgR1dsw5Hl4H/k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pJzT01bwQgw1yFN1Hs8HGG3bSYNueucsviA58KsIOLUNAkG6Zy6QiopgcA6EJPdoo
	 uegRLNErk9XkMGvXG7ix8M0YL98UgVJPZsS8BEtN3iXGgFnQSBUu/kcWV+XNfLl+d5
	 7DMQHeJFOM9LLIZ4OQb0hz/vAmO+kGQlVUhtKxjU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 281/588] drm/bridge: lt9611uxc: report a failed firmware update as a failure
Date: Thu, 10 Dec 2026 14:35:53 +0100
Message-ID: <20261210134039.302640685@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index 685616f2d1521..3160c71d1a92d 100644
--- a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
+++ b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
@@ -713,7 +713,7 @@ static int lt9611uxc_firmware_update(struct lt9611uxc *lt9611uxc)
 		goto out;
 	}
 
-	if (!memcmp(readbuf, fw->data, fw->size)) {
+	if (memcmp(readbuf, fw->data, fw->size)) {
 		dev_err(lt9611uxc->dev, "Firmware update failed\n");
 		print_hex_dump(KERN_ERR, "fw: ", DUMP_PREFIX_OFFSET, 16, 1, readbuf, fw->size, false);
 		ret = -EINVAL;
-- 
2.53.0



