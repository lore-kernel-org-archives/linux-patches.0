Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911521;
	b=5i+FTijpjg0pCeaKrLUp1s0h5qS2gTwBndv68/k2sWDkO8ADHIdDRtCCn1jqU5GNBh2C
	 0rK/tfceVNTC3DJhMXt1vKEs2De2ReR5tRgqWdVYJs/Xe5mXaQoju4+2BLrPmYw9PAkin
	 t8HuJpdpGh8UDtHRumoP355YIBkOh2qcpYJQ5lYiUzSRwO+/tJQjH7KJF/TNcYu0omBBx
	 O47bfvWYGtase75FfOTr5hoq/izXWM2xeMRS2QEjFyd+5QOaAY5dDnJx1OmrklcNd0Wrn
	 1ojHTonST0oSlA2nCf+QQLneZj3M4dQQRrvrGIjrwTLlk6Pr98b5KAst01Rpm/T4vHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911521;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=guqGlsqR1uX7xaiJxygtVdjjb+MVzJ3GXIOe7GFMfRk=;
	b=DGFiwfZsBqXlECtEZHdbW4ak4BjsxFnSa9zRUFWKNcfH1x3QWNZjt8+CSVrVj/17DlxI
	 Hx5eyFck336AUlRYser2dovt7jgKwMtWpf7yKRKGmevyG6Q9yQjRBCh9Vw1w1sTPchFmI
	 iv/tr90jwOJ6s/v5BulgX8KKffA6ZpfAzu9RB9dNc4i4LUlWzxvuZRbiNtpgbnPHpEuZK
	 0QHbHUjcnrrNqUzSHCsqiRV8jt9zKYCNR5J1omwGlcgKzRh4/PRZm1Orzy9WebO4CVFzi
	 8zs21NgIjk5zqri0NI3K2jZ65asGXeus4m+0/oN4owGJaSty4qR/ivX2y0JC1CvfKXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XPFlsP1a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA6B606A33E;
	Thu, 10 Dec 2026 14:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XPFlsP1a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 939C71F00A1F;
	Thu, 10 Dec 2026 14:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911521;
	bh=guqGlsqR1uX7xaiJxygtVdjjb+MVzJ3GXIOe7GFMfRk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XPFlsP1aPQAWsftfx0sFuSxPHHIobvexGMGNA5Xr3RlEnwgkXkRmucPPwRdbYtfbo
	 WN92te0sLPkU3aRozPyKYjP+ZflUYiwcQInqXkcFNmPE7QDB93CdblNKJQIaFNuIMQ
	 rEJa4xRMtOJ83PvNocdTKp9vtvNORB41GWjf1FTE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Jerome Mohm <jrmmhm.kernel@eldare.de>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 7.3 456/509] vsock/bpf: fix zero-length, MSG_OOB and MSG_ERRQUEUE reads
Date: Thu, 10 Dec 2026 14:40:03 +0100
Message-ID: <20261210134035.442151294@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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


