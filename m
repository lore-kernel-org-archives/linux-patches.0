Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911021;
	b=sy4rXVepV6bjB54Km/UFVCMcxPEDvKElPAlku5GxT5of3xS/OMDr5UBfl9ecJrn6Adwm
	 Zone4HDUoEmPlPpfeG1hdhEzUZmdMLcuBb0HE4z8p/JIi90/Welycdd6WClDmqOgVW9ay
	 rKdIbkWF21WmU+BSfdQgy9TH38enJVYuNzqbaODisDhyX8L59TE2SQzBTagp11k7mRhwD
	 KF8F00OO8f8GWg6N15dm4bWom+6iThGINVam3t4zqfWxwa5J78X/L/8GGi9RCrjjpXHRN
	 pQXY4W4toHth6DlVrrc0Dx/KKK7AJxF21tlVN9SDD5t33KjaU0Vgkc/d9FQBNt6yGSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911021;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yHRNSfCeRJGlI7n0N2KbEYOn7XoY2s6zhVuzBHcITh0=;
	b=ZXGE5LJGLRQuASlPsIuBkshr0x+KsCKvV8DYHOMcSvWfLEnzuudan3JnJT8vLBLIc19D
	 uS9+84mnX7UVF4gy7x95lPO92oIvQHH2RjKYnFVFwogsCbRRpd4hiprUnjpMN1jfanSJT
	 +0RlbrOwHVTiO/WlZR9ccCQH1KCoiXciaN48C88grxxppVODwVLTyP5P3Z8SKX/8Ry18i
	 JqBeZmCQ8BBZI164TPREvVqlj5sIxoepdjbEZcI//5WFgCwIRcbx0p+GdaY/FB/byVawl
	 EuIJIxZXc289jUDsGB2XDTifz1tGPA/lf827Oo6plHXKiOag6UH97/LJmMkipv+17yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SIZCxiXv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2712B606A31A;
	Thu, 10 Dec 2026 13:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SIZCxiXv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4FC71F0092B;
	Thu, 10 Dec 2026 13:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911021;
	bh=yHRNSfCeRJGlI7n0N2KbEYOn7XoY2s6zhVuzBHcITh0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SIZCxiXvbnF2VbbEDWq27b5YO22x/UkX0O3wPBM2vbi674+SgabzuJhI150B8ErD3
	 EkrHquRHMdS1oFMxt5tae+2HfavlJVZzClyVJ4DxwhjENAWqYykFkHx+DXJ+F2AN8E
	 y5FBhyqemIUX0yWG+YJso9WSHnSqEPrMq8a3XMno=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 318/509] drm/bridge: lt9611uxc: read the flash back in read mode
Date: Thu, 10 Dec 2026 14:37:45 +0100
Message-ID: <20261210134031.782716902@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index 42a6503cd0f9f..d417e6e10fc80 100644
--- a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
+++ b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
@@ -587,6 +587,7 @@ static void lt9611uxc_firmware_write_page(struct lt9611uxc *lt9611uxc, u16 addr,
 static void lt9611uxc_firmware_read_page(struct lt9611uxc *lt9611uxc, u16 addr, char *buf)
 {
 	struct reg_sequence seq_read_page[] = {
+		REG_SEQ0(0x805e, 0x5f),
 		REG_SEQ0(0x805a, 0xa0),
 		REG_SEQ0(0x805a, 0x80),
 		REG_SEQ0(0x805b, (addr >> 16) & 0xff),
-- 
2.53.0



