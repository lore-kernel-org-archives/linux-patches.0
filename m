Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385287;
	b=rcDIc98Dm8+hbzssSJ5olr0112AH67FSS+Q3KQ+DscexuGmxm9+m1wz5UEavZI5bGZim
	 1rEBMrYmKPkW/AN/l/2miphuhhYGoFnniwJPSV9iEQwuZqOm0MOSQ4dhhY1/DOuk6jHgL
	 yvklb6TLhIOftBnV76YlsiBvuxETTuqYZvUO/2e2lYyq32vGBbKxnaUdaDnfW74velQF8
	 WD2FfpY/KA3q2NSNjjY0W0RRZdl08RN6aZyN7pNBSHaZGpcr/kGGZoC06fcgzdoVj6Xnn
	 a0z4pec3aABxHvfoJ9KQtUNCIzBv2aQ49nGpZIIFT/Ita3zd3jRkHAW0cWi3Zley/Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385287;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mQTFdzDQjm5EJ8/5LBKiFvcVVHZGqprzPowvxFs55lE=;
	b=DaB52CksnM9FiFhlvHFczYwzOHZdil8ouDV24VQp7pd1TBNApZJtcA5p5c+zIwKWJ8Qo
	 Nlbg+/rmkr6iZOoVaZbiJK2VA0mbrrRgdapgbr6Ru8zofQSUzXzLXPo/MLsNq5UQ69/pN
	 IoK9+ddYgtts1POA2r4s7kTqJY6xjDPZx45O3zvV09UTAn0roOzZTlQVJoHfGnB43wZ1h
	 zPIsoHTZetPDdBNcrcFIk5eGCRTOXbEkg0HnreGNIYaghI3UlG1PvnXReJ2SQAibW2r7p
	 MHr+JDABr6dp3R0DwdzBgYwTL1JVVTGeQgbreXZJzB0YN/iUEGiMoaJRW2jr/u9gvuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="K5J+/OCQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC7A1606A330;
	Fri,  4 Dec 2026 11:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K5J+/OCQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 051E81F000C2;
	Fri,  4 Dec 2026 11:54:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385287;
	bh=mQTFdzDQjm5EJ8/5LBKiFvcVVHZGqprzPowvxFs55lE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K5J+/OCQtwbEN4OBcTdLCvXdJizkKmXAogx+KBHwSpuBXhnJetLsyFotWu29OKWMh
	 tr2S/Fa+y9W+cEXiVj5IZ6E7c98CIa/blk7Wm3ueFIHblglsYnV6e+pljUs+dZDfFz
	 YFuaTRlGwxWoWB5c8kxFrviQ2i21jOowsNQnU5Nc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Adrian Hunter <adrian.hunter@intel.com>,
	Ian Ray <ian.ray@gehealthcare.com>,
	Haibo Chen <haibo.chen@nxp.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.6 0492/1167] mmc: sdhci-esdhc-imx: map unsupported driver type to Type B
Date: Fri,  4 Dec 2026 18:58:39 +0900
Message-ID: <20261204100714.877803188@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Ian Ray <ian.ray@gehealthcare.com>

commit d35d93c2902592a84347a15deac4d67a323694c9 upstream.

Since commit 5a52c5701a67 ("mmc: core: Fix host controller programming
for fixed driver type"), the eMMC driver strength is passed directly to
mmc_set_driver_type(), which propagates the value through ios.drv_type
all the way to sdhci_set_ios().  For value 4, SDHCI correctly warns:

  mmc2: invalid driver type, default to driver type B

The host driver type has no effect on this controller: esdhc_writew_le()
never programs the driver-type field of SDHCI_HOST_CONTROL2.  Hook
set_ios() and force drv_type to the always-valid Type B, so that SDHCI
never sees an unsupported value.

Tested on i.MX8MP (usdhc3, eMMC in HS400) with
`fixed-emmc-driver-type = <4>`: the warning is gone and the HS_TIMING
register contains 0x43 as expected.

Fixes: 5a52c5701a67 ("mmc: core: Fix host controller programming for fixed driver type")
Link: https://lore.kernel.org/all/20260926122908.866-1-ian.ray@gehealthcare.com/
Cc: stable@vger.kernel.org
Suggested-by: Adrian Hunter <adrian.hunter@intel.com>
Signed-off-by: Ian Ray <ian.ray@gehealthcare.com>
Acked-by: Adrian Hunter <adrian.hunter@intel.com>
Reviewed-by: Haibo Chen <haibo.chen@nxp.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/host/sdhci-esdhc-imx.c |   17 +++++++++++++++++
 1 file changed, 17 insertions(+)

--- a/drivers/mmc/host/sdhci-esdhc-imx.c
+++ b/drivers/mmc/host/sdhci-esdhc-imx.c
@@ -1088,6 +1088,20 @@ static void esdhc_reset_tuning(struct sd
 	}
 }
 
+static void sdhci_esdhc_imx_set_ios(struct mmc_host *mmc, struct mmc_ios *ios)
+{
+	/*
+	 * This controller has no driver-type control: esdhc_writew_le()
+	 * discards the driver-type field when writing SDHCI_HOST_CONTROL2.
+	 * The programmed value is therefore irrelevant, but SDHCI rejects
+	 * non-SD values such as 4 (eMMC 40 ohm, from fixed-emmc-driver-type).
+	 * Force an always-valid Type B.
+	 */
+	ios->drv_type = MMC_SET_DRIVER_TYPE_B;
+
+	sdhci_set_ios(mmc, ios);
+}
+
 static void usdhc_init_card(struct mmc_host *mmc, struct mmc_card *card)
 {
 	struct sdhci_host *host = mmc_priv(mmc);
@@ -1735,6 +1749,9 @@ static int sdhci_esdhc_imx_probe(struct
 		host->mmc_host_ops.init_card = usdhc_init_card;
 	}
 
+	/* No SDHCI driver type control */
+	host->mmc_host_ops.set_ios = sdhci_esdhc_imx_set_ios;
+
 	if (imx_data->socdata->flags & ESDHC_FLAG_MAN_TUNING)
 		sdhci_esdhc_ops.platform_execute_tuning =
 					esdhc_executing_tuning;


