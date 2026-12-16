Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440635;
	b=fabl6X2oj/c/b6L7RQ0KjzSuzwVFF7jVTUMbvW55o6wvekYDJ6JIJc6x5XPI9wsPr7CM
	 iVsKowfjL2zIjHY2LW8krWUdwy/dbYAvJ6PadfcKsrHsFiXyyHXQZOoGJSmtgg6IM2HAl
	 gtKHhmgsUaYHwmPzPZeJZdezTf4N4sexjm15UCRaYH4azAbKIf1u/UoaI54WviArWw3N2
	 sv2CEcqQ00UoFEFZY9ij3avgFsLaItTPuzAabaurxD986heJznRMyXB2SSssmyv+5RDPj
	 0MVRc1BsrcyamF11DUfTS5Ad443pXu8BF7BbCN8VUjSQCCUdGEZauw3ZK0zifx3q5HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440635;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vcGgZRzmYO+2BBvoW/LBNHR6KBZT3OmBQHD4ZOlgQiQ=;
	b=n7ucSZgj3VGtlqO/PvTb50hnJtJgoriIDe5T7QPOgnbr7M7yuo5KQTew3sc70spaCNny
	 0O2AO+uP3OUuUOIOltmPOrgCSx2VPXHghzlV7OM0LOIUm9Hfsy3FoVX7IdXAVpOinUcCD
	 3iIWtwtf7QWieKVdWg750Er1qe9FTRNX93GkoME6TnZsPA9aV5P5imAYjk84X/BSlZIjv
	 2zU7OjPDuZThUoE4RyxYYIyQ6LwX2cXd9l50SHUI9qRSwIG12qaP22z0aegXcm6K3JiMB
	 EPbza7dQ1YxZQiw3dojeZOjV8+mgIPwnr6P7iU9Y0nfY50CunaL4TnULlZTZxs7NObw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="l/1twTr0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82EF0606A336;
	Wed, 16 Dec 2026 17:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l/1twTr0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE4441F0156E;
	Wed, 16 Dec 2026 17:03:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440635;
	bh=vcGgZRzmYO+2BBvoW/LBNHR6KBZT3OmBQHD4ZOlgQiQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l/1twTr0piB9XAu4ycMdNtM7vNJM++RFctCAPW182VZ8NRYp0bFvjb9NZLay0YUQF
	 Q106YR4T+uYExx0gzJZaYCbBefuhsDTARpelRNuDhBYKMjFzw7pSx6LVYv0w3lcRuG
	 uulSwDbhRKlZi2IbXsvWSdPOMDCgWo5iZpxz67Fc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Li Wang <liwang@kylinos.cn>,
	German Maglione <gmaglione@redhat.com>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 137/747] virtiofs: retry request submission from the worker on -ENOMEM
Date: Wed, 16 Dec 2026 15:43:27 +0100
Message-ID: <20261216145309.363273048@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index 0e713b8897dd7..992d609c91517 100644
--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -1558,6 +1558,23 @@ static void virtio_fs_send_req(struct fuse_iqueue *fiq, struct fuse_req *req)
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



