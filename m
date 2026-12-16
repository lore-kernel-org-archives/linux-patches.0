Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443790;
	b=tX6WA5uWFGnTqR/ArElHZ3iGW38N/VOAyIfKqEN0Rn2RnvLRM6znnaL+3xM65j8IeADM
	 n7TWFfJ/9hlUsLGvciS4C3s8zle14+ibEx3F76lY6AjyRIgU8l9OpOxeQffZ7qdDbVwl4
	 ptTvqqAxCps65k9EdmVk8iQEvtbUv1nNX9cX1gwFhw3nIJWlPBchpqgI7pRqm/6Utq9V9
	 ptesgxkuqNNNXPrP2kX2ibLlz75gK3kbpej9mHeauma7Ytan3KgwXwQTynyK/IhOR+ovL
	 5aT++4LE5MJBF/XYJ21z63g5gtorx26mHgUCEY8MfBS6tgDgdU/N7FqYvJ6L6eiR4Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443790;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QCHNl2nX/MlwQrpauAs3yJm0FoskLTF70eZcGpzwWME=;
	b=S5dsxWCOfmC/f8IMTa8nsiYVXOGUakIWgLDtKv0S/hztapRtNldDRzSupuX4H1fvrMXJ
	 mRkxJP1dRfcGGy3cXv2KrUupraIUWwkLmfcuMkSS4pWXqk4VoJeqZLrrKqMCxSaXmdfDN
	 Kn+VinZgtcIx1HiM76zH2UmTjdsAMIejUAZIMNWH9g4Z+pBkBzv4GXnmRhrf79+VEzs4u
	 p7gyZh4RT1ss7boMzeuLJIl8lBtrnT2S8rZUfFgUlxO7GJMx/3cMKPVBEMGsA54SGc2bc
	 gxZfcEw9eKpoP5ueZQ+EOfemR7EQgLrv7aV2PQRFv/AeirkjUn4mlR3jGUpr5ZS1pqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HxcCjy9a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A2D606A31D;
	Wed, 16 Dec 2026 17:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HxcCjy9a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 064401F00936;
	Wed, 16 Dec 2026 17:56:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443789;
	bh=QCHNl2nX/MlwQrpauAs3yJm0FoskLTF70eZcGpzwWME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HxcCjy9aFNfCsCqOPTvk66Nsoc0riOreCR202YSG65zeFbEbvcs7AqtfHcdF/QFne
	 pLwhVjoZljSRfg0HQVi1S8IdZeot8UIUSSjfi1t5ypbrER9mEqYaQ0hChCL1IRJ0gL
	 27r29nnbslxxjqM8LF65jFcf6c5OLQ5+GrJJI27I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.6 511/631] tap: clear the socket file pointer on release to fix a struct file UAF
Date: Wed, 16 Dec 2026 15:51:27 +0100
Message-ID: <20261216145307.778891484@linuxfoundation.org>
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


