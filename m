Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439919;
	b=kiZoEUCU8euoNNQQPAXUVqvb8L4TNvqx5ToPMMFcRLy9+Ulj2Zse/jhMN7heIou+p8Pk
	 /BNVfQKMUIljNsVlpbj2og1TsmP2ABew7UVML1rhcfzyg33ZJ4tFRK6/w1eAf0aaQzMfO
	 kfCqP0yTSnZd1VV2Gl1WGEoyXPx6008hiUKKzySxcv9bEhf9CS2NeotkT8fvUD80fd0wU
	 jgFD6IJVk4UQL39qjpEG7YdTPOUifgl6vuiqQzLaqmTM/lGDpCR+PG79rBf1M1ovhuIja
	 xS2oSfhqnV+URENqyrzNKfwrXb5wPWb016fP2YsJlBFxzZbtMCQYVeKTj8+TCTznyDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439919;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=po/gOY/xOiHh1G6RaFix7K9EWT9+mbyeOyVili74hs0=;
	b=GK4sNTnufVQv55J5qU03xSDrV8VZb0cZraStyCrwOEgxR5TEv5D8f7yxaS9W5HARHKhP
	 KAqk4bYxGtshQk6/8xKNEdGl2JApoud4tpaRGBSfTCP31xrmJyp4uPGz35kWsknLxvfgv
	 0dg34dzRzkfkS/yKMfLjidda5PFdp5FudItFIsXSa3q+Znndu2l9cg391GO03yrCvX+q2
	 uYz95w3P5Uu6A8UNrRVEMrNWgbBFMkePpi28RFzz8X0gIEYm1s2JcRr9IppkreGWjR58d
	 OsZTd9UagFiBK3g/uOlCvpxZo+G029CKClLSljXQGiIHVkm9eWL5OL6E8QgcUaC6JwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=THPZFh1b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429DD606A31D;
	Wed, 16 Dec 2026 16:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=THPZFh1b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 936461F01566;
	Wed, 16 Dec 2026 16:51:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439919;
	bh=po/gOY/xOiHh1G6RaFix7K9EWT9+mbyeOyVili74hs0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=THPZFh1blGU7i+lKVcFxN2PYbLGgsPBEXLomDMs4+GoWlqBAFCrtIibf6/Efjlmm+
	 9erGbB0DgrOTPEmsdjp/Xd7L/dfCPCn9MrLIdqFvgTKU53bDN849P7ddYTwn4oOwve
	 gJaUFThxOXcp+d2lnjDM8xVph8zPF9Twlqmxg/Uc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Leonard Lausen <leonard@lausen.nl>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Finley Xiao <finley.xiao@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 841/986] pmdomain: rockchip: Manage the RK3576 GPU domain supply
Date: Wed, 16 Dec 2026 15:51:40 +0100
Message-ID: <20261216145349.082240215@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -170,7 +170,7 @@ struct rockchip_pmu {
 	.need_regulator = regulator,			\
 }
 
-#define DOMAIN_M_O_R_G(_name, p_offset, pwr, status, m_offset, m_status, r_status, r_offset, req, idle, ack, g_mask, wakeup)	\
+#define DOMAIN_M_O_R_G(_name, p_offset, pwr, status, m_offset, m_status, r_status, r_offset, req, idle, ack, g_mask, wakeup, regulator)	\
 {							\
 	.name = _name,					\
 	.pwr_offset = p_offset,				\
@@ -187,6 +187,7 @@ struct rockchip_pmu {
 	.clk_ungate_mask = (g_mask),			\
 	.ack_mask = (ack),				\
 	.active_wakeup = wakeup,			\
+	.need_regulator = regulator,			\
 }
 
 #define DOMAIN_RK3036(_name, req, ack, idle, wakeup)		\
@@ -227,7 +228,10 @@ struct rockchip_pmu {
 	DOMAIN_M(name, pwr, pwr, req, req, req, wakeup)
 
 #define DOMAIN_RK3576(name, p_offset, pwr, status, r_status, r_offset, req, idle, g_mask, wakeup)	\
-	DOMAIN_M_O_R_G(name, p_offset, pwr, status, 0, r_status, r_status, r_offset, req, idle, idle, g_mask, wakeup)
+	DOMAIN_M_O_R_G(name, p_offset, pwr, status, 0, r_status, r_status, r_offset, req, idle, idle, g_mask, wakeup, false)
+
+#define DOMAIN_RK3576_R(name, p_offset, pwr, status, r_status, r_offset, req, idle, g_mask, wakeup)	\
+	DOMAIN_M_O_R_G(name, p_offset, pwr, status, 0, r_status, r_status, r_offset, req, idle, idle, g_mask, wakeup, true)
 
 /*
  * Dynamic Memory Controller may need to coordinate with us -- see
@@ -1294,7 +1298,7 @@ static const struct rockchip_domain_info
 	[RK3576_PD_NPUTOP]	= DOMAIN_RK3576("nputop", 0x4, BIT(6),  0,      BIT(22), 0x0, 0x18,    0x18,    0x18,    false),
 	[RK3576_PD_NPU0]	= DOMAIN_RK3576("npu0",   0x4, BIT(7),  0,      BIT(23), 0x0, BIT(1),  BIT(1),  0x1a,    false),
 	[RK3576_PD_NPU1]	= DOMAIN_RK3576("npu1",   0x4, BIT(8),  0,      BIT(24), 0x0, BIT(2),  BIT(2),  0x1c,    false),
-	[RK3576_PD_GPU]		= DOMAIN_RK3576("gpu",    0x4, BIT(9),  0,      BIT(25), 0x0, BIT(0),  BIT(0),  BIT(0),  false),
+	[RK3576_PD_GPU]		= DOMAIN_RK3576_R("gpu",  0x4, BIT(9),  0,      BIT(25), 0x0, BIT(0),  BIT(0),  BIT(0),  false),
 };
 
 static const struct rockchip_domain_info rk3588_pm_domains[] = {


