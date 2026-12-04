Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389619;
	b=xb0pKObSOU0lupubGlnCEjdL9yJoFkdj/ODmYRyc5sJKcjdyMfXgG+EDucxEBuFKcnon
	 JDFjlfzqV+N8FnNo6Kr7q7nf+VWLUjqe1LDEuLAkNMiDzsinCQA6enLGIbyy+W1a6T+lA
	 M+EhLBtX1sxbj95Ux1JHvGiIyAUsO3QpeKb/qgDM1n+6UiK5UuHqw1F/YC3z6+2VzDUvc
	 9keFpgx7Bw67JfuTfbqwCDKYw5yv/i2v6kL/YXs9k+F/xyDA3zWMaWuwf9yBsexA4ux/O
	 r+A8WbE8tXyyEDo0YMHvyk6uE1yqP+/rBvjAOeFMuk6MipvIGjJN1CKFUtbNPTpoXYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389619;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wAgU3N+JjfX62nV+JCwJ0DUKFs7InfP0aSsXRVUjngI=;
	b=PWwKe57KumJ0AX/48CHmKLoOOBTOjTEVmDSfuSSjdCLPHwXm6E1Z2b+DthczCV7478fl
	 MzQXq0KFOz9sPUoP2XMlyeYbiPez0afyGAT6cZpo5li9l7U/4KrxhH/slMTyTWFmsCD5n
	 n2bb975MGwO0H1AKxeFGyau9D1i1i/h1z6hDb0u0FdzejYs8E94Bj5OfM/QHcXZ768cXj
	 KP8fSVyb5eysfA2h7tDHosyEvns9qQT58EezXIhWjGjrbRHPXvvH5+4tYnHa7LjnwVptr
	 VGMJUpe7ra1Wdk69PScdOFnTbhMRu43BiOgP+pwCGiTWTXGL/tZbizhLyhVzZgjdvaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XL4wwWWu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0181C606A32C;
	Fri,  4 Dec 2026 13:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XL4wwWWu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E856B1F000C2;
	Fri,  4 Dec 2026 13:06:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389618;
	bh=wAgU3N+JjfX62nV+JCwJ0DUKFs7InfP0aSsXRVUjngI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XL4wwWWuG4GnbHxTJ/OuAnFIruMe14dPmF3zYtUa956Lq8KyRd6BNFioOCp/NPVCG
	 ERG/HvgL5xX52knhDbG11vAUtsY3qCZPoo53Co7QQUzAxSKv4f5lCp9BvtofntLi/q
	 br1TSoLthf0Vz5o4oF5r4yCRjHPtRlEqhPpeeQ5I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hannes Reinecke <hare@kernel.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Christoph Hellwig <hch@lst.de>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 1022/1059] nvme-tcp: sanitize request list handling
Date: Fri,  4 Dec 2026 19:09:13 +0900
Message-ID: <20261204100710.445328629@linuxfoundation.org>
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

From: Hannes Reinecke <hare@kernel.org>

commit 0bf04c874fcb1ae46a863034296e4b33d8fbd66c upstream.

Validate the request in nvme_tcp_handle_r2t() to ensure it's not part of
any list, otherwise a malicious R2T PDU might inject a loop in request
list processing.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
Signed-off-by: Christoph Hellwig <hch@lst.de>
[ adapted to 6.1.y: async queue_request() has a third argument ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/tcp.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 35ff25745d818..20b9e8935417b 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -386,7 +386,8 @@ nvme_tcp_fetch_request(struct nvme_tcp_queue *queue)
 			return NULL;
 	}
 
-	list_del(&req->entry);
+	list_del_init(&req->entry);
+	init_llist_node(&req->lentry);
 	return req;
 }
 
@@ -494,6 +495,8 @@ static int nvme_tcp_init_request(struct blk_mq_tag_set *set,
 	req->queue = queue;
 	nvme_req(rq)->ctrl = &ctrl->ctrl;
 	nvme_req(rq)->cmd = &pdu->cmd;
+	init_llist_node(&req->lentry);
+	INIT_LIST_HEAD(&req->entry);
 
 	return 0;
 }
@@ -740,6 +743,14 @@ static int nvme_tcp_handle_r2t(struct nvme_tcp_queue *queue,
 		return -EPROTO;
 	}
 
+	if (llist_on_list(&req->lentry) ||
+	    !list_empty(&req->entry)) {
+		dev_err(queue->ctrl->ctrl.device,
+			"req %d unexpected r2t while processing request\n",
+			rq->tag);
+		return -EPROTO;
+	}
+
 	req->pdu_len = 0;
 	req->h2cdata_left = r2t_length;
 	req->h2cdata_offset = r2t_offset;
@@ -2376,6 +2387,8 @@ static void nvme_tcp_submit_async_event(struct nvme_ctrl *arg)
 	ctrl->async_req.offset = 0;
 	ctrl->async_req.curr_bio = NULL;
 	ctrl->async_req.data_len = 0;
+	init_llist_node(&ctrl->async_req.lentry);
+	INIT_LIST_HEAD(&ctrl->async_req.entry);
 
 	nvme_tcp_queue_request(&ctrl->async_req, true, true);
 }
-- 
2.53.0



