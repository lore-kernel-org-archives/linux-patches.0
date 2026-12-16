Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441926;
	b=KH5+MmBnXc6W4V2tJz/7tTof5RVmJRTPsnl0npn31i9+aUNQj+zbm36u5VrUzQ+rIGP/
	 NcT37ol47NsrHRlTr0VLhI0STUGIH5tfFqRjDgMtss+778p4ud74FmXJ03QPi3bKJPkZ2
	 f2J1CIrk4+/3XNXEx6xu1J9yJVAAYmLTAm7KJY62uOyqSzF2m5Bfd7puj3r+IQt0ftl0t
	 9Mr+3dOkDzDRq68Bt5Su8hfVT75FbqIzk8+rSREPDw07WPNEAZdZHzAr7fB8yLaXbVUS7
	 eByr91T9h7sL0DoYc8O47sZQdCb6aUjMxVZ4h3zAhUI4Vi4wTGVeA1ZA1hyIeiXqVIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441926;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EGCj848lECktta1t3pcE//0+EHpyDF/M0Yb7F1yZmwI=;
	b=VYotsT0K/T9hxgL9gAWKe5tVxuIHaOKq4Aiu5MAG7AeN1GVeTrFx1wk0y3yEMOOliAMi
	 QnLaTAjl0fU8D+3FR8+jUf9YqRyfwNvOD0bfw9s8foHK/NPUehsQAgCvAEf+cvLiyT1A1
	 nFoYiLERrVLpgNSuJsSAWLDFwMrtyf6ghRF5awfXyCjcpFszWMsvQP6TG1omHvT0KAEOe
	 8DGWCVwFphE8iYFtWWSgDr7HPg57ohSRKdSLf9xXMUaS1sA2swd8NopysYkWmXlo8wvbt
	 hXJCisMTpzUaeYldqZlt2YgD9VHimglcPhY3dcyy9rvRSLKb/NSmM5h2mtayVcgwWtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SxwNxjhT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BC3606A31D;
	Wed, 16 Dec 2026 17:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SxwNxjhT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 108611F01562;
	Wed, 16 Dec 2026 17:25:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441926;
	bh=EGCj848lECktta1t3pcE//0+EHpyDF/M0Yb7F1yZmwI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SxwNxjhTdGB1qBq7oE6L735gSY/Lxv8fh+t9YpIru71WlTvTT1dqxOmu/LF2xnUwA
	 vZdjmuRG7OQCs0J6Rc0MMtSllL78vTYVtGdMroahKkDHwO7LHbTJxI+IN2qfuLPXv0
	 SSjP5wEsjOFx6e1w8/Dajmh53L0JlQb0LpNb2LZg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.12 599/747] tun: clear the socket file pointer on release to fix a struct file UAF
Date: Wed, 16 Dec 2026 15:51:09 +0100
Message-ID: <20261216145321.772945365@linuxfoundation.org>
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

commit 14eed1b19c6680dd9c8f6d8db5092a5fdeacb123 upstream.

tun_chr_open() stores the file in the socket embedded in the tun_file,
and nothing clears it when the file is released. A packet written to
the fd is charged to that socket and keeps it alive, so the socket can
outlive the file. For a packet that is still in the stack after
close(), sk->sk_socket->file points to a freed struct file.

xt_owner, nft_meta, nfnetlink_log, nfnetlink_queue, nf_log_syslog and
cls_flow follow that pointer to read file->f_cred, a use-after-free:

  BUG: KASAN: slab-use-after-free in __nfqnl_enqueue_packet+0x33d0/0x38c0
  Read of size 8 at addr ff11000010d09930 by task tun_nfqueue_uaf/270

An unprivileged user can trigger this from a user and network
namespace, by queueing the frames of a bridged tun device (IFF_TAP) to
nfnetlink_queue with NFQA_CFG_F_UID_GID, closing the fd and requeueing
a frame with NF_REPEAT. nfnetlink_queue reports the fsuid and fsgid it
finds through f_cred, so once the freed memory has been reused for data
the user controls, f_cred is an address of the user's choosing and the
eight bytes stored there are returned: an arbitrary kernel memory read.

__tun_detach() used to clear the pointer. Commit 66d1b9263a37 ("tun:
don't zeroize sock->file on detach") removed that in favour of
sock_release(), which already skipped the tun socket by then and which
tun no longer calls.

Fix this by clearing the pointer in tun_chr_close(), as
__sock_release() does for other sockets. vhost-net also uses the
pointer, but only while it holds a reference to the file.

Trees before v7.1 need the clear to be done under sk_callback_lock,
which the netfilter readers still take there.

Fixes: 66d1b9263a37 ("tun: don't zeroize sock->file on detach")
Cc: stable@vger.kernel.org # needs adjustments for <= 7.0
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Link: https://patch.msgid.link/20261128174844.53113-2-juanagusnicco@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/tun.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -3606,6 +3606,7 @@ static int tun_chr_close(struct inode *i
 {
 	struct tun_file *tfile = file->private_data;
 
+	WRITE_ONCE(tfile->socket.file, NULL);
 	tun_detach(tfile, true);
 
 	return 0;


