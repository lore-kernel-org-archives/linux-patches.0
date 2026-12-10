Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910335;
	b=HsEomsdniZH8fGo2AkqPVGrsgKAQW5PoOR/j41dPnPHTpdRxPFljiwkOrT1PIhYKSfeW
	 5Tf4d6HADebdYJTIkMYMuXVtVoi6iUBYTdKe9QdzRE8s0Mj462JSzwVqUAxGSSXS9vHe0
	 L1lYpruRQ3ecQsRIrVLiAsAIoA6nCpLhd/6rQ9v7eRnBzFeOX27U4Z1fZomsNZWr6QZFs
	 UOrl2cCo25Szfk8xYfOeH3UthMmpenCPeLdUQwxj6c9JFpgwScU420dLeOFuB0DLIxvN/
	 boa/11+9IfU0woxUi1X7FL+x9zOCsDQFeniWUIqjPhcYiTL6m7AqYveFTuLB2U7PoUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910335;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w6xlfMk0EkHNsBbNZ+IERkccziXBHw0Gg9UJkhiKqks=;
	b=1131AZ9qc0htplQmPZO0Nq1jOTN9tWY1dOUCmOdoTUX/n1OA4H6GiU5OzdBgZ+MBILeN
	 7dWqUGRCbNBUIEK38uOwvd9S1kmSfhkKBiLLAM6vNOtVH8Y7heciZDBhqCn3IPgzHC6CU
	 fjVJTrqpUPpWdBCAo+U6kiPNpG1+L6iFfFu+Fi77GMimze8tQVdQqwcHvIjaYIK1FZEO4
	 VGOfF1A5LguC6c9r2jgQb9Skjrbx+KvO7zUU4a238JPAMVn7HnlU/iFfaV5/E2OrD9nhZ
	 sOOqwm+eWhHLfmVIf+LwnHEeEm5bPnz9aXWL5ckfFgZITwXsZ5n1FJM+3GPIAlboAxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xgqzJavU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A4E606A31D;
	Thu, 10 Dec 2026 13:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xgqzJavU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 361B41F0092B;
	Thu, 10 Dec 2026 13:45:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910335;
	bh=w6xlfMk0EkHNsBbNZ+IERkccziXBHw0Gg9UJkhiKqks=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xgqzJavUCI+cewV+UJ1QxeweRyXVGVZ5v7EaKBnRz0+okpKFGlC/p3r71V/ycsMrC
	 P8l67pCgbzh0mVY9pyPFqNDxMMCDKCSOTtC/F5S2k8A8ClvhSstbMI07frTOVc9fnx
	 TJMuUahBRDy/ajPK56VkHjb1yoD5Zfp6xB5IwGO8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pavel Begunkov <asml.silence@gmail.com>,
	Mina Almasry <almasrymina@google.com>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 7.3 037/509] io_uring/zcrx: dont sync dma-bufs
Date: Thu, 10 Dec 2026 14:33:04 +0100
Message-ID: <20261210134024.258870035@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Pavel Begunkov <asml.silence@gmail.com>

Commit 7e3dc305a86e40ce1f9cd926ecd06d339468f5cb upstream.

dma-bufs follow different synchronisation rules comparing to normal
memory, the user accessing it must use proper API like
DMA_BUF_IOCTL_SYNC. Don't sync dma-buf backed buffers with the
dma_sync_*() family of helpers.

Fixes: a5c98e9424573 ("io_uring/zcrx: dmabuf backed zerocopy receive")
Cc: stable@vger.kernel.org
Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
Reviewed-by: Mina Almasry <almasrymina@google.com>
Link: https://patch.msgid.link/8e93a756a3b8fea2be7935d34e1b833fd98e40ea.1796301395.git.asml.silence@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 io_uring/zcrx.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -354,7 +354,7 @@ static void zcrx_sync_for_device(struct
 	unsigned i, niov_size;
 	dma_addr_t dma_addr;
 
-	if (!dma_dev_need_sync(dev))
+	if (!zcrx->kern_readable || !dma_dev_need_sync(dev))
 		return;
 	niov_size = 1U << zcrx->niov_shift;
 
@@ -1425,6 +1425,10 @@ static int io_pp_zc_init(struct page_poo
 	if (pp->p.dma_dir != DMA_FROM_DEVICE)
 		return -EOPNOTSUPP;
 
+	if (!ifq->kern_readable) {
+		pp->dma_sync_for_cpu = false;
+		pp->dma_sync = false;
+	}
 	refcount_inc(&ifq->refs);
 	return 0;
 }


