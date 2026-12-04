Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386792;
	b=C8M3PITNqntuBOUL1NSufivGkPfDjy5vElLQh+c0jj3JnJ4YeWBeq24LdyPUBqx8ItGW
	 s3O7167h0l//dHCzBNpm/Alax2jwEvPc4lIXGBeQUFI5c3TfK2zZ1WFzoiu/Y4hDxzlK9
	 kYnB0fB5Zkx/i5VUDNzi+CjIwepDqh7GaUQlHDaEZ9tE23ezlUt3RD6CNBpMLgGR2/P8D
	 2KHcds22uDg56TJrMFEaW4fp4PT0pvBQ/o2FFDCXIZqY4hnOwU/qh2K8JWXYstsJj8ANw
	 7xtKqoGMvl1wkN+EFHqWkoP1fqRYbP13t6D+eHs9IuSeniMUIHL1a49yoWudIp+Z0bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386792;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yS6eQVAlfZDY+S26nyrgFI34iXC5lGi8x+VvDBD3JSA=;
	b=BEr47DFxkfNqY3wnCcmIIfvLQNgmsNWBzJRTZjlpJcK7picirpti+NHu+CVsuNnXPzvK
	 m7V0z0FV6prZQr8XMYUlch/nGNgJqAUpf4+zY4Ju65y9XnfNI4T1A1u2XVUi7YUDX2QXV
	 jeWKi9N6Y5vu/a90lJIl5B9IfEPhVyCICA5pxlbzB+S2EgArxAiYFEQBIYndI4rkh7KpK
	 JeKq1V5GqAYyGjONFF8MFMKEFowB6gnwlgblQbTSAYbESvGNGDso8Q2Hsvv6O8YRLZOy+
	 BsD7i8P9ky2j8AvLOBWUVYTASdfJ5GqxiZw3Ed7/aWf0/EHWSndH7HwH/WDgXbVGoMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F2neB8w5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B77606A322;
	Fri,  4 Dec 2026 12:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F2neB8w5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E7621F000CE;
	Fri,  4 Dec 2026 12:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386791;
	bh=yS6eQVAlfZDY+S26nyrgFI34iXC5lGi8x+VvDBD3JSA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F2neB8w5rpVXK497pVuNVMzIRUcFAWT8CuwYVRrkxTyt+b2zMhSEnBnYtIjO/I5Cu
	 JDZaWnEfXBDh4TWeFnGXFBVjumKT6pkDdaC7ZkTXWHyE6OZvcflZE/u485vu8qyqyV
	 ZaCiWJBud91L6ri4RVlS+ZEpHYVtQjOydwA5jevM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bart Van Assche <bvanassche@acm.org>,
	Yehyeong Lee <yhlee@isslab.korea.ac.kr>,
	Leon Romanovsky <leon@kernel.org>
Subject: [PATCH 6.6 1076/1167] RDMA/srpt: widen the indirect RDMA context counters
Date: Fri,  4 Dec 2026 19:08:23 +0900
Message-ID: <20261204100730.224186552@linuxfoundation.org>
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

From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

commit 013eb66a8ef25ef531bf41d79815948ab4938571 upstream.

srpt_send_ioctx::n_rdma and ::n_rw_ctx are u8, and neither of the values
stored in them is bounded by 255.

n_rw_ctx counts the INDIRECT descriptors a command carries, and the count
guard in srpt_get_desc_tbl() admits data_out_desc_cnt plus
data_in_desc_cnt, so up to 510. At 256 descriptors n_rw_ctx wraps to
zero, and srpt_release_cmd() frees the contexts only when it is non-zero,
so every scatterlist and RDMA context the command allocated leaks.

n_rdma is not a descriptor count at all. It is the sum of the
rdma_rw_ctx_init() return values, which is the number of work requests
each context needs, accumulated by ioctx->n_rdma += ret. A handful of
descriptors for large transfers can pass 255 on their own, with no
unusual descriptor count involved. A wrapped n_rdma is then handed to
atomic_sub_return(ioctx->n_rdma, &ch->sq_wr_avail) and tested by
WARN_ON(ioctx->n_rdma <= 0), so the send queue work request accounting
drifts too.

Make both counters int, the type the values they accumulate already have.

Fixes: b99f8e4d7bcd ("IB/srpt: convert to the generic RDMA READ/WRITE API")
Cc: stable@vger.kernel.org
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Link: https://patch.msgid.link/20261025013748.3755639-4-yhlee@isslab.korea.ac.kr
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/infiniband/ulp/srpt/ib_srpt.c |    2 +-
 drivers/infiniband/ulp/srpt/ib_srpt.h |    4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

--- a/drivers/infiniband/ulp/srpt/ib_srpt.c
+++ b/drivers/infiniband/ulp/srpt/ib_srpt.c
@@ -959,7 +959,7 @@ static int srpt_alloc_rw_ctxs(struct srp
 	struct srpt_rdma_ch *ch = ioctx->ch;
 	struct scatterlist *prev = NULL;
 	unsigned prev_nents;
-	u8 n_rdma, n_rw_ctx;
+	int n_rdma, n_rw_ctx;
 	int ret, i;
 
 	if (nbufs == 1) {
--- a/drivers/infiniband/ulp/srpt/ib_srpt.h
+++ b/drivers/infiniband/ulp/srpt/ib_srpt.h
@@ -223,8 +223,8 @@ struct srpt_send_ioctx {
 	struct ib_cqe		rdma_cqe;
 	enum srpt_command_state	state;
 	struct se_cmd		cmd;
-	u8			n_rdma;
-	u8			n_rw_ctx;
+	int			n_rdma;
+	int			n_rw_ctx;
 	bool			queue_status_only;
 	u8			sense_data[TRANSPORT_SENSE_BUFFER];
 };


