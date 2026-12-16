Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443848;
	b=nIZkBl7HbURwUQb9EVFkaEjTNRKSlAJXGUYr6g/FhmoKOxyBFhRg5aJVN71uFmcr+QtC
	 ZdDY/wil3Ov8KHmyf4YT2JUn5oaqXCr/0YVZgMKhwro0EYhcIVzj65nc0JT0jbrA4M8zi
	 kwRCVQwj9jyR12yF8U8DieqyekFPT0e3rl0RDFSLj1b+MN2Xldw7ajw0knrzvPfWnYIcd
	 kuMksKy63aG07R5cMG3CrJJHamd7xOnoZco4YN5HmQqv0nNLTorZcR9GkIjIrBcFOpgnn
	 giuNFYlbk/65qJrKie3W4/eLu6ZyGYU2uYnJK0JhSmke2w3X9lG2titkxzHYTzMwEKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443848;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w5AYGXHptYw3OqtJwyNMs/WDts5ix2GwUwRo82kqGZ8=;
	b=d+0kg7x/tSmNhKdV6jaRDr1DHVFwBVJPpJX0rV+DA3pBvrenwYnaVlxuvdlbdpSgVAkc
	 AozLhBxR9aOZpUR90enBzSViMekugiOWBzfV5dIV1mheXiSvDD47Kx2pr0+pCifJPxvDx
	 2sg3nYHIF1Aowg903XrIJ+GXW+RZXR3jIB/qkr00qv3k1nG3Si+fXIUR2nLqsd/l0FKLt
	 210/XlgqAWul8SF7O1NbbqiWujQ0hBOzUeu38ETTGxsnBWKNvzh6qFpR8pkWhrAwUCFDp
	 DX/wq2ugzYgUllBrKS5zacawqKm6h2PgilblZfAxEMXltPSFYtr3bfCwjBfxB0uD8KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ARPopxkR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6301E606A31D;
	Wed, 16 Dec 2026 17:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ARPopxkR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E22D11F01562;
	Wed, 16 Dec 2026 17:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443848;
	bh=w5AYGXHptYw3OqtJwyNMs/WDts5ix2GwUwRo82kqGZ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ARPopxkR2VaqxdGXhvPJCxVuaXRcvXBhMXJjuMaxeUDumMZwgCUc4sKZZeyuc5AiG
	 anMTw9rkB55dIP28mNQjI01BxUZkupyQTsD/QMdgVHpeAln5szUiR0jW2VLTN5RBuF
	 Dn8hY2T7bvDwzX/RibKP72cj/cEUAGe+sjQkaH9w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ingo Rohloff <ingo.rohloff@lauterbach.com>
Subject: [PATCH 6.6 484/631] usb: gadget: f_fs: register cancellation handler only after request queueing
Date: Wed, 16 Dec 2026 15:51:00 +0100
Message-ID: <20261216145306.949005688@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Ingo Rohloff <ingo.rohloff@lauterbach.com>

commit 7d242cc34b6f96e5f726754d746721ffc40318bb upstream.

Call kiocb_set_cancel_fn() only after usb_ep_queue() completes
successfully.

This also undoes commit e78dcb1f7ec2 ("usb: gadget: f_fs: Fix
Use-After-Free in AIO error path"): The described error is avoided by
making sure the cancellation handler is only registered, if there is
something to cancel.

Registering the cancellation handler adds the kiocb to the context's
active request list (active_reqs in aio.c).  If usb_ep_queue() fails, the
request was never actually submitted to the hardware, which means the
request is not active.  The aio framework already deals with calling the
completion function ki_complete() automatically if you do not return
-EIOCBQUEUED.

Fixes: e78dcb1f7ec2 ("usb: gadget: f_fs: Fix Use-After-Free in AIO error path")
Link: https://lore.kernel.org/linux-usb/20261110171222.22633-3-ingo.rohloff@lauterbach.com/
Cc: stable@vger.kernel.org
Signed-off-by: Ingo Rohloff <ingo.rohloff@lauterbach.com>
Link: https://patch.msgid.link/20261119151942.44304-2-ingo.rohloff@lauterbach.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_fs.c |   30 ++++++++++++++++--------------
 1 file changed, 16 insertions(+), 14 deletions(-)

--- a/drivers/usb/gadget/function/f_fs.c
+++ b/drivers/usb/gadget/function/f_fs.c
@@ -210,6 +210,7 @@ struct ffs_buffer {
 struct ffs_io_data {
 	bool aio;
 	bool read;
+	bool aio_active;
 
 	struct kiocb *kiocb;
 	struct iov_iter data;
@@ -864,6 +865,8 @@ static void ffs_user_copy_worker(struct
 	}
 	mmdrop(io_data->mm);
 
+	/* Make sure kiocb_set_cancel_fn() was already called. */
+	smp_cond_load_acquire(&io_data->aio_active, VAL == true);
 	io_data->kiocb->ki_complete(io_data->kiocb, ret);
 
 	if (io_data->ffs->ffs_eventfd && !kiocb_has_eventfd)
@@ -995,8 +998,11 @@ static struct ffs_ep *ffs_epfile_wait_ep
 	return ep;
 }
 
+static int ffs_aio_cancel(struct kiocb *kiocb);
+
 static ssize_t ffs_epfile_io(struct file *file, struct ffs_io_data *io_data)
 {
+	struct kiocb *kiocb = io_data->kiocb;
 	struct ffs_epfile *epfile = file->private_data;
 	struct usb_request *req;
 	struct ffs_ep *ep;
@@ -1177,6 +1183,14 @@ static ssize_t ffs_epfile_io(struct file
 			usb_ep_free_request(ep->ep, req);
 			goto error_lock;
 		}
+		kiocb->private = io_data;
+		kiocb_set_cancel_fn(kiocb, ffs_aio_cancel);
+		/*
+		 * prevent ffs_user_copy_worker() from calling
+		 *    io_data->kiocb->ki_complete()
+		 * before kiocb_set_cancel_fn() was called.
+		 */
+		smp_store_release(&io_data->aio_active, true);
 
 		ret = -EIOCBQUEUED;
 		/*
@@ -1269,21 +1283,15 @@ static ssize_t ffs_epfile_write_iter(str
 	p->data = *from;
 	p->mm = current->mm;
 
-	kiocb->private = p;
-
-	if (p->aio) {
+	if (p->aio)
 		mmgrab(p->mm);
-		kiocb_set_cancel_fn(kiocb, ffs_aio_cancel);
-	}
 
 	res = ffs_epfile_io(kiocb->ki_filp, p);
 	if (res == -EIOCBQUEUED)
 		return res;
 	if (p->aio) {
-		kiocb->ki_complete(kiocb, res);
 		mmdrop(p->mm);
 		kfree(p);
-		return -EIOCBQUEUED;
 	} else {
 		*from = p->data;
 	}
@@ -1319,23 +1327,17 @@ static ssize_t ffs_epfile_read_iter(stru
 	}
 	p->mm = current->mm;
 
-	kiocb->private = p;
-
-	if (p->aio) {
+	if (p->aio)
 		mmgrab(p->mm);
-		kiocb_set_cancel_fn(kiocb, ffs_aio_cancel);
-	}
 
 	res = ffs_epfile_io(kiocb->ki_filp, p);
 	if (res == -EIOCBQUEUED)
 		return res;
 
 	if (p->aio) {
-		kiocb->ki_complete(kiocb, res);
 		mmdrop(p->mm);
 		kfree(p->to_free);
 		kfree(p);
-		return -EIOCBQUEUED;
 	} else {
 		*to = p->data;
 	}


