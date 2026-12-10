Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911975;
	b=kR5iB29P1lmdkW3FfELkbrXVagY34ZlN5KEaCWPqx/WNCrKlZPkIwuATnxqq5lJYJg53
	 ZekIpuowSFpH2RDeubOo/CbOAruyR33KuAsOQKRNBWM2G8lOyJvzzjun/x3uiMVlk1k6N
	 Zwx6A+cCNzdrgMVJZ1xc0PrxLcLGXbHprXc/y8c8nE66B9SouUnmlAICVZOwwNXK6HNzC
	 s32R+Nt0Vnuw9+zosLGtnwDr8vfdb8uLr0SCvQdPovIg3EYxk1RAuR70Hotipads60SUX
	 t5ckIho1HXb1AOun989h6GsSHtcpGzazEgfYbYHvaibo9b+c+68kLD6VuO1Ut+tJu8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911975;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bBXW2K9uqHf7ePiWN8gCOt4aD5b4bsJA15ry2215wyA=;
	b=5CCTCubMZ294RFA5fdQbY+LIbgTO9a2iwfxspwL1rlGNHT9mRvfHJg0OfNIHyqnvbeWX
	 eH16nTP89QjNoOmpZIc3xk6eJwTktjKeq+YIbkGmNxrLEWcqLZzaX1kyUawiTf8eY9Ms0
	 2A9cRwlH61i0BcbV55i7tiQSQMqDUu9GrChWRSS/9LvVhC08gdunNvARdwBPBOKxreUTH
	 chYEEXCCDNTo3AzkXkKuouGVbctBPStHbBV1wYeQQuZQEfdqjZd0depM77M9Q3fn4aLo1
	 mvjfX/6K53pZ+iOEKmZ1s40UD6dHlrh0IeEZuPqXJcu8NYCPaI4Y3+dIx/W/wjqgOlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eoqVKBah;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FC8606A688;
	Thu, 10 Dec 2026 14:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eoqVKBah
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D02BF1F0092B;
	Thu, 10 Dec 2026 14:12:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911975;
	bh=bBXW2K9uqHf7ePiWN8gCOt4aD5b4bsJA15ry2215wyA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eoqVKBahkIKVJzN6pLkCnvUmn2uz4ulYHItmP8BapqK1sgAwTNSEUBTWov/0HiCi9
	 m0hVxWwKOCAjmWxbM2OgEQu320nZZkIEKF+t4EWvRYZlcWiWb0XE5/bCB/Xvrhq3y7
	 +kGS2wpjs+UZYghl+Z4Jzr6gIoOUgHEUEf1bdvkg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xie Renfeng <xierenfeng@huawei.com>,
	Hou Tao <houtao1@huawei.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 151/588] nvme-pci: handle the missed doorbell write due to passthrough req
Date: Thu, 10 Dec 2026 14:33:43 +0100
Message-ID: <20261210134035.982342386@linuxfoundation.org>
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
index 9245fae713210..94055957f0de9 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -1244,8 +1244,12 @@ static blk_status_t nvme_queue_rq(struct blk_mq_hw_ctx *hctx,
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



