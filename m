Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442819;
	b=pIBtO7mBW5rhA/xrhVBugqzQBjFp9ppjQO55B4VAttRHB8mxbcQyjq7x3AEMQNw1yBV/
	 9vQQVw+zzCNTK/0xDNGBg6XC9WWYaxhsVIPNEe482rMeBzr+DBSxU6pbSdoQab3aI3RRd
	 Oak97MeAGaTEoV0xnJSrT33Aux6YxyMNjs5+z8VyPM4lSAP+GaR7C/sEp2wox4nN39Sot
	 EQnSlbXQBZwAFhUASn1cqJFQxBSV0zAyaaWDa8XqNBgKwEp+GW4PrJCjWJ99J2yP/s/DO
	 A9vJH9apAsN6w8mO7SpS3HqdiXlHBakG+bCmtd1xPMzpp5P08QnU1wbMHXisIaWvJCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442819;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3RH8aeG0kPQSA7UF+bxnHIXkDMsjJQIPwJmsy7oHBTo=;
	b=bBt8OdFfIwEVY2e4uX8TlstNCnvWOYbkHWHsg2cjHq4T7Sty8M75UNtrhvm/6KoVsmuL
	 C6O08TlM2G42Pn3HvxQyxHh0ulvlAGgodVbRSsuuHH2mxFQWyLNZwKZkMUunWxHdrZ9ix
	 qHWvR7kmzNkKyrtmHP48DkHwVzyukBB3Bs17yzpBH3BNjDRGtXoRO0Va4kyF8H54Lj1RA
	 OkToY+eA8FnsRtSvPTWy4Ue0npnaNR7GFSQqqi1VXQThwxQ7sOxV/rrvQdwOI2dz0PGWn
	 HVF5iM/6cC5/J2oy5dms3RLQYxbdFC6Z65jWBZ0T3wtT/cWY3bD3VdzIwzSr6cl6Fkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1MHTDGGY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BAEF606A32C;
	Wed, 16 Dec 2026 17:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1MHTDGGY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CD4F1F01562;
	Wed, 16 Dec 2026 17:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442818;
	bh=3RH8aeG0kPQSA7UF+bxnHIXkDMsjJQIPwJmsy7oHBTo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1MHTDGGY0E+hoDedFoesoNuhHFlrFwjCyPX8Kcvw+toK6ukp/4W2YvIZ6X9W82rVh
	 Ewbll8tExTGKtZY6JQSW6uyq1LqzWE30tLnW44CsttMqQ/dmCsl0lFuA4UtgYomXMe
	 gJgHS+scb1uqd4q2S9DUDf31KaKrp8GvCS5SvdWw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 173/631] net: Leave sk_stream_wait_memory() once the socket is dead
Date: Wed, 16 Dec 2026 15:45:49 +0100
Message-ID: <20261216145258.754581012@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 430775a30b1f2d3998d2201b74be0e8e502dedbf ]

When an sk_msg prog redirects data to the egress of another socket, the
sender calls tcp_sendmsg_locked() on that socket. The sender holds a
reference to the sock, but not to its file. Thus __tcp_close() can call
sock_orphan() while the sender sleeps in sk_stream_wait_memory().
sock_orphan() sets SOCK_DEAD and sets sk_wq to NULL.

After the sleep the loop continues and does not test SOCK_DEAD. The
subsequent sk_set_bit() can dereference the NULL sk_wq. The tests of sk_err
and sk_shutdown do not always stop the sender. sock_error() clears sk_err,
and __tcp_close() can call tcp_disconnect(), which clears sk_shutdown. The
sender then adds data to the write queue of the dead socket, and
inet_sock_destruct() warns.

Leave the loop with -EPIPE when the socket is dead after the sleep. The
function already tests SOCK_DEAD before remove_wait_queue() for the same
reason. A caller that has the socket open never sees SOCK_DEAD.

Fixes: 4f738adba30a ("bpf: create tcp_bpf_ulp allowing BPF to monitor socket TX/RX data")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261102072112.4160195-9-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/stream.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/core/stream.c b/net/core/stream.c
index b16dfa568a2d5..3c155f89269b7 100644
--- a/net/core/stream.c
+++ b/net/core/stream.c
@@ -147,7 +147,11 @@ int sk_stream_wait_memory(struct sock *sk, long *timeo_p)
 				    (sk_stream_memory_free(sk) && !vm_wait),
 				    &wait);
 		sk->sk_write_pending--;
-		if (ret < 0)
+		/*
+		 * A sender which sockmap has redirected to sk does not keep it
+		 * open. A dead socket has no sk_wq.
+		 */
+		if (ret < 0 || sock_flag(sk, SOCK_DEAD))
 			goto do_error;
 
 		if (vm_wait) {
-- 
2.53.0



