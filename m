Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384434;
	b=SiyumX9jO7J5xfSgYy8Sydr4r1zDgd39yyhN+fg90D/pg2jpPFkM4erLDQYJtDm+MPrm
	 ZYH7E6uQgS/TIpNK0RwuIyXZkyYaFmz6d7V//EgSaFda33ZWbT3ncrJTij1pXrRvsUKnX
	 rKSuROmxtnDc1Cy89XcjGJproXBy2OdNKQCMwFwvxci3B5M/1S/wkKBuRMljUZikkBG2M
	 YV2QgfmLQ0IOHwwm3Cfy65tCY2rQx7P69NLOiG18pe1VOsyd4VlOUprvEBiQKrqy9OD4W
	 nzqlNA6rbrlvQ9nC9Rm8M3KR5Ksxx75NShH84tgWzruHf7hh932TzGg1u1q3D1OMm7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384434;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i+zSY+Ww2jMvQFLLXrbyYK6qdGpGpYLk+v8KReJb4YE=;
	b=K/cm7hKPgxEW2ZOU0mzILoZn0gOfx8vo2X9zEYyC8b+2I7EDYO1dTIn/SFRzh6umxgsA
	 CnZw7M+ZCxYQTawgfdcwskCIkmKFOcrgpjdtH2H9OAyHmiMEN7O1Nqs+mWxU3qb+v7ffC
	 ZkRBbdgkaG2YV6D9/n4fekBD7rCSdsZeBv5AdlcB6q/zrzV1n4qIp9ujAv+7usyGrawZN
	 714E+CQZg5uX3Iz6cq8ARfWElA6LJTqkDvqGQsI6l3ITREeoMkESokpUlqDBIDHvUtopc
	 rmcfBavW5qbufhHqak+Kmoe9vJ4gQzppNVtvnIuIHZm7L588IqajtKV1SHviqNzORqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RgbFmnel;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7810606A322;
	Fri,  4 Dec 2026 11:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RgbFmnel
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63ABA1F000C2;
	Fri,  4 Dec 2026 11:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384433;
	bh=i+zSY+Ww2jMvQFLLXrbyYK6qdGpGpYLk+v8KReJb4YE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RgbFmnelxxZb/qNuZTjckhjLkJG8WXqcuivOXESBBItvCdL2PZ7yIg30+QSgr+Wja
	 1R4/aAw49anyPo1kqCezGebOqS8POX6IraVj8pzDDdH6o/ZHXL48VytUy3MonY5gKt
	 dUWj5n9d/RCZHuIsNdG5tWmDlC/bZ5faC6qoaAfQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0146/1167] nvmet-rdma: take a device off the list last
Date: Fri,  4 Dec 2026 18:52:53 +0900
Message-ID: <20261204100705.891631766@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 86ae3841aea4e29d7ac08d5614ca3823dc8dfbc9 ]

nvmet_rdma_remove_one() disconnects the queues of a device and flushes
nvmet-wq, but since commit a3dd7d0022c3 it returns right away if the
device isn't on device_list. nvmet_rdma_free_dev(), run by the release
work of the last queue, takes the device off that list first and frees
the SRQs and the PD afterwards. A device removal in between finds
nothing on the list, returns, and the RDMA core frees the device under
ib_dealloc_pd().

Free the SRQs and the PD first and unlist the device last, so the
remove callback finds it and its flush waits for the release work.

Fixes: a3dd7d0022c3 ("nvmet-rdma: Don't flush system_wq by default during remove_one")
Cc: Christoph Hellwig <hch@lst.de>
Cc: Sagi Grimberg <sagi@grimberg.me>
Cc: Chaitanya Kulkarni <kch@nvidia.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/rdma.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
index 7e595b8dcdc75..53214a092c62f 100644
--- a/drivers/nvme/target/rdma.c
+++ b/drivers/nvme/target/rdma.c
@@ -1200,13 +1200,18 @@ static void nvmet_rdma_free_dev(struct kref *ref)
 	struct nvmet_rdma_device *ndev =
 		container_of(ref, struct nvmet_rdma_device, ref);
 
+	nvmet_rdma_destroy_srqs(ndev);
+	ib_dealloc_pd(ndev->pd);
+
+	/*
+	 * Only delete from the device list once all RDMA resources are torn
+	 * down because nvmet_rdma_remove_one waits for the release work only
+	 * if the device still is on the list.
+	 */
 	mutex_lock(&device_list_mutex);
 	list_del(&ndev->entry);
 	mutex_unlock(&device_list_mutex);
 
-	nvmet_rdma_destroy_srqs(ndev);
-	ib_dealloc_pd(ndev->pd);
-
 	kfree(ndev);
 }
 
-- 
2.53.0



