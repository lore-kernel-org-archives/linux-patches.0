Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916703;
	b=3IMxlW8BroU8YXGGXDUzCS1H8tCHqlsTYEzOhQnJJ/1qovdE29sKgAQuIptXqCjYsvmE
	 Ko+NHDD8S/UyZp4i0rQZ6YIFNDL8FO6zg+ernN8TegpRjJJsQpaHsTOcPTf55aQsLGZJG
	 W/3Pp64Lr2pIh/4QR3Gijs72/ShYueP4KkmMOjeXNa1tUKVVs3MnXtTAnlNeyIKCJ1hn6
	 YinDGZ76PDET4kKSLyOHtGdlN9ZhSsTQVyi/BXUjsBNoTydU1T0EGAQbleWGc5N/4LtU9
	 lKfP+0XIX7JWCrFTlG11X1LdEwIZYlNdpK0SYHATEoh+IyoPu/aMedewB6hfq9vYYRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916703;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X/nj6mx0zjpMfrBqp+lwSy4GACJmGQbZxcJENI3ls6g=;
	b=n3TQfIhjqCszF+tuWgYmeR1qcjY8Rm1Dgr+/SG0GVWpGTvMGSm8WSN9a+v9uBzOJG64c
	 V8ScIAIR48Bk/NIxRM84JKloN3Ma0dYyKsIjwbWisKrcVsKJd4vig5Sn4aa4+MayqQdQA
	 3Zv9CQ7kHAz9CkFhs14lp1hJGEbmKIHqp3xIf/3HHT3DIhZ40Lhx9VK5P75KT9L2fWYFG
	 JG+3OAPU1i4Kfo3EtEavBgJJX57OMjCJ0yLN/cRDzWCeOg0joMYoN5QFJA9BFUzGiLIqO
	 C5BQK91Gs4e2T94/HhBWdhnQQJRF5Q52vxI99WwYTUXUtT26fWi7VomA26GzjtrOsnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iaS428ZW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84801606A31D;
	Thu, 10 Dec 2026 15:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iaS428ZW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE3DF1F00A04;
	Thu, 10 Dec 2026 15:31:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916703;
	bh=X/nj6mx0zjpMfrBqp+lwSy4GACJmGQbZxcJENI3ls6g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iaS428ZWLIavWxkswNz5Ymq0w8w1GRQD3B8cUls/VbT5zXcpmtKeAuWdThNtj3XaY
	 P033iogRzZpHUSQ0gvdL4Cr11r/jIOWMjRpcrbDce8RqZxbEU/7Su4ANieTJZcd3KT
	 oosbkl5VjpUxuL7fxNEFgdPefqfjWnfN/GCpNy98=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Jerome Mohm <jrmmhm.kernel@eldare.de>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.6 468/502] vsock/bpf: fix zero-length, MSG_OOB and MSG_ERRQUEUE reads
Date: Thu, 10 Dec 2026 14:40:16 +0100
Message-ID: <20261210134035.522240622@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Jerome Mohm <jrmmhm.kernel@eldare.de>

commit a4b5c8d6de914d4a9d78b1f5a30e0e66c031d650 upstream.

On a vsock socket in a sockmap, vsock_bpf_recvmsg() sends zero-length,
MSG_OOB and MSG_ERRQUEUE reads down the sockmap path whenever the psock
queue has data or nothing is queued at all. That path copies from the
psock queue and waits for data, and it handles none of these reads:

 - a zero-length read with data in the psock queue spins with the
   socket lock held, and the delivery worker blocks on that lock;
 - MSG_ERRQUEUE consumes stream bytes from the psock queue, and the
   zero-length MSG_ERRQUEUE read that MSG_ZEROCOPY users make to collect
   completions gets -EAGAIN or blocks instead of reading the error
   queue;
 - MSG_OOB consumes ordinary stream bytes or waits for data, where a
   connected native socket returns -EOPNOTSUPP.

Hand these reads to __vsock_recvmsg(), the path of a socket outside a
sockmap, which does not wait for any of them. They now take one path,
so the order of the checks no longer matters.

Discovered by an LLM.

Fixes: 634f1a7110b4 ("vsock: support sockmap")
Suggested-by: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Jerome Mohm <jrmmhm.kernel@eldare.de>
Acked-by: Stefano Garzarella <sgarzare@redhat.com>
Link: https://patch.msgid.link/20261114-kbh3-1-022-fix-v2-v6-1-96b6029bbffa@eldare.de
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/vmw_vsock/vsock_bpf.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/net/vmw_vsock/vsock_bpf.c
+++ b/net/vmw_vsock/vsock_bpf.c
@@ -80,6 +80,9 @@ static int vsock_bpf_recvmsg(struct sock
 	struct vsock_sock *vsk;
 	int copied;
 
+	if (unlikely(!len || (flags & (MSG_OOB | MSG_ERRQUEUE))))
+		return __vsock_recvmsg(sk, msg, len, flags);
+
 	psock = sk_psock_get(sk);
 	if (unlikely(!psock))
 		return __vsock_recvmsg(sk, msg, len, flags);


