Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913564;
	b=m5yBgoFe2ytUqpnqN51PpgPCHwuLprvYCs7MaR5Z8xjLDmaKsj2mIgQvo5Md3nO4bech
	 uXunDIfLQeGS051BP0aad46ZW/o9Jww/cydEvzhIFwVPOsOd/OlOnVxLjBW0XGYF+6cET
	 rwNeQ8oPbT8cBICeR9nFnTHpb8bQsKzROV9vNZsiLJdKUFoOtM3Sii88rqteeyauaz8TD
	 nOM5bH+NkKitt3MSVVjCpx0ylpL4T7ZHamnV2YBZfmxY9vBlRzXQrQim3k0aV3tF4R/OI
	 wgvre3z0IYCIBf7u1Ai/kPaVRFGdJr4lSYShx4upUCAOPVvQgcO4WS/1U6lmJ2ggAHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913564;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=92keDEg0p4D+wU7oeD34IM0OiZYEDQnudYukrBFGn/Y=;
	b=v8G+D2LeA+WvT0CsTLm5xhN2pnx+o6FMy28rjIxfDh4qHwM1nR+Nz1Px93xMnUDRRSNw
	 m+3+i1P1XvmxvdJljpemFCkFmvd6PAMjyGCZNSQk0ayRiGlnFBqnyUom0pDI0EFnEUZ+Z
	 vOc6Tafso43k95XcG3gpdqSpKDlRJ4te1oa4wt7xxfmq00dX3dmcSOeWAoQsXNjDG4z25
	 I/eaC0WBePmkfBso73RvgYfeE5dOrWq1N8gKB+M4Leu/muGo/rE2raAZgwPEQ9PREzFjB
	 AQN22NNMgbnMhR1efaZgl71WdyEBoI87gKP8A+XJLw3rqIyFlK4U9UHJuovVy65BtqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IP7Y5ZNK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3074F606A31A;
	Thu, 10 Dec 2026 14:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IP7Y5ZNK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 423771F0092B;
	Thu, 10 Dec 2026 14:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913563;
	bh=92keDEg0p4D+wU7oeD34IM0OiZYEDQnudYukrBFGn/Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IP7Y5ZNKH0s8oUj/jyjIHDOTEj+Izg4JNlXfLvLKzAuE3P1/xsu8SCkotlANM/sHg
	 fW2AbirIYmuN7XSiIADm/TjWeTLAk7qOVToqaB0CDaLEJjxOQeZdd1OcWRgcG4qqUc
	 qhjgazEA/KESovxgfd40PRhQfOIq+kGUZgTOfCxY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Jerome Mohm <jrmmhm.kernel@eldare.de>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.18 542/588] vsock/bpf: fix zero-length, MSG_OOB and MSG_ERRQUEUE reads
Date: Thu, 10 Dec 2026 14:40:14 +0100
Message-ID: <20261210134045.672388564@linuxfoundation.org>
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


