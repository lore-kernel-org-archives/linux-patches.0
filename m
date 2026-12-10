Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914224;
	b=V3GXY+GbSkJJ/65krkUHAW4Pg5uR/vvEkMbnsFZntyoAfYbompPz02DYuBq3SJeVrRGZ
	 +Iex8fhdNlFlAXcyhgLCphWihaBMGaPtAr9POQSS1o1+P8KFc+EfTf4NPnBdagEHrzGzu
	 n2hPes2NE0XK59G7ILTe+aBr54xhNWYl7Qx9N1G5DuicqKxC472Im/kJheCW9BOuKARXu
	 XFbWfMylYwcu0UB+6omGj1eA/G9LHq03OpjJ5Burs23Yt80RbWP1GvRJvD32FQWYgTCrx
	 wnJM5c5qbHT6/q9Ml13bi8Xz3fjl1KwEcPsU4rCxlicvifUZ3ATz3Kiz2PbBWMs8HJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914224;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=igckIvXvQaSsn9VcZgq+yJeGjvdYcP8Pbp8j7LvYmrw=;
	b=R6EYH/l/QvY0RcmgapRv/Sb4BdiRKPpCrjMl760NCnsqDKcuE42xwaNgePLQFw21Y9Ge
	 c4Vy3G561zicNUeSUMrcP4j18F08BfQ+yGqrdcp3Y5mwKYO9pbxIJxsDC8yeNJRm9UzLu
	 TeaFo0aRCSpI3E+s/969+MO8c9THXiLjhBYUhBZXWbBinwJvBPlT0SOP6G0jYSNi01UDf
	 kmpl7scLjt6cDI/aljVTZSCX527dn1dKRMtHIm63WrGVB2ZQJff/owUgoWis6mgW7EwFy
	 16axA5le2YTckDwtpN7dG5Qff8OwYtoWU8++mVgc+XsEByp/fzD8bvv2y/LvDN2vW8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="e9/g3W78";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28495606A31A;
	Thu, 10 Dec 2026 14:50:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e9/g3W78
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 415A61F00936;
	Thu, 10 Dec 2026 14:50:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914223;
	bh=igckIvXvQaSsn9VcZgq+yJeGjvdYcP8Pbp8j7LvYmrw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e9/g3W78efJKsNH2ZFbk/QZmVnaE+kJUFxhkt8PYlf+y+iD+9JQ0TiD5Z65xD2Tz8
	 Ik5RVwpsAIl6LqC9fpd7yOkBJtG8r1ir46fuikRGNJd1GnVavRiYz/i9nR/sJkGcqB
	 fohIBRtAEdKE7/8NkCFPuSmNq05c8ecICJjFsw6o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xie Renfeng <xierenfeng@huawei.com>,
	Hou Tao <houtao1@huawei.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 192/592] nvme-pci: handle the missed doorbell write due to passthrough req
Date: Thu, 10 Dec 2026 14:34:23 +0100
Message-ID: <20261210134037.378727936@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 8cc6023e478e6..5184c9fe5150c 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -972,8 +972,12 @@ static blk_status_t nvme_queue_rq(struct blk_mq_hw_ctx *hctx,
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



