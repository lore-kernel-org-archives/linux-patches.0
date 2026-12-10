Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915233;
	b=rnao98f3h071PAO6oVzOIgRruCn1dvcKMkCk6oQXork+A00w4iO9DXFY8xzW6J3d8qtf
	 GKI1lsc4eXyAfZKwiu08QSlQ5FqDD8FY1HTOUCyV9+AQ/pFcHhFwoxQdFTClS5HFxzO3o
	 ESKq3Bl97TdUjTZsI4yXTrFHXxRruJjrAfsno6e5aa8sky2phPdiyzl2rEzog/4ZWT+yB
	 ILApS7Gt46hLQeGTPNJziPaVsINaz7MMUxB97BKNxRlOSebEpxKHw2sv4mst15/CnEvBs
	 beeOuO9ZWOBrXtf7NQWkLXxCQPtckc/PP8ct2w1iirQHXP18Qzz7dgTBJyAXi4/RpNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915233;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+5BUhFKiPknBPHT296EULizUYc9yys8zPQ2dnDIW4B8=;
	b=sUiVAJWcRzu2KlDRq2yYSzk6KxeKfpuRfeIFAhHxztRljDe5XUg0RsyN7gODgkwJ8Tem
	 3NYGSNi/zt4HnakcRK/IQPqIFP9IwZifF/i4d+FbE7NBu555K+FGVCK0q3EhTQ+XDElAV
	 T8/EXqdMp1Dh0f5QUOFIwlXV8rIdfLJZ4DIqtIwBDn/CmIENqfzDyfZc4vciDKyjLPR7P
	 5P3xlWKcMo8SIYatKUPKPlf4Dx75pn347FXEHeLopIjx48cEh4sfx0796fl13Ej85rl8P
	 o7EJ0nFMf1/UQnjOXq8lBynf83fCiMS1tPt17aTgBlDa1KgOcJVAKg/by7m3kcFGHSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZLF6EEpN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E014C606A31D;
	Thu, 10 Dec 2026 15:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZLF6EEpN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F40E1F0092B;
	Thu, 10 Dec 2026 15:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915232;
	bh=+5BUhFKiPknBPHT296EULizUYc9yys8zPQ2dnDIW4B8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZLF6EEpN2iOh5KYOcB7qS5pxqCiW8ufL74qoHipxbD7KrqreUoY6BwAcOtSKGpPky
	 je0EAR75EWreJp3z6FL1EB9W6DYT+c5nJgWSzciQJgPlNIeVygLlrMztMTI5rkOAsp
	 Fv4oFQFX46I/Jk2Sndpx0bTX1Z/zM+S4JWGz5m8k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Jerome Mohm <jrmmhm.kernel@eldare.de>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.12 549/592] vsock/bpf: fix zero-length, MSG_OOB and MSG_ERRQUEUE reads
Date: Thu, 10 Dec 2026 14:40:20 +0100
Message-ID: <20261210134046.100463151@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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


