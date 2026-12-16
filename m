Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436290;
	b=OTKcCXpPsuTSRp5NKnLnCMsKzbb+VNQohn07bFFBJqIoZsRLHt6zvx3C293UoO+hGDkO
	 /3L9gXS5HGnb1J3vTEVyMCfDP/QtWNkO5lyUD5xH7le768rpvcJntMjJ5YffmhF13JlXd
	 22i99MN9ET/OMLTb9kWzq0MwGp7TloRg4TLkO4cQLsi6WUehEj920Z3wK8db5Ph5lb+V5
	 aWTqntISE8oN6D17qaWuO7EtcIBXRTOMBwM28CCtS+8kaDi7HcR8uKXNS5eABEV4/QQpd
	 HdEO9246v3BYj/RFI/XMONwQxRwYbVZE6MTdGDSmnCJMGZjsNwWqeywukyxJX6D7bfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436290;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gHjAIrj60MHrwxv4u9HJqwO0Ubz04qWfJt8idjImTHI=;
	b=wEHkc8N96gE7UoXRolg5hu1A9lIIZP4c494FIib3p2CyrXEEbfJPM4o7LaJwXjRHoXgq
	 zcAapdOCa5AarMZg5XlJ+yEljD8C6MNVdVz46Hi9hk10xl/ah3J7Zleljgr77P2M9P2Z4
	 sK7fe0cifM5spV3EDFPrvp8RnrIIfV1SRzSRp0OvgwpQnBy1mUSQoZP46PoFlVSFFPXh4
	 R8eJlx687UvndcOQoCcDwiBMPhcD2eOO9PZoLQFQFM35Z70fmffCcLfHk0Bj8viFOrx9O
	 u4ErEqHIO839sizLhOIEYKmwUQFNqMHKnJ3Ba4ATtJ25dbNOt1pfANPsIoQH7NJIXSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="0cwqM/Lf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B114606A338;
	Wed, 16 Dec 2026 15:51:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0cwqM/Lf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF9DE1F01565;
	Wed, 16 Dec 2026 15:51:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436290;
	bh=gHjAIrj60MHrwxv4u9HJqwO0Ubz04qWfJt8idjImTHI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0cwqM/LfVsxme4cFh+bGORbAr9RsxAm94MUQ6yxR4xUg4lNdf6dpRHtjuvQ8qRJiH
	 AQRwF2wPliOD/k0kOy0p6g8S78k7OHZbiCBMogY0JBHiuHsBVGEIEyPEeL03k30kP6
	 mTHdQ8XV3PGLss5uxQMdcxmnFsEQ5+zGLnYqW9kE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Leonard Lausen <leonard@lausen.nl>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Finley Xiao <finley.xiao@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 1003/1124] pmdomain: rockchip: Manage the RK3576 GPU domain supply
Date: Wed, 16 Dec 2026 15:52:24 +0100
Message-ID: <20261216145407.903231070@linuxfoundation.org>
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

From: Leonard Lausen <leonard@lausen.nl>

commit 8b2e3ed31c3de15e8049f533956f6588b93c6a3a upstream.

On the NanoPi M5, boot hangs during Panfrost initialization. Before this
fix, booting required blacklisting Panfrost on the kernel command line.
Loading Panfrost after boot reports a GPU power-domain acknowledgment
timeout:

  failed to get ack on domain 'gpu', val=0x113ff

Add regulator support to the RK3576 domain descriptors and mark the GPU
domain as regulator-dependent. This lets the existing Rockchip
power-domain regulator handling manage the GPU domain supply.

A corresponding domain-supply property is needed in the board DT.

The regulator-capable descriptors are based on the regulator support in
Jiaxing Hu's pending RK3576 NPU enablement series, without its NPU settle
delay changes.

Link: https://lore.kernel.org/all/20260924102135.92217-10-gahing@gahingwoo.com/
Fixes: cfee1b507758 ("pmdomain: rockchip: Add support for RK3576 SoC")
Cc: stable@vger.kernel.org # v6.15+
Signed-off-by: Leonard Lausen <leonard@lausen.nl>
Reviewed-by: Shawn Lin <shawn.lin@rock-chips.com>
Reviewed-by: Finley Xiao <finley.xiao@rock-chips.com>
Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/rockchip/pm-domains.c |   10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -185,7 +185,7 @@ struct rockchip_pmu {
 	.need_regulator = regulator,			\
 }
 
-#define DOMAIN_M_O_R_G(_name, p_offset, pwr, status, m_offset, m_status, r_status, r_offset, req, idle, ack, g_mask, wakeup)	\
+#define DOMAIN_M_O_R_G(_name, p_offset, pwr, status, m_offset, m_status, r_status, r_offset, req, idle, ack, g_mask, wakeup, regulator)	\
 {							\
 	.name = _name,					\
 	.pwr_offset = p_offset,				\
@@ -202,6 +202,7 @@ struct rockchip_pmu {
 	.clk_ungate_mask = (g_mask),			\
 	.ack_mask = (ack),				\
 	.active_wakeup = wakeup,			\
+	.need_regulator = regulator,			\
 }
 
 #define DOMAIN_M_R(_name, pwr, status, req, idle, ack, wakeup, regulator)	\
@@ -259,7 +260,10 @@ struct rockchip_pmu {
 	DOMAIN_M_R(name, pwr, pwr, req, req, req, wakeup, regulator)
 
 #define DOMAIN_RK3576(name, p_offset, pwr, status, r_status, r_offset, req, idle, g_mask, wakeup)	\
-	DOMAIN_M_O_R_G(name, p_offset, pwr, status, 0, r_status, r_status, r_offset, req, idle, idle, g_mask, wakeup)
+	DOMAIN_M_O_R_G(name, p_offset, pwr, status, 0, r_status, r_status, r_offset, req, idle, idle, g_mask, wakeup, false)
+
+#define DOMAIN_RK3576_R(name, p_offset, pwr, status, r_status, r_offset, req, idle, g_mask, wakeup)	\
+	DOMAIN_M_O_R_G(name, p_offset, pwr, status, 0, r_status, r_status, r_offset, req, idle, idle, g_mask, wakeup, true)
 
 /*
  * Dynamic Memory Controller may need to coordinate with us -- see
@@ -1332,7 +1336,7 @@ static const struct rockchip_domain_info
 	[RK3576_PD_NPUTOP]	= DOMAIN_RK3576("nputop", 0x4, BIT(6),  0,      BIT(22), 0x0, 0x18,    0x18,    0x18,    false),
 	[RK3576_PD_NPU0]	= DOMAIN_RK3576("npu0",   0x4, BIT(7),  0,      BIT(23), 0x0, BIT(1),  BIT(1),  0x1a,    false),
 	[RK3576_PD_NPU1]	= DOMAIN_RK3576("npu1",   0x4, BIT(8),  0,      BIT(24), 0x0, BIT(2),  BIT(2),  0x1c,    false),
-	[RK3576_PD_GPU]		= DOMAIN_RK3576("gpu",    0x4, BIT(9),  0,      BIT(25), 0x0, BIT(0),  BIT(0),  BIT(0),  false),
+	[RK3576_PD_GPU]		= DOMAIN_RK3576_R("gpu",  0x4, BIT(9),  0,      BIT(25), 0x0, BIT(0),  BIT(0),  BIT(0),  false),
 };
 
 static const struct rockchip_domain_info rk3588_pm_domains[] = {


