Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442182;
	b=jSX89KsCBSyytT5jnhyTFk9uKl1SKDKvIOKdy3O0TbCs4UMZSvI/+0LjxRmKBaZTPvkz
	 +3/20CHq2IOaMJQydrNUKANvInrcsqGJgk/AtVgBRCVB2vrvXWhztwErk7BnPL3wMFXXu
	 r7TA3pZVEdefykyuaQT4iFuFIIwzF7ikVjLCOfcO/6J4mlKABPEesKHpxnSU7CdB/9ugc
	 ggUeQDOntV3hfC36/VaQxsJBxNZ4kQwf4HR0CbSWObN8sjjYuCqU3LxtR83L3IZqiOFjC
	 F9ySMj1N26bDNHbgHlG6rVKd6RLyxj8WjmTig3nyfMGoDvE4QCotFmYHgrETmFywDgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442182;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZGVyqe8FrqGR+afRS9hDCL/F4vAU60dp+ogxn2yhNQ0=;
	b=amsWUPZgrzAboVXiCs5tKkpwX6TYWShNhWCwUUFe04X5mduQE3uqqWcJQnYiv6AJN1Pp
	 MuEUsVXID0pc2YLWyWFcgM9Y/6A4zhUMTVj2KBOifg+DurEm5fCBuWAsfn8CvuAwI9v0c
	 1rLVYl8X2FupqBi5wTruXEoMT8LLFPbSmtYuw5qdPPLML8bxzcVP4cZW9lLouKmWOMwzw
	 8BhNxkjX3GebiwYEH156vwFmqrtw4inmwfVx+g3kz9vJSHMgvPU/Y7gZSSlauBVJJSX6C
	 O/ttQGHCHmaLuXGRfPnF9jHW2fwb6E2wJbtFxWELhtdWVUKcJyOFLSh/W1Iqw/qPB+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EsBIfUcw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF7E606A321;
	Wed, 16 Dec 2026 17:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EsBIfUcw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D2B71F01565;
	Wed, 16 Dec 2026 17:29:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442182;
	bh=ZGVyqe8FrqGR+afRS9hDCL/F4vAU60dp+ogxn2yhNQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EsBIfUcwv3IxmIn/o4fsugt4bHmpSDZ3L2x7KupzlImR1V0F3bmgv2Z8vtSt3f0QF
	 h05xtuuT7vevDo2UFG9YpGBMgppVU6jL9mSFQpq1BrzaTS+1gVSMaJRwcuR/+B2Yd8
	 TRZJZbaW6tL7qnp0TsAd4WCREB25r8XjDydfZCXY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 6.12 690/747] nvmem: imx-ocotp-scu: assign nvmem_cell_info::raw_len
Date: Wed, 16 Dec 2026 15:52:40 +0100
Message-ID: <20261216145323.914813212@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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


