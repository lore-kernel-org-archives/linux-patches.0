Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915815;
	b=1bE5homcaoQP/MFIywjdEcfqr1DvyGbgSMQaS2IQzQ85TBmYx7UzxY/p2CjQrj5PXbB7
	 3biYCMbQuCfDbu+q4lE4uR+Wc/SNoV58aZfosu2V+CJC8qYNke8lXGjGXOggHEa2+0vaH
	 OzjEbOGFDpNhe8UvFZNyept28gsdCzTPqzbCd5AmzIWRvfGQJqpwXNYJL9I1O6RucUV8u
	 QW2F+Z40xY2UUJ7a3hSnJuweGmTwRRHTl363YeWL7bbKoxvmxrXNh90o82IuSEQzj74Dg
	 1uAuz4TNGdPpRv0pPjnHeHVhXMIonTZJbaRmY4euEMtSkZ6s3U3DpRW0Ho0axCzJjWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915815;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A4WrWMHa3RLwkSRQ5+ixzbiq3/vdLJ8SYLh3TU3BTKs=;
	b=22wxlfJYC0zmE8syqMEz/97qLIa8v8hEcxIOK939Dsw41OVxRfPwH8j/eN2zMY0l28jd
	 /cnyisph5Az7MdtZQmW/14UwDGSxUCRRjdwYjnqSCAM6gO8hgKvw5k6tw3ZKAqL+jBInl
	 C4RBcnzeOXWNjbV8odUUenlID0NYr1eB3XqzEtbyj8TO4zq+hlmOXJKfO0+MTSJg7V9Ib
	 xmGpuNutZmP3/3Nr5ujT3+5Q2dcT2RQfzHUWduC5qu38t1DSm/WIqf7HllSrWaQYdKadw
	 +uqZsn2eNo44c69Bge+6bGB6EiqnBQNxbcwaTCad/Hc6BXVj54LyzLzf03KEtr8F0Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QHHJHRHT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C6E606A31D;
	Thu, 10 Dec 2026 15:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QHHJHRHT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7106C1F0092B;
	Thu, 10 Dec 2026 15:16:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915815;
	bh=A4WrWMHa3RLwkSRQ5+ixzbiq3/vdLJ8SYLh3TU3BTKs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QHHJHRHTrPUcfx33HPNEczpT2ml8lodq1rApsxsLdyKfpjASbIE7GUPA/RwRWt8ii
	 A5PwEwNWjLErn+AbvOwNHEEP17CE7k9jNeQJqFxbtyx22mZ6VAX8LD78LScmG6V+Xg
	 Use4ntT6H/MQWCifLCCUkuuIMoxcMf6ANYIti7SU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xie Renfeng <xierenfeng@huawei.com>,
	Hou Tao <houtao1@huawei.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 164/502] nvme-pci: handle the missed doorbell write due to passthrough req
Date: Thu, 10 Dec 2026 14:35:12 +0100
Message-ID: <20261210134027.551776030@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
index 931645a1a60ec..40701528c71a8 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -890,8 +890,12 @@ static blk_status_t nvme_queue_rq(struct blk_mq_hw_ctx *hctx,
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
 
 	ret = nvme_prep_rq(dev, req);
 	if (unlikely(ret))
-- 
2.53.0



