Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445600;
	b=FZS80zED0RM7VUwzlaYfMgwG9ht0ryWbU7FMRgNFWPJNyhJCznu4vD8QKJGR5rI0oRfM
	 GKc0iXp6m8ybrKSkxukU/n7UnlReRrNSs/9ME8VsGu5YRqDip8grY3IKoYgPwwpGjmoJL
	 TvJiWBs0I7uRIa7iHJUFuAnsEyxzkGtU69LwPGGktbsxigTtPmM+lJ84CUtpod7tGJNxO
	 Pp4aL0zbNzztlaSIAcrahpyZD0wcGbWs5U00BgyNvZPQDoq1yEKtWSGd19+Rt4GySvnT+
	 iyWxKNJOlAtzzpDUUFClZyFt7yJTxj7BYPIdWKppcC1/yDh77pjsNjVgGUcjKmqFv7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445600;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wcBoH1JbD+nKkrhhLq/c233Ivp4KH22lAQd7dxpZDEE=;
	b=5ZFJASYNIy+fj0Xw4sXQmGmu62OMzaC+8LaGhMgcvt8Fx9eiF42Cc5OaN0VEIAuUnMHz
	 j03yxdZFBPDoJgWMAUH0uiOafy8Lvii7QP19VAYQOyf2k1eRNU8QFs0vajYcjDSRa7emW
	 x2qeRP/FePJDLXO82Mi88DRSY1gWiySfeQstyWgtT/2A7Ugf+AQdC5emJ+hPbgdD6TP53
	 COrQwaBJp8+jlbsnILSq2QbMwAwAAyvAFCWRdIETfLnL23z2WISmQvUjV5pbZjmvqtp7a
	 A24D5Hl7AYZvho93GEH+NASL/E1JsSyeoVRUlJ4FBRgwHRHPfq07a0aqkx4W1UybVDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vhZRW4C1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D586D606A31D;
	Wed, 16 Dec 2026 18:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vhZRW4C1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 353DA1F01562;
	Wed, 16 Dec 2026 18:26:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445600;
	bh=wcBoH1JbD+nKkrhhLq/c233Ivp4KH22lAQd7dxpZDEE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vhZRW4C142rr/tEbQ0uSKuK0kfONg5328AipYXbKO8aR2Qct8ObMZ89w6W35wktQ/
	 ttGZfRjkkwEcTqs5Cu2bptNvvODjvqwA4UAnfCgDzCHvQeJTHkCwxEBOSzTSWKSqJc
	 AQt3DTatZyu1cP2NvAGdxq1CmRoqJUoSfdntg3uI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Li Wang <liwang@kylinos.cn>,
	Miklos Szeredi <mszeredi@redhat.com>
Subject: [PATCH 6.1 518/540] virtiofs: fix potential unmount or device removal hang due to stuck FORGETs
Date: Wed, 16 Dec 2026 15:52:55 +0100
Message-ID: <20261216145300.508267031@linuxfoundation.org>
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

From: Li Wang <liwang@kylinos.cn>

commit 74dc246d03885123395dd253c27841b5be10d09d upstream.

virtqueue_add_outbuf() returns -ENOSPC when the virtqueue is full.  On
this path it can also return -ENOMEM, when a split-ring DMA mapping
fails, or -EIO, when the virtqueue is broken or a packed-ring mapping
fails.  send_forget_request() turns only -ENOSPC into 1, so
virtio_fs_hiprio_dispatch_work() stops and waits for a completion.  Any
other error frees that FORGET and drops its in_flight count, then
returns the negative errno.  The worker treats every non-zero return as
a reason to stop, so the rest of queued_reqs is left unexamined.

hiprio dispatch_work is scheduled only from
virtio_fs_hiprio_done_work(), which runs from that virtqueue interrupt.
Once no descriptor is outstanding, the device raises no interrupt and
nothing walks the list.  virtio_fs_send_forget() submits a new FORGET
directly and does not schedule the worker.  The queued entries are
reached again only if that new FORGET is placed on the virtqueue and
the device completes it.  A new FORGET that itself gets -ENOSPC,
-ENOMEM or -EIO does not schedule dispatch_work.

-EIO stays -EIO for every later add.  New FORGETs never enter the ring,
so they never produce the completion that would run the worker.
Entries already queued still hold in_flight.  virtio_fs_drain_queue()
waits for in_flight to reach zero before it flushes dispatch_work, and
unmount or device removal hangs.  -ENOMEM can succeed on a later
attempt, but with an empty ring the same entries wait until some later
FORGET both enters the ring and completes.  Each such completion
retries only the head of the list and stops again when that head fails.

After the FORGET is dropped, return 0 so this same worker invocation
continues with the rest of queued_reqs.  A full queue still returns 1.

Fixes: a62a8ef9d97d ("virtio-fs: add virtiofs filesystem")
Cc: stable@vger.kernel.org
Signed-off-by: Li Wang <liwang@kylinos.cn>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/fuse/virtio_fs.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -465,6 +465,8 @@ static int send_forget_request(struct vi
 			kfree(forget);
 			if (in_flight)
 				dec_in_flight_req(fsvq);
+			/* Dropped.  Let the worker keep going. */
+			ret = 0;
 		}
 		goto out;
 	}


