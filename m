Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917977;
	b=XXXdHC4MciUb1rYB7RqTsuDWmuI3AYiL+vttB6Y0YatKm5ufVLTSI7+T0zD5c4rvIRI+
	 xeGB6WXCUdNK6LP2+6Kbd15SjwE2n1277B9pMnsmIa9kQAI+fAH9rZXTqq3nqac9i3ghX
	 v8yBaJcwLjBc6F1+fyDX0Cf3F/MPV4Bkceq7klGEU4fkCWCQsjlQJfkb1s+qx0ffPkydd
	 urAHLSpLEiy1+NjIHz8LpOIFFa81ZPTA5ghwqXOP3Wd71c9bkxoen3vXDLnefvcoM8rdn
	 tSVJbMHKXjnp2hYVTTOyGpZQdIdUbB7uNKI8FibmCKqgoduUTu/h8DBW4JX+4rtsEbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917977;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CAsT6+gsdz1RpxFsxdXWnQpOQwN+S0SoRupbcJVqGgw=;
	b=25tmVl9itNZxdALYRL2jWpcIvXXEXUcPAvNHiW46Yu/U1jMG/Yh7Wx6ZMwq3QZf7uCrG
	 qELm9eopA/mn+3opmswm709ybiroGIokcLTT2t51YQPwV6dDlaU1deMNwRdRvy2+tV+mM
	 eNydgSdPk9S/9qW0QcE8hsa4GOaGvOkuqNDtmnX1XfsMI0Ae2F0eW4Ngn7EG8NQb8waNN
	 3WuhaZOb1104X8NtL0XnbY6xlFh3EtKl7yFama6+yyn9X8u9Hy5ZZXxB/3+rfh+jwCoAJ
	 bBWlEigPp2j92pekkEq2/WETGtGQNEspaMtDLVzvfd5C0YXFgdDk5a9/VqAP2u9/DNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IrvlZ9kT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B67606A325;
	Thu, 10 Dec 2026 15:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IrvlZ9kT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 225171F0092B;
	Thu, 10 Dec 2026 15:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917977;
	bh=CAsT6+gsdz1RpxFsxdXWnQpOQwN+S0SoRupbcJVqGgw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IrvlZ9kTAb1X1x6UXR8Szr8d8DvVOWGo7rDS5d9rmzpPFjoXE/N+SmCtCvWFH1QMD
	 d5xROBfo24KLFV8K5JDQlNxp84puxmNOAKKOAUwX9zTtPthkIwLoLR1dAizuyCiudx
	 CXKE7uoLgPHDrdJ3nxGaXxNuOkW0CYmsE3j2fG3k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Quanye Yang <quanyeyang@proton.me>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.1 421/443] mptcp: push pending data after a sendmsg copy fault
Date: Thu, 10 Dec 2026 14:40:24 +0100
Message-ID: <20261210134031.266574353@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Quanye Yang <quanyeyang@proton.me>

commit 68f465e3d9ce46bf78c8543aadf147eefa9f9cf4 upstream.

mptcp_sendmsg() copies into the msk write queue first, then
__mptcp_push_pending() on the success path. tcp_sendmsg_locked()
does the opposite: its do_error path jumps to out, and out
calls tcp_push() when copied > 0.

A later iovec fault (copy_from_iter / -EFAULT) after a successful
iteration therefore returns the partial byte count but leaves the
already-queued dfrag on rtx_queue. No subflow packet is sent, no
retransmission timer is armed, and DATA_FIN stays blocked on
first_pending.

Push in do_error when copied is already non-zero. Do not move
the push to out: copied is a size_t, and sk_stream_error()
stores a negative errno there.

The issue was spot by Sashiko, but easy to reproduce with Packetdrill:

  writev(4, [{..., 32728}, {NULL, 4096}], 2) = 32728

Fixes: d9ca1de8c0cd ("mptcp: move page frag allocation in mptcp_sendmsg()")
Cc: stable@vger.kernel.org
Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/640
Signed-off-by: Quanye Yang <quanyeyang@proton.me>
Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Fixes: d9ca1de8c0cd ("mptcp: move page frag allocation in mptcp_sendmsg()")
Link: https://patch.msgid.link/20261116-net-mptcp-misc-fixes-7-4-rc4-v1-2-bf7656de653e@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/protocol.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1971,8 +1971,10 @@ out:
 	return copied;
 
 do_error:
-	if (copied)
+	if (copied) {
+		__mptcp_push_pending(sk, msg->msg_flags);
 		goto out;
+	}
 
 	copied = sk_stream_error(sk, msg->msg_flags, ret);
 	goto out;


