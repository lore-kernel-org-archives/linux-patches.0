Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436651;
	b=TjCYm82bHIY0cjgyaBkCn0+poDP4WaFlEBUwxRtoLQatdi+BXuccrpnd4X3yB4xOW8ZA
	 Ym6gQo5TohWsDQwu8RWgL5iV4MP478kJZ8tycDhjP/hPmxL3I+V+UjI2s1bUQEwW+jRwJ
	 tT5mobWHVkGWV+gKYMaEmJuAHxQC6/ryQki5JoUlTXynSURCEi+n6F5awlMfn4+wGyZ1k
	 e9Yu6kyC05/WGuGr9zXmNAStrenqsztB8Km6fMLAhSwF0ERytt2DY2p3ikPUqC5MBNxQM
	 M/gibnKuyHAyWnWPAkaDOIrOA8ZZ2XPWgqoGhTU5xBjmikpphzXdNmjUGdHde5sEa1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436651;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GTepRMeTpCeW1xWzd6QaLCaS+6QNw1y1rBdRHW+sMOE=;
	b=njtcGtWN3LtAjzv3kvqkDCRSfj+u6zBS6DTPzZXBfHrGbAGBCuE4JIt06gSJg9f0dIKc
	 U1RNe9sijNmsxHvtLtpHPbj29gDRdDnQh1F1Uuxrz8b9pokucnrMAbM7IekFeqt/JfECO
	 U/KlInTUpNJt3RmpYfG1nWhHE8mU4JQos/e7yUJolw3abS6MbW8WgwheCWHhI2M6Ql0JL
	 rTEH/QuCFBfYi7MzgAW5gj7D6rCjJX67CD1HAwAxt0HZTauKkklONXTog/ZiluikAb6tG
	 4lE5JFQ5v9UG2g8frZ1P6oD2Q6eWNrpHmdhjcZu5OQPHxjAsF2DyLKeEXPY1V67zzOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r4nVVVkP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5DED606A31D;
	Wed, 16 Dec 2026 15:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r4nVVVkP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 166EA1F00936;
	Wed, 16 Dec 2026 15:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436651;
	bh=GTepRMeTpCeW1xWzd6QaLCaS+6QNw1y1rBdRHW+sMOE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=r4nVVVkPJCKo6LNeFAbUNQiMfy+3GVYgCkNtNamTn/+szz1aij5iegX/WMr/+JGGq
	 W9p8TWR7V7w8JVJ/Aa7FmhLE3yVKEdNVzX9zqJesdVawFukK7HbXv6sgDcQ8yNdTTK
	 8rfiYD6SFqGzKLRcNprwZcZkCS43j6grw+yQsvk8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Francesco Valla <francesco@valla.it>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1103/1124] spi: virtio: drop unused field from private data
Date: Wed, 16 Dec 2026 15:54:04 +0100
Message-ID: <20261216145410.482768520@linuxfoundation.org>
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

From: Francesco Valla <francesco@valla.it>

[ Upstream commit 62b223cf4334c646bbb0b842ca0ff13c5cd0e875 ]

The mode_func_supported field is read from the config space into the
driver's private data, but then never used outside of the function it is
read in. Drop the variable from the private data and parse it from the
stack instead.

Signed-off-by: Francesco Valla <francesco@valla.it>
Link: https://patch.msgid.link/20260915-virtio-spi-fix2-v1-2-7a474cb1b13b@valla.it
Signed-off-by: Mark Brown <broonie@kernel.org>
Stable-dep-of: 4a55c15e6024 ("spi: virtio: fix mode bits propagation from device to driver")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/spi/spi-virtio.c |   16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -35,8 +35,6 @@ struct virtio_spi_priv {
 	struct virtio_device *vdev;
 	/* Pointer to the virtqueue */
 	struct virtqueue *vq;
-	/* Copy of config space mode_func_supported */
-	u32 mode_func_supported;
 };
 
 static void virtio_spi_msg_done(struct virtqueue *vq)
@@ -260,7 +258,7 @@ msg_done:
 static void virtio_spi_read_config(struct virtio_device *vdev)
 {
 	struct spi_controller *ctrl = dev_get_drvdata(&vdev->dev);
-	struct virtio_spi_priv *priv = vdev->priv;
+	u32 mode_func_supported;
 	u8 cs_max_number;
 	u8 tx_nbits_supported;
 	u8 rx_nbits_supported;
@@ -270,18 +268,18 @@ static void virtio_spi_read_config(struc
 	ctrl->num_chipselect = cs_max_number;
 
 	/* Set the mode bits which are understood by this driver */
-	priv->mode_func_supported =
+	mode_func_supported =
 		virtio_cread32(vdev, offsetof(struct virtio_spi_config,
 					      mode_func_supported));
-	ctrl->mode_bits = priv->mode_func_supported &
+	ctrl->mode_bits = mode_func_supported &
 			  (VIRTIO_SPI_CS_HIGH | VIRTIO_SPI_MODE_LSB_FIRST);
-	if (priv->mode_func_supported & VIRTIO_SPI_MF_SUPPORT_CPHA_1)
+	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_CPHA_1)
 		ctrl->mode_bits |= VIRTIO_SPI_CPHA;
-	if (priv->mode_func_supported & VIRTIO_SPI_MF_SUPPORT_CPOL_1)
+	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_CPOL_1)
 		ctrl->mode_bits |= VIRTIO_SPI_CPOL;
-	if (priv->mode_func_supported & VIRTIO_SPI_MF_SUPPORT_LSB_FIRST)
+	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_LSB_FIRST)
 		ctrl->mode_bits |= SPI_LSB_FIRST;
-	if (priv->mode_func_supported & VIRTIO_SPI_MF_SUPPORT_LOOPBACK)
+	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_LOOPBACK)
 		ctrl->mode_bits |= SPI_LOOP;
 	tx_nbits_supported =
 		virtio_cread8(vdev, offsetof(struct virtio_spi_config,


