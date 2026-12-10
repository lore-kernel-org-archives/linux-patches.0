Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917153;
	b=temMoEJid/dXoOBhUFAYga3sC8DplZN81II8CRVG7FO7rIASIiB25VLkdp3CgbVXJAN0
	 TWCRZOl/6E/u3rl6lyhkkRsgGE1k/VNQUe7Z+LsNQQ+MOAVCTXxGMX7EwcTUD9HxnVHi1
	 hWmlSmu56LHyIKIPbMn0U4zIsmm9gImnfQJvADp7/QXKn/crXQlyjLdQ51J+3XtfDMqKQ
	 jfziAf3NwxWYM3p7IZTv1Z9N5sLxOQlZEJzIuWRYyqBjRGT5Q0J6stNG40odjCKsAjsqO
	 sWMkI7zPX/kD5tANjRC46HKG4DnCFK4ZqON/RULBE8tGRuUAnXmh0fs2Hw74vDOtgUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917153;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vEPJZIa7MlhIeCdO9g60ExU8uMbyyJd02wNatxEs4kA=;
	b=GqlggwZV4iMQ60flg7uDRBLPL7bGUa2o6/l12kjK/hLQPj8DVHqXsfyEcZRA4g45jZqe
	 KWHQGxd7lRQtzQK/fb13iaUoiyxKAHJT6uu4jATvxG8LNFzQm5a+8P7QvbM45P+GgZQqb
	 BeRfo6OUnRFkRz4KIGTuFIB4vby8Crt6OQNJ1vwSqYA9S3wunovlOjFP4wtjWUNoWDc9w
	 yIdkOhLEv/zEDDVbONo7RYLP9oKmoBbCbn+OZd7gFr986BMbWLkBF0vzKQxflPGVM+leR
	 2UutBQ1Um0MVuoF/7EqmECIWeAadP9PwQynD88PXrTXzAOJrz11kgR7V0YbngBxXw0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XIWHeRBn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D172B606A6BD;
	Thu, 10 Dec 2026 15:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XIWHeRBn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 274B01F00A1E;
	Thu, 10 Dec 2026 15:39:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917153;
	bh=vEPJZIa7MlhIeCdO9g60ExU8uMbyyJd02wNatxEs4kA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XIWHeRBnCIkQvqSkrNnxLvm6iOHChto6o7peOqg1SDmyZ9OfOQOuvZiWyIfxeo0e+
	 aeJNXtUt7YO9MEFoVRdNEXVxz9sgnVj7TjaTZhVebGz3QqgBnvR4PQO1yDGkA/Rmac
	 3e3cubsSGRCGo9/8ZIp6++VfIa8VRsyhlCagt09s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xie Renfeng <xierenfeng@huawei.com>,
	Hou Tao <houtao1@huawei.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 129/443] nvme-pci: handle the missed doorbell write due to passthrough req
Date: Thu, 10 Dec 2026 14:35:32 +0100
Message-ID: <20261210134023.468280070@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
index 37d00f577f7f4..88339211c0798 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -937,8 +937,12 @@ static blk_status_t nvme_queue_rq(struct blk_mq_hw_ctx *hctx,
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



