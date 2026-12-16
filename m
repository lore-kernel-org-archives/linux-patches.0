Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436235;
	b=Eax8fMjilcuXO5oqgPjkxWBfSmrYWLInl56w29WXif/pKxZ+Dc/Va/eq7PV4X73ODZ19
	 bhFc4P2CtEUV6+s9CKr2p7c7djoQqNMGewh6RezLQhc2S1XY2ZfFmyFLQ0eVOXFc7Kw2y
	 h6W4DECbrzZrAYGAUbpW3u7mnHjsgWnCapXmVj1FAV165p7WC/nyZZ+HHaIFehMCfoPa8
	 wC81U0uvXrTNB+yJRyvo2+WhX44RIvM91swoAJjikD2rdkEfmw1Dp4zCu78amoJmI/KJG
	 2uZDIuaayVzQ1JwKGjc6pvp3rvi5HujvgZDFIr54A3SyNkIIaCdgP4pnpwC4FZJ5/uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436235;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fBSyXsvisMSmwMVzeEEN98LMG0+pXh4FtjpAKNboTKk=;
	b=4cYOYKpbR+pRQOUBqY/D4BWCzkb6SSWhumG0puV0uuZwfa9+xBpooQYlsIi5UB04g1gD
	 LTDy2VB7gLubCbXeuM8C4Ho8M3/zTkHrfajYJmHDmCaCXKqbU8Aa1TdguAMZEWWT4NgAi
	 ZJL1I6g0KAbDHqDl9sIH7J25VIJStTIW0y3BYYwu/mIvv47+MU+7ZTGcEuytUZZQOGW1h
	 AARJU0HLgmumRDjUBnxj24Ue5dmMtnYpanepdXuYdTX2bqzJ288FRe9RLKEqLrEs6erug
	 u3+WgeeOOzsldwz5b6LrD8Fo3YeH3zTAQkLsf1z/lTeCOkWiMp59vqqgbKUTGb1cOmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jclsscsO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025E6606A338;
	Wed, 16 Dec 2026 15:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jclsscsO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57E281F0156B;
	Wed, 16 Dec 2026 15:50:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436234;
	bh=fBSyXsvisMSmwMVzeEEN98LMG0+pXh4FtjpAKNboTKk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jclsscsOG9CyMpn0y5HyUfveGIEaR/qA9j3HR3aCdK7RWPquslcQOdIn9Cega42wG
	 TzeRJfJizMgr6DgPH29oxBoayjlCK1Hk1RGgFp3/zpMhD8FxmenzQvZszCuxbQBX3K
	 Oa1/3bQ2bH8kjhxCm15A4h2kIeD+h6xtsDH+dtFc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 7.3 0945/1124] nvmem: imx-ocotp-scu: assign nvmem_cell_info::raw_len
Date: Wed, 16 Dec 2026 15:51:26 +0100
Message-ID: <20261216145406.482162498@linuxfoundation.org>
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


