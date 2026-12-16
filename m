Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442026;
	b=zLttPW4H3pT+h1/ty49jBzg9n8umALA258s5yhnsW2+9cWyjQqnp6Y8Z6lHCzDwO9u+X
	 NPpSp3LX952fBb0VQlITMva2cMnRpLH8iUs+E/Ts4gvoaG+tbbubyrROPl6Axo9PP4QJZ
	 3KLxUJKibDii8jkhtPcvIkFG/2yt7NeHyYop1XHwqB3e5DWl4hLBbvTfaBT8PxYHoXH6M
	 UpmEm3nTIwT+Idu1PXQuwwuQ+WgWOKT2mBSGhShOUP0QXnZkesbBp3HEIxbf3ipqK8eO8
	 AnAEF2ZFcQjBjZ/O097jL8LWtBDAVPXJ70dYBwNoRQzSyhx17N3Kih8NMHC5dDhJeXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442026;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CNMNBK2ngyWCGmrdoYsR8y4FDRF51+tntQUq9nFXznk=;
	b=udc7T2D1hZT4VMcpRZyJ1+N3Igx6IeKrDiZD12gjPQUEttjrywIaoY1iS9lDNoiYz6n+
	 9f4GYVGRfRFgjElr04hS0fhHH+D0ibE4b1bGlE8omTc0TCx4BgK+Ll+0xBuwavyvE3Ljh
	 vJCZ6cLNF8d0YNq5jEgTQX0ffah+ZEGSgRHUF77F59Is3EEb37IATY3I8Dhg6kSaqT28l
	 0RCphLTkpwNtup5IBPelPfUl7Zyzb7tuedSffaKDrcBONNyAQsehy6L994d2KBmriqsPE
	 ANbxm4kB5//pIW1lqUYXj7on1zb/E2Z9Ne1TWL+COx3bKpZSqe8PEAkEDpYT04XL6LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XXrP3SPN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80606606A31D;
	Wed, 16 Dec 2026 17:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XXrP3SPN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D41FD1F00936;
	Wed, 16 Dec 2026 17:27:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442026;
	bh=CNMNBK2ngyWCGmrdoYsR8y4FDRF51+tntQUq9nFXznk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XXrP3SPNz0iq94tEA8PbZHEvw1X3rWNHMoFufYnMxnKDnPKUhmlxjJBFuvRLUBEdq
	 7ZnDrmKJn+GecxOCAAcPbHAzrzenL5tDqpwXy9cm9Oscoa+TdByYMgBewEJZAp21rW
	 O2HswY+lZYxfBTL/GY0mT9ecV2DdmfL04+Sv2J7k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.12 596/747] tap: clear the socket file pointer on release to fix a struct file UAF
Date: Wed, 16 Dec 2026 15:51:06 +0100
Message-ID: <20261216145321.701934377@linuxfoundation.org>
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
@@ -582,6 +582,8 @@ err:
 static int tap_release(struct inode *inode, struct file *file)
 {
 	struct tap_queue *q = file->private_data;
+
+	WRITE_ONCE(q->sock.file, NULL);
 	tap_put_queue(q);
 	return 0;
 }


