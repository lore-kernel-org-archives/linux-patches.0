Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439747;
	b=VBrN0zzzuHf6V6pOa9na1wpVd7WHrCrBmB6JCN1yKN5yiLz/5navlq3AHz9uYddxpDZT
	 MEimyf8uptblM6dSdK4qIPIKtx4m5BD/VGAX069u0+tHAP25QpPl+JSA9IRIicm7x5AC9
	 ID0M92OeR3QxoYpimNLFkBAPPwqKuE1KmKW/sDpzPRu5adOEUvGhX/I2nZOuvZ4+11y0C
	 iDD9bLad5MGNiyARXn5P+JhhjmTraXsVOB7BrM2+Q+ABcBqEQtDeJord5pSufOlD6HF1l
	 tn4Os785vN3uVYsHSkXfQGDP31rSgXSuxj2+fvKrLSLrgTW8wddWFF7ejLN0Gaw2SKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439747;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nvAAT2vchFfcoWlyI7Hkh5lgJqqZ9CfokrEpWfEYm84=;
	b=o6cxzzfqVlnE7CQzffczKdpiJUYhGJmmJb+G8kgQEvDPIlSdJE5s4OqVFkNFoNkH2meI
	 Pihfo6DyzXDvV21b22qLS6vKotOg124lWGxx74ctsiyn8daaonwMXn1j9trQJC5AeQsQK
	 xUtSi/DmccDU/q7BsIfFBllFuc24J9PKjM9wxEPB4+l7I3UInOMtd2L7xl/bcap6eN7ju
	 EslBJMyFLDvxQaGiekwcDLFXIPfV5KQGIx6AY3ZFfIRzAh4Lk7yVNVoX5u/X6FulATyoX
	 37HUUDwP+gttKJgQyzDlunHE/uUdIO7hG7deZopD6HBfWxDSXi5kv4PU5XJMcb0mnFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NG6h9KDN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A25E1606A31D;
	Wed, 16 Dec 2026 16:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NG6h9KDN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC72F1F00936;
	Wed, 16 Dec 2026 16:49:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439747;
	bh=nvAAT2vchFfcoWlyI7Hkh5lgJqqZ9CfokrEpWfEYm84=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NG6h9KDNZ2/1V0weJvjga0Pu/SZ5UP4nFbGxeTKjlgGJuewdKVYautjFm9BMtKp7f
	 vDlxN3hkRFctoIQbN0tIMx7HJTAiNV1u2o8Xbj+QG3sP8LNl2YoBa/1uTVu3iymgfe
	 oRBx9M/lVbh1SqtKYFd25YxCFh4++WftMCjQmbyA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Li Wang <liwang@kylinos.cn>,
	Miklos Szeredi <mszeredi@redhat.com>
Subject: [PATCH 6.18 808/986] virtiofs: fix potential unmount or device removal hang due to stuck FORGETs
Date: Wed, 16 Dec 2026 15:51:07 +0100
Message-ID: <20261216145348.290008574@linuxfoundation.org>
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
@@ -654,6 +654,8 @@ static int send_forget_request(struct vi
 			kfree(forget);
 			if (in_flight)
 				dec_in_flight_req(fsvq);
+			/* Dropped.  Let the worker keep going. */
+			ret = 0;
 		}
 		goto out;
 	}


