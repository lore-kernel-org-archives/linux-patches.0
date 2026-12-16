Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445428;
	b=ROiTNOxVNAbBi9cg3orAF1qiDXD2w2sciQ2CXrmOU/mimQi8Fm57F8kFwMj5XDvE9l/O
	 Ae/LDhbgfhVdn7YuGyb1xOeRLCO7sYHCwAM2sgnErpy/GqXQJXe2O9gWHKfn5TOhPExwq
	 e0z8ue71TWsn/UVE3qDQS3IhVdt4v59Ciirvj8hVj3xXcmLlIh2mejLSw+tNZJAXYsTRT
	 pbSxjoO5wOcU0IVK1lRJeQOycDTELCk4RCpTQIUuu0U5f768Ap+qRr514F6WDuUFGPAXh
	 2Rx92reudrSF2H1QAlkjsgusKAn1kGqQECanWoC7xfSHzVhXH+9LVvHg6noL12ocQsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445428;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sGBXvkd23PV2mkvcgItazSgGHBwU2E789z5CrO5q1D0=;
	b=IEhta6UxQofth47I3mmlQG7/uzmAWjEL7OUtjvsbyskjZyoGGmxeTnOUYf012LTz9ig7
	 E8nm/kDTQpdivXCp/Vy6w4EYO5EHzNIi+m1QOcGB5dOBoPsCJibuYXtwWqW/bblEk5Lwe
	 xBLLGF02GkuoN2x7TAEZkKW5rUWxe7QT3+tkWoh0BB3EmxRAvxHcf7NjDqrsTbNtYRNKx
	 k8eSF6R3TznK7cXIEOu57O9hlKJnXeOBIUQybxAtHc7gsWiW6nuOOAB4/f8Scys3xJTyT
	 79EDoiPenKDsOng2yn0fXRA+OKN19ZjPt4r14NVvVQAijDedjNb1oXqZcxa5OC6kDqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QZEnPou0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF7C60A260D;
	Wed, 16 Dec 2026 18:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QZEnPou0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A84F1F01829;
	Wed, 16 Dec 2026 18:23:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445428;
	bh=sGBXvkd23PV2mkvcgItazSgGHBwU2E789z5CrO5q1D0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QZEnPou0ooF9YgmJdTJQPjDl/vtRelEBguGd4beuc5fR02H8z+gvbe2ODf2tfKBfZ
	 jOQKWHhosgreV4lMBiK/V4EFnkAUyxD4pRTpAJkCSoLFlCJRgL1O2bBux4tLnfhk4L
	 0rREYUOhs8uNX+s+G5Lcyc4sfuW7GC78vTKK5RMA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.1 450/540] tap: clear the socket file pointer on release to fix a struct file UAF
Date: Wed, 16 Dec 2026 15:51:47 +0100
Message-ID: <20261216145258.727749489@linuxfoundation.org>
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

From: Juan Agustin Niccolini <juanagusnicco@gmail.com>

commit 602cf8a57e5b474e23240e5c86c800691cff07cd upstream.

tap_open() stores the file in the socket embedded in the tap_queue,
and nothing has ever cleared it when the file is released. As in tun,
a frame written to the fd keeps the socket alive after close(), and
sk->sk_socket->file then points to a freed struct file.

A frame written to a macvtap device on top of a bridge reaches
nfnetlink_queue with the tap socket attached, and NFQA_CFG_F_UID_GID
makes it read file->f_cred through that pointer, a use-after-free:

  BUG: KASAN: slab-use-after-free in __nfqnl_enqueue_packet+0x33d0/0x38c0
  Read of size 8 at addr ff1100000ff59a30 by task tap_nfqueue_uaf/272

nfnetlink_queue reports the fsuid and fsgid it finds through f_cred, so
once the freed memory has been reused for data the user controls, f_cred
is an address of the user's choosing and the eight bytes stored there
are returned: an arbitrary kernel memory read. This takes CAP_NET_ADMIN
in the network namespace of the device and access to its /dev/tapN
node, which is not world-accessible the way /dev/net/tun usually is.

Fix this by clearing the pointer in tap_release(), as __sock_release()
does for other sockets. vhost-net also uses the pointer, but only
while it holds a reference to the file.

Trees before v7.1 need the clear to be done under sk_callback_lock,
which the netfilter readers still take there.

Fixes: 501c774cb13c ("net/macvtap: add vhost support")
Cc: stable@vger.kernel.org # needs adjustments for <= 7.0
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Link: https://patch.msgid.link/20261128174844.53113-3-juanagusnicco@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/tap.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/net/tap.c
+++ b/drivers/net/tap.c
@@ -577,6 +577,8 @@ err:
 static int tap_release(struct inode *inode, struct file *file)
 {
 	struct tap_queue *q = file->private_data;
+
+	WRITE_ONCE(q->sock.file, NULL);
 	tap_put_queue(q);
 	return 0;
 }


