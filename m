Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439384;
	b=glMSzS1HwFCiry7ngQN10uKS4eDPIuWdP4BXfZwJhFq94H1SE1mP/BHU9kNUcKAfZtoY
	 U4uqQyrWCDOYdyuEtE8TxnhtEOHiffD+Xc//IxdeJepE+9Ck8GxMd5Fiv6DSuCdDSO0p6
	 d8IJ5K3vUO5rXkUEOs9h5Nvhvz8r8VFnTPGwWelhd3ieIbgeZ/S3sISiSAnVqFmcJ15yA
	 FUWWLGi8xzGX5c9FtNpFYZ8jUsvJQHWeMf01jhnxuY09WiF125otK2aXW8SlqJ0i9kNrQ
	 Mb/Zl+XygB6kqMXPfzs8b0sOjHwjktTJlfgli3HKgMVNTzS1nNEgNowJGf5HtJAD7GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439384;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jXkWB/VCwEDqeF6U/rDyGCiqpK0IoYEthRSH0wpJwEA=;
	b=iSMHqBjCkyMoCT0avk/nvVJSBe+2hC9I4KRdCsKq2w81obCIga9p7tbcC4DCUg5DbQhP
	 ZC+p2OwKk23eEX/hx9HIGlztY3YpHGz0WNc5KlxLSuCt0FdMmFbD8du8A9OAOFx8CYcJB
	 DAxWD3iqjmfEnTuvT9QLLZIMlrqnPnkIaNwQxJPZRTI9zW3Bo06qF7q+qYsdCTXmJ4CKY
	 aH/9JGJYIb5vbjlM2x85+jnNgOue3x5QEMkhaeyTvWTLhSsz2ciGAXsQKGQ0cH04irXKt
	 X7yH45tkCKnUP2iEB0i76uV4QqunCQ5sbOEyyJEF1Xx1dULzY/cYyYoSXr9klg/aHTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c8Nk35u6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67747606A320;
	Wed, 16 Dec 2026 16:43:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c8Nk35u6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA9591F01565;
	Wed, 16 Dec 2026 16:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439384;
	bh=jXkWB/VCwEDqeF6U/rDyGCiqpK0IoYEthRSH0wpJwEA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c8Nk35u6PyubRfhK4F8Ok/H8DiG7D4fq8NjRgogibjxdcJqWZi79iFV20m3AE19Bx
	 +aCGFHlzmUoNTjHUp9z35rXS32O+v0qnzzPelu4Jpe7/K1JxWoK+Ku5i25grYKCPaJ
	 TMZBNGonhyqlrc8ZkL+v3v5EWRMjpvzsjPbY0P6Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ingo Rohloff <ingo.rohloff@lauterbach.com>
Subject: [PATCH 6.18 640/986] usb: gadget: f_fs: register cancellation handler only after request queueing
Date: Wed, 16 Dec 2026 15:48:19 +0100
Message-ID: <20261216145344.237115558@linuxfoundation.org>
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
@@ -244,6 +244,7 @@ struct ffs_buffer {
 struct ffs_io_data {
 	bool aio;
 	bool read;
+	bool aio_active;
 
 	struct kiocb *kiocb;
 	struct iov_iter data;
@@ -874,6 +875,8 @@ static void ffs_user_copy_worker(struct
 	}
 	mmdrop(io_data->mm);
 
+	/* Make sure kiocb_set_cancel_fn() was already called. */
+	smp_cond_load_acquire(&io_data->aio_active, VAL == true);
 	io_data->kiocb->ki_complete(io_data->kiocb, ret);
 
 	if (io_data->ffs->ffs_eventfd && !kiocb_has_eventfd)
@@ -1002,8 +1005,11 @@ static struct ffs_ep *ffs_epfile_wait_ep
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
@@ -1184,6 +1190,14 @@ static ssize_t ffs_epfile_io(struct file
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
@@ -1250,21 +1264,15 @@ static ssize_t ffs_epfile_write_iter(str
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
@@ -1300,23 +1308,17 @@ static ssize_t ffs_epfile_read_iter(stru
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


