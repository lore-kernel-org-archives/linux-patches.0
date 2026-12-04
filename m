Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386783;
	b=OFN2hlN+MlzVqtPNoA3fYq607/LeO41r2ZsNlqHVD9y7R2DYommKpxQWpUA6HPVL8uFp
	 O5VgGdnlMyFLVZdsSGEErV/i36U/bYXbl49+Nx6dCx7lPqL/s0RxNEWkc4Zfz2AD8yKdF
	 8M8P3/zCVJGq017K+q2DOd6BwBaw8Ip/jqlPedpUCphTwMVpBL3HqIsoqiGPKHs6XAPu3
	 KMNk5swoqsdWG+30gSB4bOsLoA8C+KjeHK4Q/5USRUuCkNnisUHLU3qksjpBjO2HR1iKY
	 29cxoxqy3EQkCW3sfcGuY7I7p5gkDywUwH5YyFF+Uml+HTNJ1Z1BrpZBO5euPIlLplg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386783;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7Rjw+apWKVzWSfoGP7EhWGar3wODfENsy1CL04pQGa8=;
	b=kQpoyjN+1VZvOjLb2vDE3lOFvMjqnrTOIx2MqOqXR5dDLw5ux6vnomihAQy6MTLlOjJ+
	 AdA+3QRPuYbBhnZ73CFVc12WrT0wqVl+Chg/v8aaYBJnuORi7tMAYdTUR5/QJsvzbo22X
	 S+H4pg9QKQamtBsBDPKlFfdv3z3+YdwKDjgdcHwoz/tsCXrbi36bRf94d8xGddDbYDg/3
	 9hpghk9Tgb3mnYVVqXfvKgCQfIpH5iogsk3f4/7WwFv05SzgOa36strDhBoBznG2MDdbX
	 PV8V+4dXZd9uo4HIGmqu+Hys36KtWulznV7AahXhtfgYyUr3qQ5E/AyPW7tNyo9qsXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1hZACTPN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E22C0606A322;
	Fri,  4 Dec 2026 12:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1hZACTPN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CE4A1F000C2;
	Fri,  4 Dec 2026 12:19:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386782;
	bh=7Rjw+apWKVzWSfoGP7EhWGar3wODfENsy1CL04pQGa8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1hZACTPNbYluU7ie+anZltwCB+xSKAYY0VsdfbBlFKMfSnXc6NrDfEGye9qxGI5DP
	 KVRQQNqUJE97WiSHksjERyqSsc45Hb1QXIGtEV8+tlNUBcOFt4D9RtkyrX+RTURadm
	 zKsOnsY0HJrW87lNzh4S96Ac677wwO/JnUQQl/10=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christoph Hellwig <hch@lst.de>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.6 1110/1167] nvme-loop: release the target request when SG setup fails
Date: Fri,  4 Dec 2026 19:08:57 +0900
Message-ID: <20261204100731.098612154@linuxfoundation.org>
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

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit f2937481c28033e10e8a29b8742a767e73c696df upstream.

nvme_loop_queue_rq() calls nvmet_req_init(), which takes a reference on
the submission queue percpu ref, pins the namespace and, for a
reservation-enabled namespace, takes a per-controller PR reference.  If
sg_alloc_table_chained() then fails under memory pressure, the function
returns BLK_STS_RESOURCE without calling nvmet_req_uninit().  blk-mq
retries the same request and nvmet_req_init() overwrites req->ns and
req->pc_ref, leaking the queue, namespace and PR references taken by the
failed attempt each time this happens.

Release the request before returning BLK_STS_RESOURCE.

Fixes: 3a85a5de29ea ("nvme-loop: add a NVMe loopback host driver")
Cc: stable@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/target/loop.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/nvme/target/loop.c
+++ b/drivers/nvme/target/loop.c
@@ -158,6 +158,7 @@ static blk_status_t nvme_loop_queue_rq(s
 				blk_rq_nr_phys_segments(req),
 				iod->sg_table.sgl, NVME_INLINE_SG_CNT)) {
 			nvme_cleanup_cmd(req);
+			nvmet_req_uninit(&iod->req);
 			return BLK_STS_RESOURCE;
 		}
 


