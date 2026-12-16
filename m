Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436593;
	b=k7NgEfjwHkeQIAd5/32UH4sRKYpcc+zMQTlcqHHxXveWPaO3LdbNF5oDLR0fLxMEH/Zx
	 aSErZ9BwRAKijml5GHVGVT0N6VriIE9kvS5akgECTPPU8zcvpyWjF4ZymVTmUBMYUSkX2
	 3Q+9i9Q5SPNPybbtT5N8WnTv0MGKW2ev8LH93ActJrgXAGACVh9TW7b4jrLufrEvijUSy
	 NUTGXq1gkUWsTiNZbiw13XQjsyDgSJPFIjbTbRV35NGJXlYkXlepIS70DJ4i3TAzG9aA2
	 mPCTE4aKbbF+bZx/No5MqcudxCErC8OJilKjO5Lapp385XU9XDucxy2XQkxkUWp0sAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436593;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7brkBJypBqMYLhMY60d8BtRbj79elOamsnyMnZGQ+p0=;
	b=0Mrq4exLRRT5E59HSyJ4NYxpKvf/QKOOEGmUAi1HyQc/5IcnpvxeHfn56V75Vo3d88cs
	 p5Mi/hr1/YvOA7Pczvov8eBuiyGKoAJLDMCH+S23EXtCEd4z/POiWvCH4WCnyLMv/8D2s
	 V3GvdGIaL/bF2yn9sJrzk80csNfkXca9oL9tiQopsW5CwIw/QJVb0qD78ZEwTfwk+9ckr
	 oAAa3pHcpg/AqtDv+O2WJSzxNIeigmmUIPxqdypy/BKQzP1zybXRuT/ShxazGNr068Vwt
	 7FXnKHXSHG5LXLmZ20aYhvj5ey7HAQsR9an7LoR2aKnOxdUUc6Jt0Z7cMXVN8gBcmiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Fzmoy0F4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA79606A33D;
	Wed, 16 Dec 2026 15:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Fzmoy0F4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 684CE1F00936;
	Wed, 16 Dec 2026 15:56:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436593;
	bh=7brkBJypBqMYLhMY60d8BtRbj79elOamsnyMnZGQ+p0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fzmoy0F41Rg9OSeDwQgVfcDHBCOVQFH91GlQOG3sDYBeVYQtXNhJm2Jnn5K38qSBP
	 dEp4eYm6b3Gw82jmBtVrtGnijlaZghzK+umRyQztxA5yIPi0fON355yuBFJ8MO7EB/
	 wXhoW3vDAMv3zQINEgph87DjYUZJ7l74hjPTFm28=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Francesco Valla <francesco@valla.it>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1104/1124] spi: virtio: fix mode bits propagation from device to driver
Date: Wed, 16 Dec 2026 15:54:05 +0100
Message-ID: <20261216145410.509501509@linuxfoundation.org>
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
@@ -271,12 +271,13 @@ static void virtio_spi_read_config(struc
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


