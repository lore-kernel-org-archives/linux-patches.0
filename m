Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381279;
	b=zriaAy2gDpCOJCBa9krynbrZT8fykEknQsky7K6hyTMdM3OHOo5hkIbtRhwL1rorAHkw
	 da3ogWDcVnQAK4YnE4GU9l6/MlhLickeSbX0FHnu8/Ys+RW6lElP6L/4os5Z3w8oA70tH
	 FSrU+t/+/0U7NtscN7bxh4h+GKCw6tWYdgn24Te6lkUKcSeXadDoek/wbhQwPfbZGa+FL
	 Aqe7Shrbi4BPSTsL5SXG195or3QfxZBxzLEevyBlqbGofr/awOx2sK6Nopj0XxKR7H09S
	 8cEyW7BdhkyNmtrIjHJLF90cNx0IoFKbYwSfp33laa9mzkv5jAk5CRU5nRv2CBiMcGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381279;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X/5vrghV54O3Bl18pHN7ZBt+3nglnK7/JWO0n/ZwNvA=;
	b=wb1Bb5q4/hs7wLqC8vJ7WI/V1Cm15Gcy28qW8XXx9AsRyQy9WAGV1eYJvxaiUjA3IMvw
	 Q+Qu6E/Z2RLwSWt/Aoakl78Y92hxOm5A9M2uiawOXzFT5uDIOaAmsDFo0QSTOBwszLriR
	 Lt9jBCriB2UXd2ZftRxV8Sy+0NxAt/XgQ5N+HiG5u4OkPdq8POxOziLK+ETn7phOyZaFW
	 i4mqdS3x0sEA2GD5AKO15zLWzv4hwHWxJ4cXc8jnmEqfynS0x9XIcKh6gBVfi/XlUvo0K
	 M0odskAHMsxLlTnT4tddFjoNLNUrL1Y9puxfC/6B9W6oXmhd/Mqw4FdtcEjlZ/WojWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="M/UeeE4Z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2477B606A6A3;
	Fri,  4 Dec 2026 10:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M/UeeE4Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E8371F00A12;
	Fri,  4 Dec 2026 10:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381278;
	bh=X/5vrghV54O3Bl18pHN7ZBt+3nglnK7/JWO0n/ZwNvA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M/UeeE4Z4RwGaxuvUe5+HPNvT6KXWF0xpLrib5TsUCVFURXKxG84Le8VINBwUGN0W
	 tBSfMIbk6atazrDbSuuMndSt86YNbO5IYM+ioqPnnGlTYdZh2UXgDC4PYColQ/iZtZ
	 +9ELE3RVgq14LTmtE9rwjPx+f6iax85yt6i/y+DY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christoph Hellwig <hch@lst.de>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 7.3 636/742] nvme-loop: release the target request when SG setup fails
Date: Fri,  4 Dec 2026 19:08:20 +0900
Message-ID: <20261204100651.991489726@linuxfoundation.org>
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
@@ -159,6 +159,7 @@ static blk_status_t nvme_loop_queue_rq(s
 				blk_rq_nr_phys_segments(req),
 				iod->sg_table.sgl, NVME_INLINE_SG_CNT)) {
 			nvme_cleanup_cmd(req);
+			nvmet_req_uninit(&iod->req);
 			return BLK_STS_RESOURCE;
 		}
 


