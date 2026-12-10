Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914480;
	b=OGKBGUtnqZkTrpzjHtQsMEoB8/bP7NCmj7ILELGPVrUiyPpjfdq3yNOQ18cC0hv3DZRZ
	 hjbQnTA+vQBlv/o+OiJh6hdrDBLWYBGU89hUCuhGfzqDMN28TvrKU4pUSFpioeuuvVX3c
	 lWzoiVobmT3/rrBujgTm8l7Hae2chgHEuS8PeVeEc0dzoD/molALAB3sJdJLh14NXF/gR
	 JIw6PvxEfn+4iMicsxIOPnz+n/8LIq2Cwj3Q+EQHkfjd9ecawP5/HbU5348F06Kp4QO8w
	 pGRryJUu4/H4yQLEe7JxI2gD2xZZjt5PO4QH7yxCMjbq8XlQnDlhYLNMhXKvSWLsPbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914480;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d5Lx4cj6bwdAcucJiJEL+gIwTVlGL+DxWg+sKdILF9o=;
	b=G5+WAAHBDMDE7F6NLPRMvTOVpGgT10eCtEn8C0P208uTLiK10MdvM/BrwX7oWyg5NiN/
	 v/hvQqU6HJpyrQNXxFaJgC09IG/s0zHezltANrtN06uPv91lr2KdqCtUatrnlNOEg9VMc
	 cGkqld4pr/8JLOYfd7mohcVKWcGo/CkSXcRCq/waLli0lt2N5uZdf4CwGuDsqnFnpGoUW
	 +lkHQjan6exJpStZiKownICF7l0+gNAORLiYn6OsJNVjXlkkz853efIJ4470ioB739tlr
	 2NlWdf0S9+7xDqY9iWFtGv4Qe5sCpVZnFUVtRfH6+abE0zGCgciiAG0SWo1+qzW2CwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0Rx+NyGj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAFB606A329;
	Thu, 10 Dec 2026 14:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0Rx+NyGj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBF9D1F0092B;
	Thu, 10 Dec 2026 14:54:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914480;
	bh=d5Lx4cj6bwdAcucJiJEL+gIwTVlGL+DxWg+sKdILF9o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0Rx+NyGjt4g1kWhDG5yKCz7DHL3IA1w44xdoNiKZ1nj1gZ8DqEqgu7kZPcwi2sfWx
	 QVblJC0imyeVo/G9vGLDw99vm45M3XeUfwKSz/I/cTciDsVyuy4E9BnQmND1ziNrdJ
	 TTeTQc/nClrxZSsQKBxO722jTsHp2Sbxqji5FNis=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 283/592] drm/bridge: lt9611uxc: read the flash back in read mode
Date: Thu, 10 Dec 2026 14:35:54 +0100
Message-ID: <20261210134039.633638344@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

[ Upstream commit 4b11f7eec892cbe1cf8cf45df3cfa6f16cd163e1 ]

After flashing the firmware the driver reads the flash back to verify
it, but the read-back never switches the flash controller from the
write setup (0x5e = 0xdf) to reading (0x5e = 0x5f), so the data it
gets does not match what is in the flash. On an SM8350-HDK the
read-back differed from the image although the bridge came up with
the new firmware afterwards.

Set 0x5e to 0x5f before each page read, as the vendor driver does.

Fixes: 0cbbd5b1a012 ("drm: bridge: add support for lontium LT9611UXC bridge")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Link: https://patch.msgid.link/20261125-b4-lt9611uxc-fw-verify-v1-1-7aed8dec8018@oss.qualcomm.com
Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/bridge/lontium-lt9611uxc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
index 748bed8acd2d9..6973ea2e95d79 100644
--- a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
+++ b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
@@ -606,6 +606,7 @@ static void lt9611uxc_firmware_write_page(struct lt9611uxc *lt9611uxc, u16 addr,
 static void lt9611uxc_firmware_read_page(struct lt9611uxc *lt9611uxc, u16 addr, char *buf)
 {
 	struct reg_sequence seq_read_page[] = {
+		REG_SEQ0(0x805e, 0x5f),
 		REG_SEQ0(0x805a, 0xa0),
 		REG_SEQ0(0x805a, 0x80),
 		REG_SEQ0(0x805b, (addr >> 16) & 0xff),
-- 
2.53.0



