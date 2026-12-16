Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440123;
	b=zdHxSMIk6/7AASDdxLplLADvlxbOPbuc2gJa6bo14EwUKZqnYDA1WTAvvehIdexvtDsf
	 B1eFa0e9Q4DR5FDEvASxATgqXbXY2yAdP9tIfCZk2C5eqfYSM6Asar66pHL67UiicIqB2
	 Nte7lNCD4rQxL5dV3YgsM3yxoYBhGUT7/j9o7U/eHiPd0DQxuRWypQ6BhiTtUp6H+Xs4+
	 1IE9O18N26iuR0hHYFouEUoNrTIb2mNIW/5qoK/YfYb/v5OfHQzGrqxtTQGUJNHcDJsbN
	 Rh3xZTF2W1r1lxcy21W5oIk+vqKf06nRn+WPxGiv2U+N+Y03JjaTan+9aoS9K+c/L2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440123;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d1ud/RSgmG0H/cLRmjkqlRcLrOu8Uw5911LaGotF1So=;
	b=fd1va7nuM8AR01i6Wdfx3rZ6bY8huJanpGfTchw8ckx/AWXBaAYUoyhDJhXPtqtRqjdA
	 sK6D3xxid9sFOac5Y0wsdsDkvmAK5e9gSkenEmO2AV1eL4CYkprG0KcZ3wqYy8docAb1B
	 Cf9xZdD8/sEFUma2LbEF7Qtni9h6/bB27kh6LRq/0IKXkQhsX2cNKJ2SzHM/swjPZrUkF
	 IEztHWxJclapPO/+1NuNG5IjQrWVK9nFfFRZYg9qO3KIlS3PoxoogQ7RpI9vv7HFQRwAK
	 wJfW6lAPxZfBypo7dJy3PgHzSSZjWOOyfAttLdPwhn74FC36lmgpMok8H2SQKdCwV4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="L/H41Mji";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D152606A31D;
	Wed, 16 Dec 2026 16:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L/H41Mji
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E5B21F00936;
	Wed, 16 Dec 2026 16:55:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440123;
	bh=d1ud/RSgmG0H/cLRmjkqlRcLrOu8Uw5911LaGotF1So=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L/H41MjiSMOJkiUCTd3HDq6yjFUVHCWC77q+uVNHpEBlpcG3HSbEASHTZ5ufqBWNB
	 PKHsMKXxTvEeKDVUhMOJ6cIz4KdDr1JmO8AaFvFLetBIvQlymRU0HTdojKVZZFAm6h
	 vLStDinqGDJ90Rr1bBz3GQO+0iP5zUScx6p8oqss=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Francesco Valla <francesco@valla.it>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 940/986] spi: virtio: drop unused field from private data
Date: Wed, 16 Dec 2026 15:53:19 +0100
Message-ID: <20261216145351.513716187@linuxfoundation.org>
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
@@ -261,7 +259,7 @@ msg_done:
 static void virtio_spi_read_config(struct virtio_device *vdev)
 {
 	struct spi_controller *ctrl = dev_get_drvdata(&vdev->dev);
-	struct virtio_spi_priv *priv = vdev->priv;
+	u32 mode_func_supported;
 	u8 cs_max_number;
 	u8 tx_nbits_supported;
 	u8 rx_nbits_supported;
@@ -271,18 +269,18 @@ static void virtio_spi_read_config(struc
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


