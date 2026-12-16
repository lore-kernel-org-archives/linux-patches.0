Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443994;
	b=SwEoGjO9677ACj3RLxHE95uP1FHAKq4lu4VWzMlODVMls33CgcWY4NzwKtXrH465AK/9
	 rC7TT2kc0++21BvYWNunSs/6egzglKKhaH3boR9a1JY9f9uhFAvcQECgtzMC++pnIma05
	 FAEPYD8QIPcbY0m/ud0dY7dyGOw2m5mVQIoEv1WQdHGSr5AFl80nkz24Ams4/js9rAehq
	 GUDgAhL37nOmOdIZMyd3FW1LGEZHwGeA0uS2pjU5ShbGSvoqdaFsoLJuj58QX9m25HYXZ
	 iHb9gwkNBcm5JdcfxY1N2ubGftK36C6EgfdRNh0zwH4vSDTMh5250AfQStRSp9WIg7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443994;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=030bDP1N16o4GYwKyv/S3SIf2s32gR1bpw0wliy15nU=;
	b=ovxW2EZF+Jexgvmv77fPpU185Rq1nnTMUXovcsYJoHksbleh4OgDpDLgM86XuUONO60A
	 fU2I8DtD8KKlyWye/sigTfHokuVqDW3dQ1hGaFi6cXKQDn0PZzR6gYkTf1eEHa1Cf2wcK
	 gI0qESa5wkeOEyHrsEd9JkSkuMIXuFqw3VxNOBrtRhFNg54r0S6CUqE+VW9ker5MGa4J0
	 mXuJwjCNYj2FX/JuENV43kugpyJDc99EMvXsi89FFSqvkwpzmzLujE4QmaujTM1LB2KDr
	 E9wi0ROEZaVTl7o+I+T78f06xvwlvE75Yfdn3fIgKjCD9PH88cZ76Q71PH0dgTDu/TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hbwzlfQF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9042E606A322;
	Wed, 16 Dec 2026 17:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hbwzlfQF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFD921F00936;
	Wed, 16 Dec 2026 17:59:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443994;
	bh=030bDP1N16o4GYwKyv/S3SIf2s32gR1bpw0wliy15nU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hbwzlfQFzuzogpt1BhR017a08zo2HW3iRXxF734rttWYWiYOVqCfAHSbnCql2zJZq
	 sz8wvBFVrCO24VMiz9a/2WAZBUjQCcYvZJHaIzsaH65HdHGGansKC8qBhtFSfps3bK
	 egBNYabCe+euv13i/st7vusihRLLOE/+54K6JwC4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 6.6 585/631] nvmem: imx-ocotp-scu: assign nvmem_cell_info::raw_len
Date: Wed, 16 Dec 2026 15:52:41 +0100
Message-ID: <20261216145309.776974324@linuxfoundation.org>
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

From: Stefan Ghetu <stefan.ghetu@nxp.com>

commit b7fda3af3d58f99f17b1d4503945f6174b6ae93d upstream.

Avoid getting error messages at startup like the following on i.MX8QXP,
i.MX8QM and i.MX8DXL, printed once for each MAC address cell:

nvmem imx-scu-ocotp0: cell mac raw len 6 unaligned to nvmem word size 4

The same was already done for imx-ocotp and imx-ocotp-ele by commit
48b5163c9575 ("nvmem: imx: assign nvmem_cell_info::raw_len"), but the
SCU based driver was not covered.

This shouldn't cause any functional change as this alignment would
otherwise be done in nvmem_cell_info_to_nvmem_cell_entry_nodup().

Fixes: 13bcd440f2ff ("nvmem: core: verify cell's raw_len")
Cc: stable@vger.kernel.org
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
Reviewed-by: Daniel Baluta <daniel.baluta@nxp.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261201232657.537736-9-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvmem/imx-ocotp-scu.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/drivers/nvmem/imx-ocotp-scu.c
+++ b/drivers/nvmem/imx-ocotp-scu.c
@@ -218,6 +218,12 @@ static int imx_scu_ocotp_write(void *con
 	return res.a0;
 }
 
+static void imx_scu_ocotp_fixup_dt_cell_info(struct nvmem_device *nvmem,
+					     struct nvmem_cell_info *cell)
+{
+	cell->raw_len = round_up(cell->bytes, 4);
+}
+
 static struct nvmem_config imx_scu_ocotp_nvmem_config = {
 	.name = "imx-scu-ocotp",
 	.add_legacy_fixed_of_cells = true,
@@ -227,6 +233,7 @@ static struct nvmem_config imx_scu_ocotp
 	.owner = THIS_MODULE,
 	.reg_read = imx_scu_ocotp_read,
 	.reg_write = imx_scu_ocotp_write,
+	.fixup_dt_cell_info = imx_scu_ocotp_fixup_dt_cell_info,
 };
 
 static const struct of_device_id imx_scu_ocotp_dt_ids[] = {


