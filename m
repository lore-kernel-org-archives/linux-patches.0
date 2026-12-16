Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440126;
	b=SDkjs8Sra1xemG64RNZGybVL8AV2e1CtBXN7H1ukKjDq5dRNZH5RiRVlwqmKbvJrOBF2
	 13fsB2OW++WLQJOefCQG1WBoT+nA1Gmyx5jukrXvOwF2RXmY6H/QGfuLxmaK7M6HZXMNj
	 YqL1SN6f21LKqAcpgR1Ns/JEopV0YVHy0/0V32Ypmo+K4gTTD5PAbH+nF44eYrDmLJkYq
	 08olEWVe4h0v/Mf9DycTbyZLaRqa1AW/Y3SzBRF8aTXX+Cq1qxmP9a8yEhVFOXlAIm3k9
	 idXV6Lu9wIfvXCmaQO+oMaN2H1VQpSZAJJGySrSe4mdnF3M4CS/xQKhyc8Fwv8qd/GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440126;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cVLyru8PuI/tYJmXXgTN9QI/9gOGJkaio2/NDxqZYQw=;
	b=VBc3is+0WtM/62qJAsRCOVIvTZhi8rMuBkfkpG/MurAXYh1/H3s2vJxKV4LB/b61XEwZ
	 IsQ2UFap4W4JwyAFJTQIpRzoMTrCy1ZzSzkJWqTJx9V3X25Qf2sXHjN0cQtUlaITX2NDl
	 Dp4iWTR+PHsyWlax2X2YQXOuggQxYM5xp1Vsgr0f6csE/Meqvy8EWJjE6tzxgaIZuKYPE
	 azsw6eYaaogMJkgahpWXrJFvxBqMLE8qbs0xtlg2r5d12qc9CLMv46rCdkEbOEu4y2loZ
	 3moKvkbAyI3oqAXt/wggGDgRtAMXzLk1ZXbA9NmbV+t1mpu1rVl5kJYHV4k5e8uplYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TxPfrWFP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCE6606A320;
	Wed, 16 Dec 2026 16:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TxPfrWFP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 741CC1F00936;
	Wed, 16 Dec 2026 16:55:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440125;
	bh=cVLyru8PuI/tYJmXXgTN9QI/9gOGJkaio2/NDxqZYQw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TxPfrWFPTMJe6uJdFtcUQfOBjmKYGCXbVdzFWQFiQoKgwpxFzKUgA7zBYFiGFHWwa
	 t0TQBS2V8tiIWESHC05P2UiXACa+Aep6ioMwyXU2nwkjmtl874qWBsi1EriRNd3DAz
	 KuYIlamQGjvqh47TC/a1HlXU/2/omh1NRPZm8PoI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Francesco Valla <francesco@valla.it>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 941/986] spi: virtio: fix mode bits propagation from device to driver
Date: Wed, 16 Dec 2026 15:53:20 +0100
Message-ID: <20261216145351.539237428@linuxfoundation.org>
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

[ Upstream commit 4a55c15e6024d245281efe1f36590c477c83330e ]

The initial value of the device's mode_bits is set with an incorrect
mask, because VIRTIO_SPI_CS_HIGH and VIRTIO_SPI_MODE_LSB_FIRST are not
meant for the propagation of device capabilities but for transfers.
This has the effect of:

  - setting SPI_CS_HIGH when the device advertises support for CPOL=0;
  - setting SPI_LSB_FIRST when the device advertises support for CPOL=1;
  - completely ignoring the CS_HIGH support advertised by the device.

Use the correct VIRTIO_SPI_MF_ macros instead.

While at it, use the correct macros also for the mode_bits assignments
that follow, selecting the ones from the spi namespace (no functional
change there, since their value is the same as the corresponding ones
from the virtio namespace).

Fixes: f98cabe3f6cf ("SPI: Add virtio SPI driver")
Cc: stable@vger.kernel.org
Signed-off-by: Francesco Valla <francesco@valla.it>
Link: https://patch.msgid.link/20261129-spi-virtio-modebits-fix-v1-1-0a406aff25f7@valla.it
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/spi/spi-virtio.c |    9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -272,12 +272,13 @@ static void virtio_spi_read_config(struc
 	mode_func_supported =
 		virtio_cread32(vdev, offsetof(struct virtio_spi_config,
 					      mode_func_supported));
-	ctrl->mode_bits = mode_func_supported &
-			  (VIRTIO_SPI_CS_HIGH | VIRTIO_SPI_MODE_LSB_FIRST);
+	ctrl->mode_bits = 0;
+	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_CS_HIGH)
+		ctrl->mode_bits |= SPI_CS_HIGH;
 	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_CPHA_1)
-		ctrl->mode_bits |= VIRTIO_SPI_CPHA;
+		ctrl->mode_bits |= SPI_CPHA;
 	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_CPOL_1)
-		ctrl->mode_bits |= VIRTIO_SPI_CPOL;
+		ctrl->mode_bits |= SPI_CPOL;
 	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_LSB_FIRST)
 		ctrl->mode_bits |= SPI_LSB_FIRST;
 	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_LOOPBACK)


