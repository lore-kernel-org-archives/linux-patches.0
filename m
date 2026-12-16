Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445490;
	b=ZIjJkADRFt03F3caUe8K3jxD7xHLHqMLa6JCE4YEILWC84+MF/Ixh2LNDmT7VIWxTwvf
	 dOuwMLvegRtIpABeeCdedwq9l5kEHAx1wQm85A4mEgpYTPjbdobuG2MToyfZNS1KQukvz
	 rhNfKFttF9M/EI6c1ZZQkL1HI4hMxCA9E739JWG4H50ZaV1+bwC11BenJ8ya1m23Isp3Y
	 F5gBHkUV8FgqugAUBmccayCFINKW5dwMvlmLqddPs/m6vAC7rFVknjGFIWNJmh7Wt6oT1
	 vQDkTNYYeULOzLrpPzozK4vblE8jqxCXIO1GaGiYr5p8e0cEaMIelWAKTDbPc43EU2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445490;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b1NHLI110CoHYCNQ46jdjSMK0UEoWDbYLym4qIi8FxA=;
	b=069XIY7DmNy2C+dKy7BQoDRcVHSOSoJhiQjPvkyN0UBZt2t09gQjWMh3MuIfpWft7sMa
	 g/0bVrvEgj5Go1XT/cybE2f0LvhTrI3y/wq5OjS58RhjffPRBpGLWj0iohVbD5YvP5DE4
	 9pKwsD5kUcIdLHfA+onck2PvV8XN/vj1lsDYoI8JfYYyGxfrXQzZba3j7jVTdhsbNRyp6
	 9uIVB4KB0kVfe4cPmv8Un8uyHGm8u+5E3FIyWs/9qgvtGWJ0b0gdztM1teb3q6sWc/TCM
	 2Z2Pj3ltBxiyA+WiQ4BD2ySelFnvqI1oCafxzzJ8AdaSLzxjlTrjdSKgQNah5WB1Shw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s83qzD9K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CC2606A32C;
	Wed, 16 Dec 2026 18:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s83qzD9K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BBC21F00936;
	Wed, 16 Dec 2026 18:24:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445490;
	bh=b1NHLI110CoHYCNQ46jdjSMK0UEoWDbYLym4qIi8FxA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=s83qzD9KUTWQBNb1uSPAdO3xLC00I80HnneE0DnEbs4F/PHmv2y28hmxB53EiHu8h
	 //Ht6JfEqql9IshLf+DctT5cbU+c6wZ3mfN9x2xhSHn8NKe+Uje7egGmR/zuxjgVWt
	 nN4uUoLmn7FqYCzlNh25N7BKiaWGB8M87ZlTrykE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.1 452/540] tun: clear the socket file pointer on release to fix a struct file UAF
Date: Wed, 16 Dec 2026 15:51:49 +0100
Message-ID: <20261216145258.779997156@linuxfoundation.org>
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
@@ -3577,6 +3577,7 @@ static int tun_chr_close(struct inode *i
 {
 	struct tun_file *tfile = file->private_data;
 
+	WRITE_ONCE(tfile->socket.file, NULL);
 	tun_detach(tfile, true);
 
 	return 0;


