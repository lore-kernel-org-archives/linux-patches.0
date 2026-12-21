Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869239;
	b=N4cfjGi+CGaGmvi7I49saY2WSuCXyQZIDU2+e34+dHBQBhxG9sRyZ4m+BH9wfzKp2Fio
	 mAGRD0eCqdHRreR95UulYRwtjz2oO8YUSTth5EpSGgfnyTunyKnEiQ2ftigamm7sP30v8
	 xx4mfVP9yvhPPShfTMl5Tk1d5BXV+dwzn/pJNwBy0Zos+lCZfGISmsZHCul2zdLQuJspC
	 Vc97UvXMRr/b5NNusabV1V6RBZLVP6OyqakH4TmOxXGHRV1kwb9uUoXoCi7ELkPg+P20q
	 +oEiRBdyP+DD5pbXLuu1w/5Z/MkL0kPbam+mQPsDNv4sk8p0owM/nJC3vwp2Plx60dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869239;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M5kR2z65wHsXX2AWFmNcpLg5j/1qdHxWokxsJuE838k=;
	b=ED6Z2bX3nKSIeMQWtnYcblQRjgrLD9YZZ/GUJk2Tl0fZdaOmTfHDi3sKr4iJdG+PmAa/
	 HoqyHmKXVWIn3YZnOjRpdn4X+rOAMZTIaI5GcOMcZSii0B3anV508ttBSxNMxU+9L1jUP
	 4U1cuapyq7sU8QTQVhnMzu19fGYBPokURbfERVuQqt4sGmspwJifNn5XLmbO+MfIq65Dr
	 TPzcitLGGRWUCEShpC69VuLphr8O9DrDTHA7mERgAIBFz9Kyz1y0l42b5t9LCH7bKncuu
	 +9Qbedxs/bU2QLSAx5v9cHdQ8iEe7ECLd3OJeY5IBOCXlyNUZQaJKn3Pvk2dk2KOS8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xuwgDmTd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D268A606A31A;
	Mon, 21 Dec 2026 16:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xuwgDmTd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F3BB1F000D9;
	Mon, 21 Dec 2026 16:07:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869239;
	bh=M5kR2z65wHsXX2AWFmNcpLg5j/1qdHxWokxsJuE838k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xuwgDmTdWpkJ0aWSxbswpFxPP7rUs9RQXwVCd+4OlISm7Jlo5r3nXzmGUPipIolK7
	 u/oXKs+rc8Bp6KTlAiIqJopMsbO3PHUCH4DDe7P8XlnjSs167fqP6FBqDDBEK98KGc
	 /SNMmUudogILVod4j/P0ScZBLrCr5VI39x//Jocw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haoran Wang <wanghr2026@mail.zgclab.edu.cn>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 272/359] accel/qaic: hold dma_resv lock when mapping imported buffers
Date: Mon, 21 Dec 2026 16:52:52 +0100
Message-ID: <20261221155112.366352935@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
index be3ceb8c51a09..988b8464e069c 100644
--- a/drivers/accel/qaic/qaic_data.c
+++ b/drivers/accel/qaic/qaic_data.c
@@ -895,7 +895,7 @@ static int qaic_prepare_import_bo(struct qaic_bo *bo, struct qaic_attach_slice_h
 	struct sg_table *sgt;
 	int ret;
 
-	sgt = dma_buf_map_attachment(obj->import_attach, hdr->dir);
+	sgt = dma_buf_map_attachment_unlocked(obj->import_attach, hdr->dir);
 	if (IS_ERR(sgt)) {
 		ret = PTR_ERR(sgt);
 		return ret;
@@ -936,7 +936,7 @@ static int qaic_prepare_bo(struct qaic_device *qdev, struct qaic_bo *bo,
 
 static void qaic_unprepare_import_bo(struct qaic_bo *bo)
 {
-	dma_buf_unmap_attachment(bo->base.import_attach, bo->sgt, bo->dir);
+	dma_buf_unmap_attachment_unlocked(bo->base.import_attach, bo->sgt, bo->dir);
 	bo->sgt = NULL;
 }
 
-- 
2.53.0



