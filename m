Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389479;
	b=HoNF9OjPOpW5Y13WdHcDyWN+AqHdbZEvAJPLFhWwBMRM4zZ9CMN+hGl1fJF1m6DrhPjJ
	 beOZ/ZYgu+ztG3bujWsNext6psk1iGsvveJj43qafmNkfkOxObis7pV10rL+upTQyo6St
	 kprWfqe86ljcm5aDk+Kwya/daj2MicPBY2rOKEsrT1v6lC4PgXg2N+LhAbdKb+Oecd9kw
	 r7oBnt/4W+1/YIaPSkKQ/iI0MfLQarbeZP74RP/XyrDY8ySMplQECFrOYTciD06xzV4xI
	 5JPR6GOKvdKxlmXagTuHGtPwgQWIjNghTwj1MZ+wP4OhYNsghQKl0vAY/9v8xuItjAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389479;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mgmxggQYtS6pV5KA6U2mZS7hJ8eSbczL8BfEv+7FRjU=;
	b=2ZVRQd1569UYHbuOaPhsSiRWKF3COnlo4FCFP214GQbGULU01ICDLexgMq+j6NgyGLjn
	 hkkpStwImKhC0mDXEXW54RHcsxqwOakFriWoRQcRf1D7NkcPXCpDqQEVhnypa24Hr5J1Z
	 +wxFsK9+OSbdHSlCKqDsxTo1zX9ExOlaJtlGUwtt0RDrHfBLaSR/AKFBVTVWNd6brEAlt
	 E9W12URwOF0E3qZeU74RK4pM90R1SvONrwNWUJ4c47g3senPiOdKfkqKLu4KCOJ2b8xSB
	 QbrNZ4HysZH6ITP5t6HVgXOsYb2cbbRyoTW3wio7rQkK8430tqyedPkTHb6bkDuyeEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="W/I0wM71";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 655DD606A322;
	Fri,  4 Dec 2026 13:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W/I0wM71
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6AF91F000C2;
	Fri,  4 Dec 2026 13:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389479;
	bh=mgmxggQYtS6pV5KA6U2mZS7hJ8eSbczL8BfEv+7FRjU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W/I0wM71tgMoLCfZ8yr/Awie0nxRXLOdz4MbZ1VK6Y8WfY7J9RePgu2/aEguHrY4E
	 rojgV+jTGmdiGzL1m8jPxotESliJWRjZnwp3ARuetZEd6x1Y+o0YeywOCUtegLrCd4
	 1UcrFtx6XWfbyEFOLNfGVAOCvcr/ZLPPEjhW3OtU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christoph Hellwig <hch@lst.de>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.1 1006/1059] nvme-loop: release the target request when SG setup fails
Date: Fri,  4 Dec 2026 19:08:57 +0900
Message-ID: <20261204100710.046004730@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
 


