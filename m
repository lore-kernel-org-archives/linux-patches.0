Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445347;
	b=TRRRIX2J2wovti+n5l6obVeGhG0z56pzEa1bSkVZ5D2SrROp7JvQB2NC7tY0t1bvsmH1
	 m3935q4eRbFLd7XZTrwD6EXx5ZF1qhbgEiQSegW/3lEaBi8N94K44b7mtxNxWpSOqTts0
	 1ydUdPWzDfJOUGOgqSwB8GLQRljJFbUaB2lZyYifC0C20juNviZix8BiKmWO032afYOM3
	 Gif13JcshpsvtCZZ5jFZWqgc/i2Nwjy4JS5qGAaTRyXDWMN/ZCLOl9+iTpRuXcxnwcYq7
	 EN9TknGLc+3PDecm0sUQWojjNHiN8d0U5tbQN9S5ItH4B0LcmfdW45tV/fMDciSaqfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445347;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iNdxR5LVaHBPF5yr72aidpn/D0U3XC4DJPV/Pw6hbWw=;
	b=TPQ1lDKhCvsD1lKVscc7J6wswPwHfWSdJvI1rJLVLKf6SA5FaLYzouyRRhUCYXm4GAgw
	 gYf/q2kWsoo6zpSpcQ7HJdxowOYwmZfsqsBv6N1RYIDHt58syYnbbGa0fsSRqIUCCVikb
	 zgJXomdKVo6sxhm/hC76+CSGzCCGuuAkJK4vHrlzWPDmSSebCi1S1mP9B7Y081t5bOM1J
	 WEuq3cvr4Nj6BIf344x+pgsgbdCB4BIlgUbm9cJNUQ/LQoiNo6OpJ9XMmee99SS3NMVC/
	 zv9SE2lA7/KJylkTzjiRk2RSgxAeNrCSQwPEVLCM6az+blGntBLJmgSzrJprmtCrwpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fb+dL+2z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F57606A31D;
	Wed, 16 Dec 2026 18:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fb+dL+2z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B7951F00936;
	Wed, 16 Dec 2026 18:22:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445346;
	bh=iNdxR5LVaHBPF5yr72aidpn/D0U3XC4DJPV/Pw6hbWw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fb+dL+2zqX2rYfaZD9SVS7Xar8/+AiMXP9fCRgbDMNZb1ZUYtKTiGE2Ph5QZuaD0z
	 DNB/zvDm9vPcXab6610zA5IJXjsFZUs0AfIq1y7F0lMXo/zWzvSL9/Xf2yVNpHrO0h
	 w5w17nGKEg20B9/BpDWV6ABES0nvVHMoSNHmFhxc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ingo Rohloff <ingo.rohloff@lauterbach.com>
Subject: [PATCH 6.1 428/540] usb: gadget: f_fs: register cancellation handler only after request queueing
Date: Wed, 16 Dec 2026 15:51:25 +0100
Message-ID: <20261216145258.125880518@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
@@ -851,6 +852,8 @@ static void ffs_user_copy_worker(struct
 	}
 	mmdrop(io_data->mm);
 
+	/* Make sure kiocb_set_cancel_fn() was already called. */
+	smp_cond_load_acquire(&io_data->aio_active, VAL == true);
 	io_data->kiocb->ki_complete(io_data->kiocb, ret);
 
 	if (io_data->ffs->ffs_eventfd && !kiocb_has_eventfd)
@@ -982,8 +985,11 @@ static struct ffs_ep *ffs_epfile_wait_ep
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
@@ -1164,6 +1170,14 @@ static ssize_t ffs_epfile_io(struct file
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
@@ -1256,21 +1270,15 @@ static ssize_t ffs_epfile_write_iter(str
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
@@ -1306,23 +1314,17 @@ static ssize_t ffs_epfile_read_iter(stru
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


