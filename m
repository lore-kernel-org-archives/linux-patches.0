Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910594;
	b=LjycS3+h+xECSAfq2/asyvqH1kNqw3CoSVopxazI8eaKpibJP56fJFQE1RGwqkMEOi2C
	 Z890+rJNKp4mKaFGEaPZVGVgWppeCkKgYRsr5FEdGCMwZJPS8aEdwNnOjtfF29ULvdTSa
	 snVjE/wK+6znoTtcvCvjgivWtMUnA/UTb8sOD7o2FoG03xcoDlYKAgv7nSdElCCDxEHoj
	 QHmgYePg09lcQQqodV597M/d4amuR0KTaJ9zUMsGJdnnE/kv1q0eKQZiXMxJzaBOkTeOA
	 omIhCcwgXY8uR8H4cZK3pysdLPeS0iCkQpvccZPc9TVO8Fa/qbyDIMvVTj5EPTovb4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910594;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mZoO/8HsdbsxUH/7+ZcluMGEg1y8x4EO6zjqhdRwhWI=;
	b=GUy/YYY1Jut+pxy4YE8MIrYE/vViiaKjyfWJ87lbucm0icX4kDzSRv6jdeeDb6aEVZiC
	 Cvuuf390dDePlZx+aJQ2zsNaykuD7kD+RNA5/r8COFrk2HRHKtaU6BZIMdGwQi/WvPYZV
	 ema8XX4FNFDjwbQ9ks6pi/PWyxX1UhQq6A+d/ybEnbYrL1Y45eZPGmrl58gguK3Is9SPf
	 btiI0T+1OdynxnQQgFWWr6cSKTKRRKY+mf3AoHYWBbmi23h3p4yCgxSp0J9glWL6IfB/E
	 I5z0RRsgBPg0eUyBGKdJvw39zGmmzKWkDIMhk6Q5AAeNZS6B5DdfY32s9p2BjqG0+BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EXRjQaTo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5603606A325;
	Thu, 10 Dec 2026 13:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EXRjQaTo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 109BB1F0092B;
	Thu, 10 Dec 2026 13:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910594;
	bh=mZoO/8HsdbsxUH/7+ZcluMGEg1y8x4EO6zjqhdRwhWI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EXRjQaToViPTxXDjZBj4lcnixZMq9OHTXPyZ91Aebf6INjIOKIx8/gn6seE5r8nE/
	 +25Lm/YjDT81M6+UH6lqJ+RGLMTws8k16LZCgvvzw+iXWmbf24/Q0BoO5hnSf8qmZx
	 zYfQWAI8FWoRgSmmYvGF1gEK2RCuiqMw1NzgVK8M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xie Renfeng <xierenfeng@huawei.com>,
	Hou Tao <houtao1@huawei.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 169/509] nvme-pci: handle the missed doorbell write due to passthrough req
Date: Thu, 10 Dec 2026 14:35:16 +0100
Message-ID: <20261210134027.841748096@linuxfoundation.org>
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

From: Hou Tao <houtao1@huawei.com>

[ Upstream commit 4af3ea9d8049d883a912a5fab5eeb483982ad9a9 ]

Commit 1cc4cdae2a3b ("nvme-pci: fix missed admin queue sq doorbell
write") lets blk-mq invoke ->commit_rqs when nvme_queue_rq returns
failure or there are still pending requests in the dispatch list.
However, it doesn't handle the case when only passthrough reqs are
queued after the req initiated from nvme_init_ctrl_finish().
nvme_queue_rq() will return BLK_STS_OK for these passthrough reqs due to
REQ_FAILFAST_DRIVER flag, and the controller reset will fail.

Fix it by invoking nvme_commit_rqs when nvme_queue_rq() returns
BLK_STS_OK and bd->last is true.

Fixes: 1cc4cdae2a3b ("nvme-pci: fix missed admin queue sq doorbell write")
Reported-by: Xie Renfeng <xierenfeng@huawei.com>
Signed-off-by: Hou Tao <houtao1@huawei.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/pci.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index eb74bd8838f2a..b7f73d011faac 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -1455,8 +1455,12 @@ static blk_status_t nvme_queue_rq(struct blk_mq_hw_ctx *hctx,
 	if (unlikely(!test_bit(NVMEQ_ENABLED, &nvmeq->flags)))
 		return BLK_STS_IOERR;
 
-	if (unlikely(!nvme_check_ready(&dev->ctrl, req, true)))
-		return nvme_fail_nonready_command(&dev->ctrl, req);
+	if (unlikely(!nvme_check_ready(&dev->ctrl, req, true))) {
+		ret = nvme_fail_nonready_command(&dev->ctrl, req);
+		if (ret == BLK_STS_OK && bd->last)
+			nvme_commit_rqs(hctx);
+		return ret;
+	}
 
 	ret = nvme_prep_rq(req);
 	if (unlikely(ret))
-- 
2.53.0



