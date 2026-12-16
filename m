Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433321;
	b=jy+oKbehLxCs4vGF1E4uSveq8V1MiNl8Lf8Am64y2dYl0JiEJVKEd/ak6JQZE9+Aaqps
	 wUMFmb/IstpSLd6VbVBi1KZI3Zj+4woCyO11EyOFSEDLOtcdBPdOLAhyeNNq+10MhR+J2
	 Ub0gJHFIuV7YRe8UEFk2qqRd0c2kLhXRs1kGuM1Hk0QgyYwo3RFP9NJOQ+mtN3W2yFHQH
	 PMXW0i7Uq7dzAth9MxXDhh0l4ngjzytuaQZMVrukqgu4MQgGPMWa6+peOgF3yvaEjnnjm
	 MZoZYYfBUOmKWCqujSpRdfForWCs+4k5+z7T9hSuOpELDvL20JU3pd3qbzXp0QfrsyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433321;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sDNEPgopn67Is7DDOTcrq5dQ+sCqLr8UOPlshnXtJuo=;
	b=SNbnFgtndvXEJmLH8rSwpIIblnL5aA1CJ6kzUHcwydgWqrExyFhuFzSyarlnUuo/+8t1
	 MzTcer/3rmCSNJ6gprWWj39l3hvq/G9ewvR+WdhV4KDoPAv/w8Of7xjfEHTwt75KFg1PN
	 hLBMjQDPW1MCLzzmyg70gseT9cg4CwVeqIvOJLyxJCWiRGrL3CUTwJsDWH+Fy9d4UJu7L
	 HlQM6P8hKfxN7ycWbKh4std/poF0oLiiSkXZzkvjq8Otg+vufwMAmnaigj8ipTOlC3564
	 jFemp+qLUeINuB3OZbRoT6U6ioeIRwm0JASJZsxdc+KKInWH4iKcVMwBJn/ULwMvVMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SIf7A44q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D63E606A31D;
	Wed, 16 Dec 2026 15:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SIf7A44q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF8D61F00936;
	Wed, 16 Dec 2026 15:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433321;
	bh=sDNEPgopn67Is7DDOTcrq5dQ+sCqLr8UOPlshnXtJuo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SIf7A44qZXm+fhfx31/HyBkoZJGITeDMOvmI3pDStTGPIaVZUO0uhS8ssJCamq9uE
	 BzTrd92nrxS+WHXeFDadU/GNGwGDZQaujTy1lyvoCEQWdXny924flZ/Syci9fPBF+f
	 B5Hz1bRkGFi2/wHcOle7lq4xLHeTp6B2zeAtQec4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zinan Zhou <zinan@mieulab.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0114/1124] drm/meson: constrain the DW-HDMI regmap range
Date: Wed, 16 Dec 2026 15:37:35 +0100
Message-ID: <20261216145345.471160806@linuxfoundation.org>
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
index fef1702acb145..1004108fb7ca2 100644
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
@@ -564,7 +566,7 @@ static const struct regmap_config meson_dw_hdmi_regmap_config = {
 	.val_bits = 8,
 	.reg_read = meson_dw_hdmi_reg_read,
 	.reg_write = meson_dw_hdmi_reg_write,
-	.max_register = 0x10000,
+	.max_register = HDMITX_DWC_MAX_REGISTER,
 	.fast_io = true,
 };
 
-- 
2.53.0



