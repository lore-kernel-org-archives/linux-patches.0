Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433367;
	b=0ab5UfZcljGq/DcDKK/cMUiR2b2OyhjhgjrE18U/pO0kGRRdZvl8yF4RxmjEYNdyFLpr
	 0ty9xMsXZ56kVqTe9jmCZYItCIKj1px61umkijo0POGTIvtW6qF9xBhC7YWZoJIUshtIj
	 Iedz4Hmtp/snqTbAl14emX2oVmcseV5d2GmMmuvZX2AyLy2ln4eBIDPBxRGvh72UxIGhb
	 /XS6BXrdX3L4KrMSAaUOOUO5h3iIBSIFby8YXDuTlVLN00G7mw4HYGAnCfN7frNaAChJf
	 vWL3uPTmCeBrfI7EZ+jNDjr/ACQvp2UPeXPmmoxKfUrbjJYUJjxig0wCtZBdRCROSew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433367;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fIh6NREasVNvo/DkQ7zqSnEBFfCGbWPZk0APSt6w8Qw=;
	b=BA6ZkyKUOfmBDO+xUAKF4Olip9dyKbeQwzQ2ncoRMM+bADZqqw0nabWKXeBl+4SDzuKh
	 CNsb03FXC/RVAdzxC2MB6w1LxqRdMc2cSQAzWHPpRFdOewlpVVVFk97rx0ZBcerh14Wus
	 Eq9wrzsfWwBnt+5VW/Q100RJjv3cpuwXaDaWqcw5vWT/11dei0yoNovAk8pZVfoHct30A
	 pV+uVC/txD0Mj75cu4RbN3xrQdJolDG7TTIrA/BCrKKox2ZtzQzs7sbdpG8cUwV27iRhm
	 fUAR4yu07Qf9SJS4IRAyf8Ke8h29+/8gMzuEgs+S3GE6u09stmP5nuFbxOHBnlqyfOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RHOx+MBH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE19D606A31D;
	Wed, 16 Dec 2026 15:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RHOx+MBH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D2091F00936;
	Wed, 16 Dec 2026 15:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433367;
	bh=fIh6NREasVNvo/DkQ7zqSnEBFfCGbWPZk0APSt6w8Qw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RHOx+MBHlJVuT+lZbPRXABUoOtluyOYdSpDXzU8S3l2Ry2h3cpFsyD+tBjcFD1Vw6
	 aklwmysdJoKALaMhIE3Zq8MrvcFSV4SHzjKYmSm1r588bIHFoXBksMYoXXUP1Glnud
	 Fo7Vho0Zfw4ZMLe+k9OWgISsIl2sViFv2WXkNTNg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	David Carlier <devnexen@gmail.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0179/1124] iio: dac: mcp47feb02: reject out-of-range raw values
Date: Wed, 16 Dec 2026 15:38:40 +0100
Message-ID: <20261216145347.042411798@linuxfoundation.org>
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

From: David Carlier <devnexen@gmail.com>

[ Upstream commit 0516c565878687e1b4952edf32b4a069ca13e9ad ]

mcp47feb02_write_raw() writes the user supplied raw value to the DAC
register without checking it against the chip resolution. The parts
are 8, 10 or 12 bit, and the bits above the resolution are not
implemented, so writing 300 to out_voltage0_raw on an 8-bit part sets
the output to code 44 instead of failing, and -1 is written as 0xffff.

The out-of-range value is also cached in dac_data, so it is written
back on resume and stored to EEPROM by store_eeprom.

Return -EINVAL for values outside [0, 2^resolution - 1].

Fixes: bf394cc80369 ("iio: dac: adding support for Microchip MCP47FEB02")
Reviewed-by: Joshua Crofts <joshua.crofts1@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: David Carlier <devnexen@gmail.com>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/iio/dac/mcp47feb02.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iio/dac/mcp47feb02.c b/drivers/iio/dac/mcp47feb02.c
index 5353013ff98c5..4e86e88ea326a 100644
--- a/drivers/iio/dac/mcp47feb02.c
+++ b/drivers/iio/dac/mcp47feb02.c
@@ -894,6 +894,9 @@ static int mcp47feb02_write_raw(struct iio_dev *indio_dev, struct iio_chan_spec
 
 	switch (mask) {
 	case IIO_CHAN_INFO_RAW:
+		if (val < 0 || val > GENMASK(data->chip_features->resolution - 1, 0))
+			return -EINVAL;
+
 		ret = regmap_write(data->regmap, REG_ADDR(ch->address), val);
 		if (ret)
 			return ret;
-- 
2.53.0



