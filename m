Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386776;
	b=URJd7j4g5dkQbnED2jnd4OZjhfmBHYjSCj6xnzJWer+wvQUUCHM5WBHIFIrP2lWO101o
	 EIdHRAYsRwmRRzIs/H2SYSyrtx+HmcY9FsWUlCQJLfwphOPqNkI+jQimXkg1SJnI3GTHP
	 dV/hQc/3SIeuYhxZl0aByElUgjc8W61lQWYVYgqC50YXu98ZDDnEYVS6AQWgqAck/c9/I
	 zG/DAwnbiI/FLdxwAgSruEhdG5I+6Updb7D7mnf0nkdgsk+p9zpXvUG2GXniQ7L8tarYl
	 PUAzas1q34fJL9jSNUOV7NRNlCENFPIMcZihSV0MAYWmuYNz47WZhijHRXmg99ucevw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386776;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gV65OTiU+eHqasVOIPd0mReR3XlaAYMQ4+NqipN/cmc=;
	b=razldVJecppOZSBhLCIwLYDnTzGaOWHwOXTApGGTgO0EBy4plkzbdVyJAWEepry/kcKO
	 T9LV21xRg4XCX0oC09Ad0JanXQ7nZzMR/GNBUi3z1ZYJxITpmeTA8gfxk2rC+kQd5jaAW
	 8p4IW2dYPCymIIQAqAoyGmzIyf2hY8+W2htAuRpqezzdiaNHVceBOmzy2ZT6bazLB331e
	 mgv6LTQejySTzYYoaoFWBwMDqMpTDgOR+QLF/pdE3ZpvLtnfT21VxV7V6uZYfTZkdSTLq
	 Zu3lrQYF0z2Pc9bbST3zOXW8C9hnmmEkjXBTwzdbYWJlIArKh5nD6Yd5wCgz9upgNYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JWmj3pFC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 470F1606A322;
	Fri,  4 Dec 2026 12:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JWmj3pFC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2EBC1F000C2;
	Fri,  4 Dec 2026 12:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386776;
	bh=gV65OTiU+eHqasVOIPd0mReR3XlaAYMQ4+NqipN/cmc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JWmj3pFCpFLmI+ZiSltSxo7r4uLfjl6Deu561yVxI8Xs4067h7dKqy+kVPJ1r1DZL
	 gpS+Gpzrq0SZysPWqHL9zivH+Hv5jIl/x3aeDd3RpgO/I3aQNyQwb6veTuWnI2Xv/v
	 U76aBDEb94kS5wI/gcwnXXbivdVmwy5dFeGu0n80=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dezhen Lu <dezhen.lu@student.uni-tuebingen.de>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>
Subject: [PATCH 6.6 1072/1167] RDMA/mlx5: Fix DevX umem page size truncation for pages >= 4G
Date: Fri,  4 Dec 2026 19:08:19 +0900
Message-ID: <20261204100730.119432722@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Dezhen Lu <dezhen.lu@student.uni-tuebingen.de>

commit b5c11bf9759834731440806708143c40638dc2ff upstream.

devx_umem_find_best_pgsize() computes the page size in an unsigned long
but returns it as unsigned int, and devx_umem_reg_cmd_alloc() stores it
in an unsigned int. When the DMA mapping of the umem is contiguous and
aligned to 4 GiB or more, and the umem length is a multiple of that
size, ib_umem_find_best_pgoff() selects a page size >= 2^32. Since the
value is a power of two, the truncation turns it into 0 and the
registration fails with -EINVAL.

The umem log_page_size field is 5 bits wide on top of
MLX5_ADAPTER_PAGE_SHIFT, so the command can encode these page sizes.

Seen on two GH200 nodes (ConnectX-7, firmware 32.38.3056 and
32.43.1014) with a dma-buf exported from cudaMalloc memory: registering
4 GiB or 8 GiB umems at 4 GiB-aligned offsets of the dma-buf fails with
EINVAL every time, while 2 GiB umems at the same offsets and
ibv_reg_dmabuf_mr() of the same ranges succeed. Restricting the user
pgsz_bitmap to <= 2 GiB makes all of them succeed.

Other large physically contiguous buffers, such as a 16 GiB hugetlb
page on an arm64 kernel with 64K base pages, should hit the same path.

Use unsigned long for the page size, as commit f0c2427412b4
("RDMA/mlx5: Fix page_size variable overflow") already did for the MR
paths.

The bug was found by an AI coding assistant (Claude Opus 5.5, Anthropic)
during an audit of 32-bit truncations of page sizes and offsets in
drivers/infiniband/core and drivers/infiniband/hw/mlx5. The assistant
also wrote the reproducer and this patch. The reproducer was run on the
GH200 nodes described above.

Fixes: 7610ab57de56 ("RDMA/mlx5: Allow larger pages in DevX umem")
Cc: stable@vger.kernel.org
Signed-off-by: Dezhen Lu <dezhen.lu@student.uni-tuebingen.de>
Link: https://patch.msgid.link/20261103142804.67210-1-dezhen.lu@student.uni-tuebingen.de
Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/infiniband/hw/mlx5/devx.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/drivers/infiniband/hw/mlx5/devx.c
+++ b/drivers/infiniband/hw/mlx5/devx.c
@@ -2232,8 +2232,8 @@ static int devx_umem_get(struct mlx5_ib_
 	return 0;
 }
 
-static unsigned int devx_umem_find_best_pgsize(struct ib_umem *umem,
-					       unsigned long pgsz_bitmap)
+static unsigned long devx_umem_find_best_pgsize(struct ib_umem *umem,
+						unsigned long pgsz_bitmap)
 {
 	unsigned long page_size;
 
@@ -2271,7 +2271,7 @@ static int devx_umem_reg_cmd_alloc(struc
 				   int access)
 {
 	unsigned long pgsz_bitmap;
-	unsigned int page_size;
+	unsigned long page_size;
 	__be64 *mtt;
 	void *umem;
 	int ret;


