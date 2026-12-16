Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437981;
	b=sioTyue2IQoAlOOc7owD9Ra/LQSS+YRTlZR+ZsW6/T47uSipb8R50f1XFUR8nEkZvV9m
	 SLcZ/r9n/l6yQtigAS8ES65n9mKCCFVMr5H4UqgT3Hl4R32wjYS9UBzKrI8kwewMnrLCA
	 6oiK1sSd+1+BUxW+rydisJrgowpGdM/9QPZN9yFNimsipmb5OVi9x+ksupQ9sP0Dqbhyo
	 Xw+IgnNEigjpGAfRjEjBxb45Mdm8wblFLfz8fRg8g/JflOQMWi2PUA9gTbkeRILHWeGZC
	 Hf8tfEx9PVwmBvEKrnCd3b5YFXtZGbyeE2DY/Q/QHcxoqgZpE6/2We+9PW482abNyYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437981;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MR0z7SCwLDnutWjsIYZ1lXonKKs7WG2/jCiwm+GL56Q=;
	b=mUOoLG58R0kHw6OGyJCqJeOeCkoU0htKgtogg1PvMpow0gsam7g074kqprV7WYz4khYI
	 qzAwY5/nBOnGZuWlg91bMN6tngrJ35lu8XQto0jCFXkA36IxhMBWyNGcg7ugxAOOPuKBD
	 2RjMfNuAqbHwtYkLeO8wqULvaBBNQZonF/kJcPol+0IKuVL+A2MklrjDG5uR0D+qU9/jE
	 wwamPNR23UEXSjsIB7KVfOrOBD3qwNe7RfNYma1oPO6W3on2a7/wSDcMP46Nur3OLRKq6
	 UQrBdF0zr2njG+HrEFxlqURfIJAHmkW1ASkut8ncIQfD98vDu1HVXBKO0v+oTm/ZKyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fADSnliU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A279606A31D;
	Wed, 16 Dec 2026 16:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fADSnliU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CEEE1F00936;
	Wed, 16 Dec 2026 16:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437981;
	bh=MR0z7SCwLDnutWjsIYZ1lXonKKs7WG2/jCiwm+GL56Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fADSnliUyaQGyUBaMBoopTYaIKkwwtqtVd02ioyFaseMu1C+xmlZVpiRqvtsGypkj
	 Bd24fhRyLezSDjW4gp6GYsywnRR6BO7+FWF5ubBa2Rhg4+fmL6sC4qyUl7ferVhxcY
	 kEBA+dcVKBmPqdrULJUxrXC8sE8FmQIJP73IyrTs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Francesco Valla <francesco@valla.it>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 178/986] spi: virtio: fix DMA alignment
Date: Wed, 16 Dec 2026 15:40:37 +0100
Message-ID: <20261216145333.787201831@linuxfoundation.org>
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
index acf9039839547..6aca31c7c5aad 100644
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



