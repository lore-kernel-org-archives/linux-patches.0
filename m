Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381543;
	b=w5GUqCEDifqta8pOFQbTZZrlEE7pV2L4EqljkiSPZCsatTzduvqqGYil5/eSL5ibRyug
	 C1SgPX497aRqWBGHn07gIhqlS0DNhbSwgPMjIztEghLcSUiq7TdTLfiaqRtZHQLCY8ziu
	 13io5d+0C4l3dzPawEJsXGGVYDaGsAhm5Bv3Gc3jUFr/+tD6lNatQcbfRPNCajybjvE2v
	 u5glG3bRH1+UFCKuTzFxKpBNS2Ywnw5jR3HAGpNtEt+7Zgke5aWLf0h6mvNhTj6jDS5m3
	 lLpMceB21rJMAnDKfx2IPcn+dxHX72f+nxgSEsUOm+uR6riEYKVuq4+wnX23PwPfryw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381543;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jdT0vBYASt24UbneLz1J5pYG3QNOYg5XCqQBByhRsaU=;
	b=UgUxVgaRZ7pj0ZjvsYzEYqmTt2pKctz8Ly2cMYL6wD6sJLtfU1O7R2Fw7kNxHMv916Q/
	 GfXyKRQVCvPijY6cycd4hU4VdhXbFI/ogJo7ZtpBXz9vLCXxaz1MGAnrxa1dZAMRikKgy
	 bU1ejVHE8UWl06rbSEtdbKpt45uleLLEndWTIUAADvuug9YDth+64I+YnUqaTidiu0u6G
	 RqHVV+EvLFSBWvvODo6dgMPqiyVY5poL85cqPWUi3zruLeyw3i6EC9y4Nm0oIHZeMLSxN
	 urZE3k4nwy8BdsnzfG1+uZLdYziOdwA7tUPQjQFL5N3h/Xrqqh+c00hJpPEithBujtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iW09Ju4e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7711606A681;
	Fri,  4 Dec 2026 10:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iW09Ju4e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3D0F1F000CE;
	Fri,  4 Dec 2026 10:52:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381543;
	bh=jdT0vBYASt24UbneLz1J5pYG3QNOYg5XCqQBByhRsaU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iW09Ju4eNrrfEDbgvpaI2xGnUYBqCNxbAM/oyQ0/HeQrviPZGrSTzR4ydo1olNkMr
	 5X8S4SufeYVLjznGHObZLHtTJjlIwCzexMS3zp+44XvJxgbB6ZLl+TY7u24ssdyeDt
	 a/ONg1zq5sk3ok9Oek5XqkV2HcKxNNEMaJLEyXbY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Carmel Okun <Carmel@aperio.ai>,
	Akhil Arul <akhilarul324@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 7.3 700/742] ALSA: hda/tas2781-spi: Set tas_hda->dev in probe
Date: Fri,  4 Dec 2026 19:09:24 +0900
Message-ID: <20261204100653.645690484@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Akhil Arul <akhilarul324@gmail.com>

commit d1458f8c2282975f2bd7467cd3c3cf4c0c58c1ca upstream.

tas2781_hda_remove() is shared by the I2C and SPI drivers and uses
tas_hda->dev for component_del() and for the runtime PM calls.  The I2C
probe sets that field, the SPI probe does not, so for SPI it stays NULL
from the devm_kzalloc().  Unbinding the device through sysfs then warns
in component_del() and crashes on the NULL device in pm_runtime_get_sync():

  WARNING: drivers/base/component.c:839 at component_del+0x149/0x170
  Call Trace:
   tas2781_hda_remove+0x16/0x60 [snd_hda_scodec_tas2781]
   device_release_driver_internal+0x19e/0x200
   unbind_store+0xa4/0xb0
  Oops: general protection fault, kernel NULL pointer dereference 0x1d1
  RIP: 0010:__pm_runtime_resume+0x1a/0x90
   tas2781_hda_remove+0x23/0x60 [snd_hda_scodec_tas2781]

The same path runs from the driver remove callback and from the
component_add() failure path in tas2781_hda_spi_probe().

Before the common library was introduced, the SPI driver had its own
remove function that used tas_priv->dev.  Set tas_hda->dev in
tas2781_hda_spi_probe(), as the I2C driver does.

Tested the probe/unbind path with KASAN and lockdep enabled: without this
change, unbinding the device gives the warning and oops above; with it,
unbind, bind and unbind again complete without any splat.

Fixes: 28a09d9e42c5 ("ALSA: hda/tas2781: Create an independent lib to save the shared parts for both SPI and I2C driver")
Reported-by: Carmel Okun <Carmel@aperio.ai>
Closes: https://lore.kernel.org/linux-sound/AS2PR02MB10038DB2CE8CAE659D35B9F1AC8792@AS2PR02MB10038.eurprd02.prod.outlook.com/
Cc: stable@vger.kernel.org
Signed-off-by: Akhil Arul <akhilarul324@gmail.com>
Link: https://patch.msgid.link/20261120125729.135171-1-akhilarul324@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/hda/codecs/side-codecs/tas2781_hda_spi.c |    1 +
 1 file changed, 1 insertion(+)

--- a/sound/hda/codecs/side-codecs/tas2781_hda_spi.c
+++ b/sound/hda/codecs/side-codecs/tas2781_hda_spi.c
@@ -781,6 +781,7 @@ static int tas2781_hda_spi_probe(struct
 	if (!hda_priv)
 		return -ENOMEM;
 
+	tas_hda->dev = &spi->dev;
 	tas_hda->hda_priv = hda_priv;
 	spi->max_speed_hz = TAS2781_SPI_MAX_FREQ;
 


