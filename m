Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380575;
	b=PBXF0SWxjYPewIyNrlPwLwL2EsVenKRgXBaPAMK6J6uMnXLMAo4Gj8XBKWqlG44dKvz6
	 U9DPzXgDXRcLBzMbvbg1Dad7MJxQJKhT8mFU6VCx8RO4+4TOUbcXuzT1z1h83vGpjcmrx
	 IDMiRSNEzBuamtFAhZqKby4mdPzWuUusbhfThAnTiQiun9u1p074a5UshJ49kPui1PvH7
	 pWx0ETpWXjczNi9EU0+TGC6+78LWVguIpfpmnJjP6I4oPbPqr6jPL6Us20jWamZEaw5M6
	 p974p7TTlkTbawrFRg+6uDmYSFtin0NZ6dXFAYiPrOAhQtpPmaxC0LzSUvpw3nJ18bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380575;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F9tGyTs8G3K35bGVqxFaT1V4+BObohyqr1kKfiCqUVc=;
	b=QmfnajuR67uq0T+o5h1J11070kYp/ez9qi/NcpnF0TY3zI/SKkawH+C0g29GP4hCs3BC
	 n1vFEfHycFhuRRpaR9SjNEB8PlcbmPPWFoqx8QHMvZreC4PYqLUyKd0G+43D9Zouhb2rn
	 BjC5E0MhrupJ5283NMo6W+HXbLW4PWyqXnd2yy/yh6oKWu0jouALLMMeCBhq4Oy7KxhsR
	 6byzuKlf6ccaiJ1juu99SntYW5kl7n8ZM4X8SOiq0YTP9ehUnpqxN44wNZodmKavwIOyG
	 ulcKsBF21yk8TBeZ+IDcCIrFQ/yAaeIY7/+HJnwOmS2RpqnaCI3Z4veF03soSagoTRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RdV7sD3z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A685606A683;
	Fri,  4 Dec 2026 10:36:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RdV7sD3z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7780F1F000CE;
	Fri,  4 Dec 2026 10:36:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380574;
	bh=F9tGyTs8G3K35bGVqxFaT1V4+BObohyqr1kKfiCqUVc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RdV7sD3zXmLO6HUtRVKHCRywTpK6njFBxth02BXWf/B+THu5POFCWnvHUH7yHhUss
	 c6Vtc1dJWscHCidLgLCCJGppG7OQcqW/3zImN3FUv/9a1dKrv8AfiWNgcLUfFGq1LM
	 qxCySj/45e+WQVleIpK5+IThFMI8jRdbVDLH6IgQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>,
	Ming Lei <tom.leiming@gmail.com>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 7.3 333/742] selftests: ublk: fix the build and file offsets on 32-bit
Date: Fri,  4 Dec 2026 19:03:17 +0900
Message-ID: <20261204100643.896943764@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Sasha Levin <sashal@kernel.org>

[ Upstream commit 3197517875fdcfae1e9b5a4dcaf35cbbd66c413c ]

kublk puts pointers into 64-bit UAPI and SQE fields with a plain (__u64)
cast. ublk builds with -Werror, so it fails to build on 32-bit
architectures:

  batch.c:379:42: error: cast from pointer to integer of different size [-Werror=pointer-to-int-cast]

Cast through uintptr_t. kublk also passes 64-bit user copy offsets,
which start at UBLKSRV_IO_BUF_OFFSET (2 GB), to pread() and pwrite(),
and with glibc those are truncated to a 32-bit off_t there. Build with
-D_FILE_OFFSET_BITS=64 as well.

Signed-off-by: Sasha Levin <sashal@kernel.org>
Reviewed-by: Ming Lei <tom.leiming@gmail.com>
Link: https://patch.msgid.link/20261103163928.641519-1-sashal@kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Stable-dep-of: d9667b1a6a33 ("selftests/ublk: use the configured kernel UAPI headers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/testing/selftests/ublk/Makefile | 1 +
 tools/testing/selftests/ublk/batch.c  | 6 +++---
 tools/testing/selftests/ublk/ctrl.c   | 2 +-
 tools/testing/selftests/ublk/kublk.c  | 2 +-
 4 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/ublk/Makefile b/tools/testing/selftests/ublk/Makefile
