Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911692;
	b=OzcXjCHi7a71iaW/39xy6EKbj8Jt0M7NdXQJhfFB3/zaviASo0S7htIhbSfQWctTlHqo
	 JHaP8ZYjrjoDiRn+OeJ79Y2k0eJrPeJ28qh/XVD03kFQXdusjDfXvSA5jsnCTQhe7tYDN
	 0nAM2rc1XACjpAf9krM9gY566G6F3pr+VZQhNLZiB/abC1UmnkTCmmf/5oLF2WDOZGrCw
	 WDhG3ZZPulXOoO0+ViuqrqTIfJi4GLD5qRu+zDwtTPIr69MVMvzLLIZrDAVMXovOQ/J6z
	 t8uYg5QuWiPbafCpAoZredExvkbQiKBYi47iFcVneUtHH+tB6ZDtxTFPUee3ho+bZ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911692;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zso5GI7ACyuJBp5FavVnJLV+zgn1tfP4hmpEw2BqNPw=;
	b=cqs6Mzu619mg0QcvnaDYCRDehYy9fjoYsJxZnQ4aYQj5PzXc9Gyd22XTK3ZIQ3E/cAmQ
	 X/esitouQrQYJDHQSLsrQzhqzpimbwfxj+BSiYQ2vhHSyVwHDltes2NAxOEHSC1V3oSTr
	 r/WtAjBcUdDygqqFlsgrCVZ/XBlryKYjbCayvNvG4bxgyo2HNVwvOtMAC68kLovQZf5h3
	 0uoYA9z3e6p+W1i4HTvoW3cXlXG5h2IxqfZjErPolpZ9/bNEgczwrnzpSvaa6O0UFQeTQ
	 nCgemURNkH1IRjFMezpEX88Vrx2gzQ63sJwjaNIrVEGvX/9BuDULTq0ldYSPoHNlyNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vgRYtWij;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6537606A31D;
	Thu, 10 Dec 2026 14:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vgRYtWij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 277651F0092B;
	Thu, 10 Dec 2026 14:08:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911691;
	bh=Zso5GI7ACyuJBp5FavVnJLV+zgn1tfP4hmpEw2BqNPw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vgRYtWij2yH+fsrRuk+3QoWURxQsj7kz/2M4wv0iahmHYNSpJmVxq1DUWkVSjUtYh
	 fybeShSsb4dPhVeCQp+RfFedrE4u1RYAjumpo/fbBeUMdbl/H2qoQMeJp1Z3QKM7Ds
	 x2qR68MzsSVhVxzIDyAB7i/bnWksGg2G1L6G3fWw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pavel Begunkov <asml.silence@gmail.com>,
	Mina Almasry <almasrymina@google.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 048/588] io_uring/zcrx: dont sync dma-bufs
Date: Thu, 10 Dec 2026 14:32:00 +0100
Message-ID: <20261210134033.265040742@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
[axboe: 6.18 syncs one niov at a time in io_zcrx_sync_for_device(),
which gets the ifq from io_pp_to_ifq(), and io_pp_zc_init() takes a
ctx ref rather than an ifq ref]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/zcrx.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index 385e6d793d177..133c0ca0a5596 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -299,14 +299,15 @@ static void io_zcrx_sync_for_device(struct page_pool *pool,
 				    struct net_iov *niov)
 {
 #if defined(CONFIG_HAS_DMA) && defined(CONFIG_DMA_NEED_SYNC)
+	struct io_zcrx_ifq *ifq = io_pp_to_ifq(pool);
 	dma_addr_t dma_addr;
 
 	unsigned niov_size;
 
-	if (!dma_dev_need_sync(pool->p.dev))
+	if (!ifq->kern_readable || !dma_dev_need_sync(pool->p.dev))
 		return;
 
-	niov_size = 1U << io_pp_to_ifq(pool)->niov_shift;
+	niov_size = 1U << ifq->niov_shift;
 	dma_addr = page_pool_get_dma_addr_netmem(net_iov_to_netmem(niov));
 	__dma_sync_single_for_device(pool->p.dev, dma_addr + pool->p.offset,
 				     niov_size, pool->p.dma_dir);
@@ -902,6 +903,10 @@ static int io_pp_zc_init(struct page_pool *pp)
 	if (ret)
 		return ret;
 
+	if (!ifq->kern_readable) {
+		pp->dma_sync_for_cpu = false;
+		pp->dma_sync = false;
+	}
 	percpu_ref_get(&ifq->ctx->refs);
 	return 0;
 }
-- 
2.53.0



