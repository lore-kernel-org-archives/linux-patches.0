Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437889;
	b=HvtyWW+WG+sHRlvicucGzGu876bYYu4l8yvmyv+AcRGvOKrT8zny5LoiU/7kSh+uox3C
	 EbGkkdgTXrhlEjsEI3qZc8IfqjZKqxhyZX0Z48aWVDhoX5TTbfzuFa/8PHDALcbW/Svan
	 /T/RQp/jaWceiVgca9dbgJJU4LIxb5wSaefxbmYTv8grXWoBH5DNS5RP5z4SyuxEmVZUg
	 pP43zRMzjkKKBRFmscm+LxFJMdNpITtf3pBsBSfDVuU+wx8QrfX7PWqRpCi7Tcu15yd5s
	 ORfHrQVCY/T18MCywvdiKnmcygF2a3f3g6UqquIWg8PnbG4TRo5YIWubuKSRnC1cfng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437889;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4rk0d1zy4ZjmU5nFbQ/+t6hjzfvRlRAGryhGi7248jw=;
	b=xVCsyo2xikAHFwn3CZGX0q/KQSaQS8IN50cJL7/CcONyVzQSNpAIXpp3dqFqG1vpjMlb
	 CGrgsg+09ER2hfMOJP8rqzJEfGd/vG6GbNULDHZj4LeXaAWo37PaWfGBrR+GE4rHCQpe6
	 19/DuPBOEMNiA0zIBwPsARNYQkUspCti5xBVSknxTRabQheuNk1i/dEMdrgJ4kbb7Igjx
	 hPx9SAvbuc5M94qc6COIxqnFTyH2DDw+wlKhUEPOVL7SaLt6fs+EyUhUcqCXG1QbGN6Dt
	 V9pWLNnydVEuS4y2RVFGlz0/x68g0T7NhmJDYdfhimieFsayoyyBzSCNhuoNk52ytsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tGgehcya;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AC5606A326;
	Wed, 16 Dec 2026 16:18:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tGgehcya
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B9D81F0156C;
	Wed, 16 Dec 2026 16:18:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437889;
	bh=4rk0d1zy4ZjmU5nFbQ/+t6hjzfvRlRAGryhGi7248jw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tGgehcyaJp9JaUvjofru6btGyNgMkrq95L+ww1av3HN5x0jJ2KhRbbP38+vpXn54f
	 UtTPuXrvtiuIydPkqXXq+bKlMqJhvIMN5iwWD8kRWlVE+1LcxIwcaZG9/6qB8w+q9k
	 yZbhNmC59DkoEYV72lHTsA9N8X4NGokkUsh2qIkE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Li Wang <liwang@kylinos.cn>,
	German Maglione <gmaglione@redhat.com>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 108/986] virtiofs: retry request submission from the worker on -ENOMEM
Date: Wed, 16 Dec 2026 15:39:27 +0100
Message-ID: <20261216145332.211477066@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Miklos Szeredi <mszeredi@redhat.com>

[ Upstream commit bf1dd4fbe5b9da9f339202a17bfc42eb164799a6 ]

virtio_fs_send_req() enqueues with GFP_ATOMIC, because it may be called
with fc->chan->bg_lock held.  The sg arrays and, via
copy_args_to_argbuf(), the bounce buffer are allocated with those flags,
so under memory pressure a request can be failed with -ENOMEM even
though nothing is wrong with it.  The buffer is as large as the request
arguments, so this is not limited to tiny allocations:
FUSE_REMOVEMAPPING, for example, can ask for just over 4 KiB, an order-1
allocation out of the atomic reserves with no reclaim.

A virtqueue that is merely full is already handled gracefully: -ENOSPC
puts the request on fsvq->queued_reqs and virtio_fs_request_dispatch_work()
retries it with GFP_KERNEL under memalloc_nofs_save().  A failed atomic
allocation is just as transient, so treat it the same way instead of
ending the request.  Unlike -ENOSPC there is no completion to kick the
worker afterwards, so schedule it here.

virtqueue_add_sgs() can also report -ENOMEM, but only for a DMA mapping
failure, which the retry will not fix (failure to allocate the indirect
descriptor table falls back to direct descriptors and does not return
-ENOMEM).  Such a request is retried once and then ended with -ENOMEM by
the worker, so the two cases are not worth telling apart.

virtio_fs_enqueue_req() queues on -ENOSPC only after checking
fsvq->connected under fsvq->lock; do the same here and fail the request
with -ENOTCONN if the queue is gone.  req->argbuf has already been freed
and cleared on the error path, so the retry reallocates it.

Fixes: 2106e1f444d9 ("virtio-fs: let -ENOMEM bubble up or burst gently")
Reviewed-by: Li Wang <liwang@kylinos.cn>
Reviewed-by: German Maglione <gmaglione@redhat.com>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/virtio_fs.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
index a575a70e22df9..c2c8a902a0309 100644
--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -1561,6 +1561,23 @@ static void virtio_fs_send_req(struct fuse_iqueue *fiq, struct fuse_req *req)
 			spin_unlock(&fsvq->lock);
 			return;
 		}
+		if (ret == -ENOMEM) {
+			/*
+			 * Only the GFP_ATOMIC allocation failed.  Hand the
+			 * request to the dispatch worker, which retries with
+			 * GFP_KERNEL, rather than failing it outright.
+			 */
+			spin_lock(&fsvq->lock);
+			if (fsvq->connected) {
+				list_add_tail(&req->list, &fsvq->queued_reqs);
+				inc_in_flight_req(fsvq);
+				schedule_work(&fsvq->dispatch_work);
+				spin_unlock(&fsvq->lock);
+				return;
+			}
+			spin_unlock(&fsvq->lock);
+			ret = -ENOTCONN;
+		}
 		req->out.h.error = ret;
 		pr_err("virtio-fs: virtio_fs_enqueue_req() failed %d\n", ret);
 
-- 
2.53.0



