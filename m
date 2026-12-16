Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444450;
	b=sVuQAj2qU3fsdplT3Kf54OK5ATcgmv2F/Mi0rvad+Fxt7IuZAeMNib8RQJSwMaVodmwK
	 LTMDNxeKfvhxc3CU8xaMuF23ChZGeWSc2+jz6jBfgIpgklmvHRy6wZBjm+jkqm90As2zj
	 cyEGri5N1CSIf+rP80lvkf7PADe0xW+d5OeJnNV417jpAQw7kCMQs8uSH5J/5b8a+VPE+
	 ZMUXv2aYPmWlp/MNE7mqe/DEGRpNfrvM/6n8MR5s45O7+vOu96cY/1KHKrW9HXuJCDzgy
	 9ah/gb0av0UFLXsZcOyotKRcTwJLHLJv0dQSK6Cip4XLGv99aX9VQqzIX/E7BHhoEOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444450;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B8N+czWJhI2rBG8jwkRpNlfkYClhyv2Rl6CJ63K1/Ec=;
	b=Mj7k4Lo5+Zxd+ivUZiwOCmgnAfmL7/VjqYHBZbeVLr1y2s/8FEP+eZHOC0aR6MInHcIu
	 EFu6qtXfnikGVKTf/uFkHWj8oMZ/kLgZ+xiW1HVDIvGR6hx6gyIpdPMmkCZLIvIi/X2yZ
	 QE84LKnyQJfZSbJmpIWKQe5oTYO0mvJYkVvtVgY5j3mk311bMsQiBj9gibrMl/2rQKqVw
	 vXjsLRhU71OZ2hTLyGlMb2eZhpxIsqPih9sUZIixptoTWnX5lAj1cJ3LpmsKD0cco7lyZ
	 Iv3wA5r7J3KKVKB9U2tfyW0azDSxqImUsvmR4rvYM55TcWOt/8Etjz3iY5j6XjmxIOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wydPAaKG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8468606A33C;
	Wed, 16 Dec 2026 18:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wydPAaKG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E5D41F01562;
	Wed, 16 Dec 2026 18:07:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444450;
	bh=B8N+czWJhI2rBG8jwkRpNlfkYClhyv2Rl6CJ63K1/Ec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wydPAaKGmNTFhQXE9Q0ie2/yTkal6Vb5dzXG1wSxzNj/dKT3fuIvlTKW3KXDWxskr
	 +uAN/cI5MnoNsH1lm9OGqwwZBDaXY/LWjkPW8TJP9sMYJbAiAYwRrT+mPyPQWL+KVH
	 fYCvTvygzxhytlx+TM+0s76nhkG1D8uegaUa87LQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zinan Zhou <zinan@mieulab.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 112/540] drm/meson: constrain the DW-HDMI regmap range
Date: Wed, 16 Dec 2026 15:46:09 +0100
Message-ID: <20261216145249.132641997@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Zinan Zhou <zinan@mieulab.com>

[ Upstream commit 8ae1fdeacbe4c5b690e0bd4eba43003bd18f6079 ]

The DesignWare HDMI regmap declares 0x10000 as its inclusive maximum
register. A regmap traversal can consequently read one byte past the
directly mapped G12A 64 KiB resource. It also treats the Meson TOP window
from offset 0x8000 as DWC registers. On the older indirect interface, the
address is truncated to 16 bits and aliases register zero.

Limit the regmap to 0x7e12, the last register defined by the supported
Synopsys HDMI controller. This also keeps register iteration below the
Meson TOP register window at offset 0x8000.

Fixes: 3f68be7d8e96 ("drm/meson: Add support for HDMI encoder and DW-HDMI bridge + PHY")
Assisted-by: gpt-5.6-sol
Signed-off-by: Zinan Zhou <zinan@mieulab.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
Link: https://patch.msgid.link/20260718090710.70534-1-zinan@mieulab.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/meson/meson_dw_hdmi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/meson/meson_dw_hdmi.c b/drivers/gpu/drm/meson/meson_dw_hdmi.c
index 2c8e978eb9ab9..c9fe01ed0d573 100644
--- a/drivers/gpu/drm/meson/meson_dw_hdmi.c
+++ b/drivers/gpu/drm/meson/meson_dw_hdmi.c
@@ -99,6 +99,8 @@
 #define HDMITX_DWC_ADDR_REG	0x10
 #define HDMITX_DWC_DATA_REG	0x14
 #define HDMITX_DWC_CTRL_REG	0x18
+/* Last DWC register; direct layouts place the TOP block at offset 0x8000. */
+#define HDMITX_DWC_MAX_REGISTER	0x7e12
 
 /* HHI Registers */
 #define HHI_MEM_PD_REG0		0x100 /* 0x40 */
@@ -578,7 +580,7 @@ static const struct regmap_config meson_dw_hdmi_regmap_config = {
 	.val_bits = 8,
 	.reg_read = meson_dw_hdmi_reg_read,
 	.reg_write = meson_dw_hdmi_reg_write,
-	.max_register = 0x10000,
+	.max_register = HDMITX_DWC_MAX_REGISTER,
 	.fast_io = true,
 };
 
-- 
2.53.0



