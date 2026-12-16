Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439501;
	b=jUWsj61ut4iDxu1U3raxcHFdpURqIAhNC/czqeU8swhwuws3vq3WK73fkAAxs6XQj6tK
	 MYbASviYIc7UYReMAdYMtaxb7H+mGQq43boHW1qIsvVnNkURsaU30tjpDbG1QitAyR/cG
	 aP9DXob6FX6VcjieWHFf1cXCA01MWDysHWhzxWisuKh8uwYJ7MpAOD9zLIvs0RPo7DEUc
	 aILYLmytFSfU+UkD1pxBpFncaqPIgK7YU/D9J4l3Icb4Rds3Yan9ncfFKi/9yjK6yO6VS
	 HKMcMwfG7XuhBRdRcn8TfVl6g/ZPQuRiMP0H4LawTBBr2fzoSRyHG3F144TzntQhKaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439501;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gDwSY3lyLyitN+MZlGoseMIysQb7LLI2wlGDUjgkGOU=;
	b=MW5NPCq3+9mO1jA5i7H5s7XRtJBVtcbFRbqUrtvSIHx4+Tl1DyRq3v51c5C9QKHpxHl4
	 wSjHy3Sxdvabyi8vbN4DxWEAUjhHhNIGG4Z8tG3vf/TffPjWRAtNpBXJclbYXmfgfYExi
	 vOQ98Uw27+dpyY25OcgyYyTVqvtMYswiySqrX3GwG74Qw9qV3E1BEnVOCNgzqKoXE0vR0
	 nAMyrYkid4zo6DxADH8ul6CsbrKS7ThKyNxHLxoO5CbHIlKfoTBaIhldFHESt4LLKeRjK
	 85UIqR+2PGn6Vgo5hz3PpRMiWZidUz/uWnTuxJGqtxjIOdCWw9cKWlpvTzI7j4UgkCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AcmTP0kq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B636606A31D;
	Wed, 16 Dec 2026 16:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AcmTP0kq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8F971F00936;
	Wed, 16 Dec 2026 16:45:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439501;
	bh=gDwSY3lyLyitN+MZlGoseMIysQb7LLI2wlGDUjgkGOU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AcmTP0kqsrRxFdI/9b2xAuifs3KrjItoN414eYD6KH7z7Ev3esvafpO16EEI59T5G
	 vmZWpy2TtcQjm+TPmKzE965bQy0mB1vpbeTfWgY0ffBqPn1LEGdaD6Z5pdklURCAfL
	 c0Ru66ezCBGg1mqbjayuNt4trfN9L3+WKDhT0D9s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 682/986] tun: clear the socket file pointer on release to fix a struct file UAF
Date: Wed, 16 Dec 2026 15:49:01 +0100
Message-ID: <20261216145345.252834161@linuxfoundation.org>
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
@@ -3528,6 +3528,7 @@ static int tun_chr_close(struct inode *i
 {
 	struct tun_file *tfile = file->private_data;
 
+	WRITE_ONCE(tfile->socket.file, NULL);
 	tun_detach(tfile, true);
 
 	return 0;


