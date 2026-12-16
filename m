Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433345;
	b=f5SA7RASPpS1FYk2mc3mj+DFBG5bodvThVrGYtSfsAtrbUZzVA0Fd8Vaebd7E8fcY+v4
	 d+RdstjECIEu2Zg0J2dGo8CiTz6if6/12Ka1AwNuBzhJNx7VylFPLWkr2erGOFbZYWlGG
	 Eq3pMbw76oTjisJsGyF5eObiXqYsxRglzhtA9XeqaL50c3ZHpwobEMDSZKxcDWp/mjw3a
	 QewNM568LvylnSU9L5u+yJmeLeS3VL1zjFfTbEQrXStluUUHquTHgsDvIl7hpIQj2l0Hj
	 izTPzTR/95grIsdb03O5dELIHil5KZMYqPnAqak0xFnQBD7hwMigEhbbDpA0T8nCpJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433345;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d2Ut3y+GlzOMZcouSCdvmKpkVNxaugQQ1j++zaSQXsY=;
	b=nSrd1XYNCx8bIZxCPFTnrWgsx1Umd5/KdJG262aPEas4jkyL6A6EKCvEFzDVLsmiAm7E
	 4nlhTe84M2Sq+c4Cm2NxtaZmrokxf/98NvHyvB2vp+I1MbYvzUQyimqMY+r3hqqljLf80
	 HJHOGUseCba0bpXXCumdMab/DsHxhBA2C+VU4TOwkUPAUAApxlv9QwwsUNFknPWuFx61o
	 ArdTzUUHMN/g2ANI26/VWciGir5bWMo5ivoucutas+lpdeKKPCCXJdQNY7hk/rgiVdjJQ
	 Y2vYkhlvJumR2lQZ3UFLOCPnXFJOyzOQFiIwNqhWc0ol12qe6ImmFFul4PFCE6Pl7WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ogeMUMOm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0ED606A31D;
	Wed, 16 Dec 2026 15:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ogeMUMOm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2ADB1F01562;
	Wed, 16 Dec 2026 15:02:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433345;
	bh=d2Ut3y+GlzOMZcouSCdvmKpkVNxaugQQ1j++zaSQXsY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ogeMUMOmbjT9Q7Us9VvtzJZkNkdZnX4UZ4s0e50i3aAGlueb3aYoKKrltyFSKtSeF
	 aVw+6v+EYqhpAZe0rWe7uhMEmD8oaSMT8sP5Nyqp1uP731nJlKaVR2ERsj3/nGuUmt
	 tVx7ZXO2ZA8K6dNtvQLIikXmwdn72VmOyu4yCl40=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Francesco Valla <francesco@valla.it>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0172/1124] spi: virtio: fix DMA alignment
Date: Wed, 16 Dec 2026 15:38:33 +0100
Message-ID: <20261216145346.867346492@linuxfoundation.org>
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

[ Upstream commit d59338d3f934033afa4c1ef9c28041eedae7aceb ]

The 'result' field is used for DMA_FROM_DEVICE operations but can share
a cacheline with its neighbors, which are instead written by the CPU.
On non-cache-coherent platforms where ARCH_DMA_MINALIGN is larger than
L1_CACHE_BYTES (e.g.: arm64, where they respectively are 128 and 64),
this can lead to data corruption on 'completion'.

Ensure 'result' is placed in his own cacheline. The ____cacheline_aligned
marker on 'transfer_head', which is only used for DMA_TO_DEVICE
operations, can now safely be dropped.

Fixes: f98cabe3f6cf ("SPI: Add virtio SPI driver")
Signed-off-by: Francesco Valla <francesco@valla.it>
Link: https://patch.msgid.link/20261211-spi-virtio-dma-fix-v1-1-37aa264e6a1c@valla.it
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-virtio.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index bbc1edbd3b006..f596ab192e50d 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/completion.h>
+#include <linux/dma-mapping.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/module.h>
@@ -22,8 +23,11 @@ struct virtio_spi_req {
 	struct completion completion;
 	const u8 *tx_buf;
 	u8 *rx_buf;
-	struct spi_transfer_head transfer_head	____cacheline_aligned;
+	struct spi_transfer_head transfer_head;
+
+	__dma_from_device_group_begin();
 	struct spi_transfer_result result;
+	__dma_from_device_group_end();
 };
 
 struct virtio_spi_priv {
-- 
2.53.0



