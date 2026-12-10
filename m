Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913594;
	b=2h4WTnPVZq3bxIRl90wgCBO7gdVjMb43jJ6Yg0sAUjy7Q7Yy4pYKmGn2wtQhxKxcaWxC
	 LYZdmtD/v70vvmWxL/6aVzHqeRmkM1u4DWiWOAJ5Ku8wdD4RShI3kvXMv3JZ/f3PTrabz
	 r7xLGE8pzN79Vcj7GaW2vzGZ9H6EhzfIHDRMqJ3/iK+g4hdoRiXg5O7kCcyLcPLlyLQfg
	 2TW05Se/iQOOhnsFqn966RPj047/c8A8UHt2Bm+DfsLMC7QSHItpnQ5LQLTAPisFId4rO
	 +r4cSXxVzoL4Ac5BQ6x/taBQ1lm9WE4Vj+ofqJzBqX8VNGFZERjgDq76URbjPl64VWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913594;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wsefwQHJScpPcMSu0LYNfXUG7H0MoYltjUf2EjdDgtU=;
	b=eY6lebwxRM5Ydp9v8z7XfeSLpgCj3g5YOxBucOQeSkyLy+tT5LMecrwX4gplzRKWF1DZ
	 W1uua8VNrcPYDUwjiMXwuPDm5Tu34kv5hQa9oDJuFfozXvrI539tNCntgSXZcu7L8H5BT
	 T9RVOQhLEcQgW9G5mjFytwh6UFdi7ujTek4UxdU8eP/Dcx+kC/glt2dSmiOnWDrqy3qAY
	 oOqWTi6br6+JFaAprQlwpvyvljUOJR0nXnyyi15DqC9bnE7R9HtSykAcFiWlZalYocRcx
	 j0QFddYIfdE9AfSjpA11o2acwdRAuV0R+v4EU8tUZKHVLvjQrH4N4CZOe24BA8Bxm5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Eyad4OxZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D1A606A32D;
	Thu, 10 Dec 2026 14:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Eyad4OxZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E0591F00A06;
	Thu, 10 Dec 2026 14:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913594;
	bh=wsefwQHJScpPcMSu0LYNfXUG7H0MoYltjUf2EjdDgtU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Eyad4OxZCZKAWylryQf1IHU7/ccyguFdWWOR+M6qJzw6wC3nfdFldj9DZn3lWYK8k
	 7seT2dLVQe0C5M8b8F1LmB678/GrA6gg1JZFUIHLcnl3EuY7PFqPxvBxBGgBB3uvej
	 puij87dCJRBmOZsN1kk/pTQl0K/AWblkRMog9q4g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Quanye Yang <quanyeyang@proton.me>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.18 551/588] mptcp: push pending data after a sendmsg copy fault
Date: Thu, 10 Dec 2026 14:40:23 +0100
Message-ID: <20261210134045.888650063@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
@@ -1972,8 +1972,10 @@ out:
 	return copied;
 
 do_error:
-	if (copied)
+	if (copied) {
+		__mptcp_push_pending(sk, msg->msg_flags);
 		goto out;
+	}
 
 	copied = sk_stream_error(sk, msg->msg_flags, ret);
 	goto out;


