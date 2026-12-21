Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869927;
	b=bwgvQauHEHlqcWewxi452yW38ByUPgvLCCg7AVJy26NZ2QhS341/huHF5PlGPGwAGm/W
	 wFx4l31h5m+k8PS1Okib3fXBLdaHIfxxqBfUy+QPGpMhMJSoC4wuHbUhE0WGYCN7dOUx2
	 4+wcWEKUp5qVyKOF/4CJ8qCduyVSoY4DrSIk9tXnp4b1tHct/Zz+8mpOP4OEmIzHVNqUd
	 mpsyFe3MQ4QYFoCs39egCi2tvkIjRBNNvkLIEBW4/eZF6FA2SdElsM0dJZdXS+YRw0l9o
	 rUDPi3EUhLjN5d3LEC/siI7GICXvYI3MkrecVVxYadXmjU1hP/iCTexFRPBAAWQTsPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869927;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CwclwPuKQS9oqO/7ry1hc0F31GW//jgY0iUmw0cHPDs=;
	b=IxLs+k6GxwE15dga5iBrM2NqyDt6esZGJCctZDykX/OuFcb7D3BBHdYdYhWonR/Ecm3O
	 k9syTSJBo9KJD2YVpF7sANAP7Drc9oov4zWwD8LSnhgh2tJyqDGA4hpC1C52iv1S2ELRn
	 wgkaaopsCGut6Lba2fMfP2RNS4uH5P5RrA+tyHfHZXS9YZm+UbfB8SFQ2ma148BDofIQL
	 VNCtWaMkR+YddQWaQz6uvu5qVddpiMmC0F+8wyqzygizXfc0/s0u/UeutNJcNp4+KaeuY
	 mKJ1F6teVZvUARzOYW2dUIMKhauDjwJg2CfZvypsQ6dMvxWPXeuC6HnCHfVOlaKsiGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0Gxrf2vD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 527B6606A31A;
	Mon, 21 Dec 2026 16:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0Gxrf2vD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4E7C1F000D9;
	Mon, 21 Dec 2026 16:18:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869927;
	bh=CwclwPuKQS9oqO/7ry1hc0F31GW//jgY0iUmw0cHPDs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0Gxrf2vD+IlAEx/BRE+7Aw8GWSdgS0GnrMkRXnB7ggXXd6Fl1/+2MtCIap+/XYsgX
	 YAQaMh9bNf0scbBlgBk1ngKDmPqk+NZlNg9arZbgjWEjVHmCPsfwwP2ba2y102nfGx
	 rl1RHYZIabb9SlSqXcrvzS/5ONaOu6bHc/UgcNfg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haoran Wang <wanghr2026@mail.zgclab.edu.cn>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 233/336] accel/qaic: hold dma_resv lock when mapping imported buffers
Date: Mon, 21 Dec 2026 16:52:54 +0100
Message-ID: <20261221155108.790402050@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>

[ Upstream commit 4e517da1a6753d9d03fa620d5b22d82c1c5db497 ]

qaic_prepare_import_bo() maps an imported dma-buf with
dma_buf_map_attachment() and qaic_unprepare_import_bo() unmaps it with
dma_buf_unmap_attachment().  Those are the locked variants: the dma-buf
locking convention requires importers to hold the buffer's reservation
lock when calling them, and both assert it via dma_resv_assert_held(),
i.e. lockdep_assert_held() on attach->dmabuf->resv.

qaic calls both without holding the reservation lock, so on a
lockdep-enabled kernel every slice attach/detach against an imported
buffer trips the lockdep assertion (a WARNING with a backtrace).

Use the dedicated dma_buf_map_attachment_unlocked() and
dma_buf_unmap_attachment_unlocked() helpers, which take the reservation
lock around the map and unmap calls.

Fixes: ff13be830333 ("accel/qaic: Add datapath")
Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
Reviewed-by: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Signed-off-by: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Link: https://patch.msgid.link/179620523445.1748.9890336734113660703@mail.zgclab.edu.cn
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/accel/qaic/qaic_data.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/qaic/qaic_data.c b/drivers/accel/qaic/qaic_data.c
index de8cb4bc158a8..0b3a652914ec8 100644
--- a/drivers/accel/qaic/qaic_data.c
+++ b/drivers/accel/qaic/qaic_data.c
@@ -866,7 +866,7 @@ static int qaic_prepare_import_bo(struct qaic_bo *bo, struct qaic_attach_slice_h
 	struct sg_table *sgt;
 	int ret;
 
-	sgt = dma_buf_map_attachment(obj->import_attach, hdr->dir);
+	sgt = dma_buf_map_attachment_unlocked(obj->import_attach, hdr->dir);
 	if (IS_ERR(sgt)) {
 		ret = PTR_ERR(sgt);
 		return ret;
@@ -907,7 +907,7 @@ static int qaic_prepare_bo(struct qaic_device *qdev, struct qaic_bo *bo,
 
 static void qaic_unprepare_import_bo(struct qaic_bo *bo)
 {
-	dma_buf_unmap_attachment(bo->base.import_attach, bo->sgt, bo->dir);
+	dma_buf_unmap_attachment_unlocked(bo->base.import_attach, bo->sgt, bo->dir);
 	bo->sgt = NULL;
 }
 
-- 
2.53.0



