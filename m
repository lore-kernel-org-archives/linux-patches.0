Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870130;
	b=icYhS6tZFVKNwJbbUjjWx2WZ+wXMS3KWf0RQtSV4g+73S0cgykstcFkhtIF5ggZiQDTr
	 cg6g3bTlPF4eqmGnIvGOrfC+Yfa9+IeOkaCjdy646YWEDC30vtx2ikwFg/ZhyNcZlDVJE
	 IDGURO50zbMgJoZQuocYFcpsdMGmLedb0h2hvmR5a4XjQ/cWgTfU1nxV3IuCsVRrJcmCT
	 OfGsFyf2o3VkgwniU3DXiy5Xv0ouxffMsMlY0vOIGX7/KTkVK7p1S+IxGMx3UEUi7ZNvX
	 yJV0T5eK9nVmJsamUCrOG1VWMjCY93TwhY6wFeJqFjcpOl9pYIeaanDn5VyxmzSaS5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870130;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nqKWrDYPcE2yHWFlveGwMFqfdh0Ub25989gRE5wBI1M=;
	b=xGQQouy3BCB6eNeiLaaFe0kgg7yYzdTlR786zTqO2UM+NLS/tz62GfzSiDOreznTQot7
	 V/9z3LNadOcp8hcPrby/PhzOP5k3e1Dgg3a9emXk7mybkyzlnL/xmUEktvFG8BDYCGPxx
	 OgUlROAqSWb8mwpL2dJu8jcMFyZmGo2uPXMQhDrbEZsEKzrKzStaAhhJDIUIVht0v3odd
	 IOGWTKSS46Yto9EymRFh48a5+5eDuaHZlhxGzNBJ2Y28tDOIrAGqCtjRO82ZIW252G/ur
	 R+raBdYK/Xpll7st3DRVX8IqFHi1gOzhVCF/MzQwqNpQQcD92+R4JVkU85iBXN+m64A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="XovRth/B";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C08606A31A;
	Mon, 21 Dec 2026 16:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XovRth/B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A0C91F000D9;
	Mon, 21 Dec 2026 16:22:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870130;
	bh=nqKWrDYPcE2yHWFlveGwMFqfdh0Ub25989gRE5wBI1M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XovRth/Bl6LDW/NvEkBxab1oQkxky+Ut04DyJ/gJOxUMHnb4Iiv9/uQSAQ+3E5sId
	 EYRP+9YffRpogCccga9SzUtaSXsVD7D/SHN6zre4DVGzOMwfirM1VwTreje68z//lV
	 dBQHPIw4BDI/pPPxc9CjpfNqaF1fsMF+wRwcIZQk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuanshen Cao <alex.caoys@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 311/336] pmdomain: sunxi: support power domain flags for pck600
Date: Mon, 21 Dec 2026 16:54:12 +0100
Message-ID: <20261221155110.610187930@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Yuanshen Cao <alex.caoys@gmail.com>

[ Upstream commit b462a227d8547d62b1f654bf80b3505a84746b54 ]

While bringing up the PowerVR GPU on the A733 (Radxa Cubie A7Z), we
found that one of the GPU power domains must be configured as "always
on." While the Radxa BSP device tree leaves the GPU power domain nodes
commented out, the GPU driver code contains traces indicating an "always
on" requirement [1].

Currently, sunxi_pck600_desc only supports specifying pd_names. This
patch introduces sunxi_pck600_pd_desc, which stores both the name and
its associated flags. This also (more or less) aligns the implementation
with the existing sun50i PPU handling of always-on domains.

With this change, individual power domains can now be configured more
granularly. In particular, the GPU_CORE domain in sun60i_a733_pck600_pds
can now be explicitly marked with GENPD_FLAG_ALWAYS_ON.

The patch was tested on the Radxa Cubie A7Z, where the GPU now functions
as expected.

Thanks to Icenowy for her support and expertise on sunxi and PowerVR,
and thanks to Mikhail for identifying this exact cause of the GPU
bring-up issue.

[1] https://github.com/radxa/allwinner-bsp/blob/cubie-aiot-v1.4.6/modules/gpu/img-bxm/linux/rogue_km/services/system/rogue/rgx_sunxi/sunxi_platform.c#L62

Signed-off-by: Yuanshen Cao <alex.caoys@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>

Replace the array of power domain names with descriptors that carry
both a name and flags. Copy both fields into each generic power domain
before calling pm_genpd_init().

Only the A523 is supported here. Keep its domain names and order and
leave all flags zero. Omit the A733 table and its always-on setting
for GPU_CORE.

This keeps the probe loop ready for the follow-up fix that sets the
controller pointer for each domain.

Stable-dep-of: 1f72ce5236be ("pmdomain: sunxi: pck600: Initialize pd->pck in probe")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/sunxi/sun55i-pck600.c |   20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

--- a/drivers/pmdomain/sunxi/sun55i-pck600.c
+++ b/drivers/pmdomain/sunxi/sun55i-pck600.c
@@ -41,8 +41,13 @@
 
 #define PPU_REG_SIZE	0x1000
 
+struct sunxi_pck600_pd_desc {
+	const char *name;
+	unsigned int flags;
+};
+
 struct sunxi_pck600_desc {
-	const char * const *pd_names;
+	const struct sunxi_pck600_pd_desc *pd_descs;
 	unsigned int num_domains;
 	u32 logic_power_switch0_delay_offset;
 	u32 logic_power_switch1_delay_offset;
@@ -161,10 +166,12 @@ static int sunxi_pck600_probe(struct pla
 
 	for (i = 0; i < desc->num_domains; i++) {
 		struct sunxi_pck600_pd *pd = &pck->pds[i];
+		const struct sunxi_pck600_pd_desc *pd_desc = &desc->pd_descs[i];
 
-		pd->genpd.name = desc->pd_names[i];
+		pd->genpd.name = pd_desc->name;
 		pd->genpd.power_off = sunxi_pck600_power_off;
 		pd->genpd.power_on = sunxi_pck600_power_on;
+		pd->genpd.flags = pd_desc->flags;
 		pd->base = base + PPU_REG_SIZE * i;
 
 		sunxi_pck600_pd_setup(pd, desc);
@@ -192,13 +199,14 @@ err_remove_pds:
 	return ret;
 }
 
-static const char * const sun55i_a523_pck600_pd_names[] = {
-	"VE", "GPU", "VI", "VO0", "VO1", "DE", "NAND", "PCIE"
+static const struct sunxi_pck600_pd_desc sun55i_a523_pck600_pds[] = {
+	{ "VE", }, { "GPU", }, { "VI", }, { "VO0", }, { "VO1", },
+	{ "DE", }, { "NAND", }, { "PCIE", },
 };
 
 static const struct sunxi_pck600_desc sun55i_a523_pck600_desc = {
-	.pd_names = sun55i_a523_pck600_pd_names,
-	.num_domains = ARRAY_SIZE(sun55i_a523_pck600_pd_names),
+	.pd_descs = sun55i_a523_pck600_pds,
+	.num_domains = ARRAY_SIZE(sun55i_a523_pck600_pds),
 	.logic_power_switch0_delay_offset = 0xc00,
 	.logic_power_switch1_delay_offset = 0xc04,
 	.off2on_delay_offset = 0xc10,


