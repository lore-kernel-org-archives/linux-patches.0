Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442682;
	b=V1d94WaioX6jN1FPq/AGv9OQTKA0Yf0Ku5YdL+XOdoypjyEbq6vzZyJcqI1iEOUlvpCY
	 3g3ayi1CX4q+cAsDSO2sOLE2gkG9+yMIzjNrl2inw2EU6rSwtsobXXbNjwinpDuP7L+8G
	 xVuwh9PUd+KWBhvUNNQvFUD2oVgVPC1I46g6XYa9CmqlnXEG8bzvW8+DHmBO69qfzCc79
	 cZU+lqq6b1geQQtJ5EzAc1C++skgM5PnBRvULzVJFLcMdgMfqihLH9Iba8bvleAuAGynw
	 9/NZChv+AAiOqMh1xGrXce7JX3Gd53W1r6TzWQVynuQOJoW55FwMj5ROH/7f/SLs61Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442682;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wi1FMC5V6+5nj11qor7P7jWOYbUBuNoOYDqF9pQa/7M=;
	b=VTqsYyILhGqlDoaFewVAT1B3rClwFG70QgACzTyo00Ps2+QRlvWoTWVOnGTzWGHaJ40N
	 4HpaLo6k5J1WxQzqNKMH1QYLJAph4TtW+gGAlppjVwCapejMxxpJXi+ih3XKAc0bWWZog
	 WFUSDQjQPfUcgzSdmyqTKixGZ2VtdAM+dPxw/tgcmJJimsEw3oXXzqOw/eHE4oZ66FVCh
	 dieKvPWcZMw5S7Ky9FkbVp7l8C4/4lnVwEKKK9BJe8JBtL8c56h7IJIj2MQdDzcaZoiIg
	 PpzOQffTe3yQ3xDJY0k1g4pXNFFNw63PFKbuok2KtSEnJpmo4RsZExSvYmaQryT6+/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PcxIphpb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A79606A31D;
	Wed, 16 Dec 2026 17:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PcxIphpb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2C281F00936;
	Wed, 16 Dec 2026 17:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442682;
	bh=Wi1FMC5V6+5nj11qor7P7jWOYbUBuNoOYDqF9pQa/7M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PcxIphpb7MA2VwSHUwIvuC1RZjxzOHWr2UiM2lu7BPd1qD/MfYUAUUNsJsxo70O+W
	 lwi1Cfykfh8oD6ywsKET21mxXCKOM7U+LEoPvS2hds5aesx03++HA3SjrOnnHu7veb
	 TnaV2fE8WYcfdxLE+TsWzfilXfYA1R69uxgokw+E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zinan Zhou <zinan@mieulab.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 116/631] drm/meson: constrain the DW-HDMI regmap range
Date: Wed, 16 Dec 2026 15:44:52 +0100
Message-ID: <20261216145257.160187546@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 5565f7777529f..195728c85e7a3 100644
--- a/drivers/gpu/drm/meson/meson_dw_hdmi.c
+++ b/drivers/gpu/drm/meson/meson_dw_hdmi.c
@@ -100,6 +100,8 @@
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



