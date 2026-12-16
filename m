Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436026;
	b=byktR3Bhv9fArJwJDhI5kHJ95cpnJ1zoR6uWSv/XNh2upiQbPHMLByjYiea1JZP6GKZF
	 8yn03rZi3DwVMMWq4K0PJBrk/7tNtMR/clh5mh41GqaGJnF0iwqMoFrwO4SppD0ijfE68
	 x+Mwwal2UL/geZsd0BtTK2xi9ZFPfqfDU0GouN2ePump3UKEQDzFuiLmn/1oguKKYc4f/
	 7GDDFNDk/FsY76C+IX16bBK9Ut05cPoNLxyL0+HwbOFEcpSrhV31dzPRokPdrdFtTg1au
	 wiS7L9xt2Kwd8IQ3hSNv9DuzbDkGJfK/NCIEROjhST/QCfzuYAMyzky6krBjj6fqRSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436026;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nddgxKwemyvkG6yhs8YQHfqTMDvS3+/BWWYSHrUBz18=;
	b=QY8kP6Df+XUyr0Kv31YYtOZY7SGZUr2PGKQ5cyeHrsQKCutpiel/8V42uvUEh2ATN/jX
	 fdv1+nzYOqDTP0XiZUnRHyLH9HdHLAjVkD5wcwGtImEA2SLl7En+GfewmfLTCMWddfz52
	 WqlBOre8StYguDI2rgKJZzNs5rzpnh9inlfc1dHoeTr5/3rX30BdsidfH0j8xvcFt0xWh
	 g4ghu9ocJW+HAWSKDPJLAiVhT/WFLgwdTkHTVylfOihMvZfMhXPj/WDYHWdyDipvGBS/d
	 hEuVVZBORH9r42Z9vJH85fc3WCDS7IPi+vV8OkjFKYdAUu8I9A00NWTh3LgRfpaxwlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Fc96mmVl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0E8606A324;
	Wed, 16 Dec 2026 15:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Fc96mmVl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A78BD1F01568;
	Wed, 16 Dec 2026 15:47:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436026;
	bh=nddgxKwemyvkG6yhs8YQHfqTMDvS3+/BWWYSHrUBz18=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fc96mmVlBT49Wuy7yRF0/YYVJi9uVRbrdu59DQ571NUS9anMxT/K2uFCbxLeNjzRi
	 gHDNIhIEnme+cmvDqn1JKqwlerJSOB2EQbtbo1eDS8ZGfKH7PrVqbDqLmSN1PR30OA
	 LQiBinDburm5/2wEJHcS67hhujXuo6bPS75NpqUA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Oliver Brandt <oliver.brandt@lenze.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0910/1124] mmc: dw_mmc: Read clk-phase DT settings earlier
Date: Wed, 16 Dec 2026 15:50:51 +0100
Message-ID: <20261216145405.596671363@linuxfoundation.org>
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

From: Brandt, Oliver - Lenze <Oliver.Brandt@lenze.com>

commit 2985af2da4aaf04e21b59e44612ac4c43fab7415 upstream.

With a kernel 7.3.3 we saw the following on a SoCFPGA (Cyclone 5) based
board during initialization when using a high-speed SD-card:

  dw_mmc ff704000.mmc: DW MMC controller at irq 53,32 bit host data width,1024 deep fifo
  dw_mmc ff704000.mmc: Got CD GPIO
  dw_mmc ff704000.mmc: Got WP GPIO
  mmc_host mmc0: Bus speed = 50000000Hz (req 400000Hz, actual 396825HZ div = 63)
  mmc_host mmc0: Bus speed = 50000000Hz (req 50000000Hz, actual 50000000HZ div = 0)
  mmc0: error -110 whilst initialising SD card
  mmc_host mmc0: Bus speed = 50000000Hz (req 300000Hz, actual 297619HZ div = 84)
  mmc_host mmc0: Bus speed = 50000000Hz (req 50000000Hz, actual 50000000HZ div = 0)
  mmc0: error -110 whilst initialising SD card
  mmc_host mmc0: Bus speed = 50000000Hz (req 200000Hz, actual 200000HZ div = 125)
  mmc_host mmc0: Bus speed = 50000000Hz (req 50000000Hz, actual 50000000HZ div = 0)
  mmc0: error -110 whilst initialising SD card
  mmc_host mmc0: Bus speed = 50000000Hz (req 100000Hz, actual 100000HZ div = 250)
  mmc_host mmc0: Bus speed = 50000000Hz (req 50000000Hz, actual 50000000HZ div = 0)
  mmc0: error -110 whilst initialising SD card

The SD-card was not usable in the following.

Reason: Since commit 3f1628baa51e ("mmc: dw_mmc-pltfm: Use phase_map for
SoCFPGA clock phase configuration") host->phase_map is used in order to
get the phase settings for MMC_TIMING_SD_HS. This is done in drv_data->init
(dw_mci_socfpga_priv_init()) which is called before dw_mci_init_host(). As
host->phase_map will be initialized only during dw_mci_init_host(), we'll
call dw_mci_socfpga_priv_init() without the needed data.

Calling mmc_of_parse_clk_phase() from dw_mci_parse_dt() instead of
dw_mci_init_host() ensures that we have valid data when calling
dw_mci_socfpga_priv_init()

Fixes: 3f1628baa51e ("mmc: dw_mmc-pltfm: Use phase_map for SoCFPGA clock phase configuration")
Fixes: 0d944576c99e ("mmc: dw_mmc: Add parsing mmc_clk_phase_map support")
Cc: stable@vger.kernel.org
Signed-off-by: Oliver Brandt <oliver.brandt@lenze.com>
Reviewed-by: Shawn Lin <shawn.lin@rock-chips.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/host/dw_mmc.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/mmc/host/dw_mmc.c
+++ b/drivers/mmc/host/dw_mmc.c
@@ -2850,8 +2850,6 @@ static int dw_mci_init_host(struct dw_mc
 	if (ret)
 		return ret;
 
-	mmc_of_parse_clk_phase(host->dev, &host->phase_map);
-
 	ret = dw_mci_init_host_caps(host);
 	if (ret)
 		return ret;
@@ -3143,6 +3141,8 @@ static int dw_mci_parse_dt(struct dw_mci
 	if (!host->bus_hz && !device_property_read_u32(dev, "clock-frequency", &clock_frequency))
 		host->bus_hz = clock_frequency;
 
+	mmc_of_parse_clk_phase(host->dev, &host->phase_map);
+
 	if (drv_data && drv_data->parse_dt) {
 		ret = drv_data->parse_dt(host);
 		if (ret)