index fc64b8f028332..1a50d4695c9fa 100644
--- a/tools/testing/selftests/ublk/Makefile
+++ b/tools/testing/selftests/ublk/Makefile
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0
 
 CFLAGS += -O3 -Wl,-no-as-needed -Wall -I $(top_srcdir)/usr/include
+CFLAGS += -D_FILE_OFFSET_BITS=64
 ifneq ($(WERROR),0)
 	CFLAGS += -Werror
 endif
diff --git a/tools/testing/selftests/ublk/batch.c b/tools/testing/selftests/ublk/batch.c
index d8d9ebed5979f..00957d55c4494 100644
--- a/tools/testing/selftests/ublk/batch.c
+++ b/tools/testing/selftests/ublk/batch.c
@@ -376,10 +376,10 @@ static int __ublk_batch_queue_prep_io_cmds(struct ublk_thread *t, struct ublk_qu
 		if (ublk_queue_use_auto_zc(q))
 			elem->buf_index = ublk_batch_io_buf_idx(t, q, i);
 		else if (!ublk_queue_no_buf(q))
-			elem->buf_addr = (__u64)io->buf_addr;
+			elem->buf_addr = (__u64)(uintptr_t)io->buf_addr;
 	}
 
-	sqe->addr = (__u64)buf;
+	sqe->addr = (__u64)(uintptr_t)buf;
 	sqe->len = t->commit_buf_elem_size * nr_elem;
 
 	ublk_init_batch_cmd(t, q->q_id, sqe, UBLK_U_IO_PREP_IO_CMDS,
@@ -466,7 +466,7 @@ static void __ublk_batch_commit_io_cmds(struct ublk_thread *t,
 
 	ublk_io_alloc_sqes(t, &sqe, 1);
 	buf_idx = cb->buf_idx;
-	sqe->addr = (__u64)cb->elem;
+	sqe->addr = (__u64)(uintptr_t)cb->elem;
 	sqe->len = nr_elem * t->commit_buf_elem_size;
 
 	/* commit isn't per-queue command */
diff --git a/tools/testing/selftests/ublk/ctrl.c b/tools/testing/selftests/ublk/ctrl.c
index 53d54799f9097..5e0762cfc4eae 100644
--- a/tools/testing/selftests/ublk/ctrl.c
+++ b/tools/testing/selftests/ublk/ctrl.c
@@ -204,7 +204,7 @@ int ublk_ctrl_get_params(struct ublk_dev *dev,
 	struct ublk_ctrl_cmd_data data = {
 		.cmd_op	= UBLK_U_CMD_GET_PARAMS,
 		.flags	= CTRL_CMD_HAS_BUF,
-		.addr = (__u64)params,
+		.addr = (__u64)(uintptr_t)params,
 		.len = sizeof(*params),
 	};
 
diff --git a/tools/testing/selftests/ublk/kublk.c b/tools/testing/selftests/ublk/kublk.c
index 5a4ff689c1f7a..115f25351d309 100644
--- a/tools/testing/selftests/ublk/kublk.c
+++ b/tools/testing/selftests/ublk/kublk.c
@@ -148,7 +148,7 @@ static int ublk_ctrl_get_affinity(struct ublk_dev *ctrl_dev, cpu_set_t **ptr_buf
 	for (i = 0; i < ctrl_dev->dev_info.nr_hw_queues; i++) {
 		data.data[0] = i;
 		data.len = sizeof(cpu_set_t);
-		data.addr = (__u64)&buf[i];
+		data.addr = (__u64)(uintptr_t)&buf[i];
 
 		ret = __ublk_ctrl_cmd(ctrl_dev, &data);
 		if (ret < 0) {
-- 
2.53.0



