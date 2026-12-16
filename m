Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444017;
	b=KDvzvN/GLi27/SJeIN2Yi20o4BfCenu+uDm5Pwle+ix3pL5/ysBBATUz0bzS7RcYZF0P
	 Ic4Br0dMzoYs1mD1vre6mLYY807t3zrtjZ0XYmNYQEy5vEC8QubR7XZFnSmYIgPEnsTzn
	 9qULsHTwyclq4nBh72gEfWE7+LpRh/WIHtPN2E/hY58MSu/qYJ33+cvraNvlhlPp3hCM+
	 DGi6Yi6tEX8SiODxh48JqUfOT5+dvU9A1oPrMDH6oB0p6i46Okdidrwms4sDHhktk/Ex2
	 PC4vBoZF6qCMsKV3EAAnK01H4ZBgW+ECmrk5n/INHovRKVga9QtzbyhtjO98cLQSACg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444017;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1rM4LBa3tgEeTM6GrZDZ1J19Azzh2M3fIYwPZuNvZ4I=;
	b=Sy/6L7+DAbqiuEA0L7y6fKMc7tkqeRvgwIfrP6Hrn0NOZJQiTvr7q+YYVlxctdIkIpjj
	 OA9VU0757WVqRibsjC8NEhuSCaOOTc/Qtg8njVF1sC2MZcjBxXLOTeN10Ks3dT5vO2thZ
	 p33Sbj66S0jprTxEa2S+7M+upcgb+ngaks7iiptqQXKpuD/pYc9XmnsIqRq0bmyEiGii4
	 5nQpPKxyklc+HiD4VfpT8kYWIQcWemhM3kTq14O3p5gnamEngLsfHET5gBAnpdjDyEAHQ
	 KaDyITJetwPg0uk+L911p/n01faY6Uc8nmBQo8YOFrT4+pjX4tnAqO4xPHmfkg8wMaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ILFlwsKF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE0D6606A326;
	Wed, 16 Dec 2026 18:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ILFlwsKF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D2CE1F00936;
	Wed, 16 Dec 2026 18:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444017;
	bh=1rM4LBa3tgEeTM6GrZDZ1J19Azzh2M3fIYwPZuNvZ4I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ILFlwsKFPYHhdbiHLljGOiLb1OsMMJ2UacZkZpec2C8zpG8b6hOHqYTFVw7MFXhap
	 PTxk0vzXFJg3jSBYuC9hpH9l7JItstYqwfWWxW6VXvUalF1pfN2lhiG89q+DST+4CZ
	 YhRrK1AZTeA5LRgow+ivtOBfna0MFdca2WNZME9Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Li Wang <liwang@kylinos.cn>,
	Miklos Szeredi <mszeredi@redhat.com>
Subject: [PATCH 6.6 592/631] virtiofs: fix potential unmount or device removal hang due to stuck FORGETs
Date: Wed, 16 Dec 2026 15:52:48 +0100
Message-ID: <20261216145309.978053825@linuxfoundation.org>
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


