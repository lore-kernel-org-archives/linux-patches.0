Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910511;
	b=3u4wCCGCVbskDTyQf/L0m9W40HSxYzYmtKT1r5phm5FfQ0HzWl1lXr2UnnSzOQDWcRx6
	 mWZOZHgvaFrGsKr8CSKnlDVpYcAfLsqxgm2uLLT67h/Foulr1EOzBbMjhDdy/je4uCMIp
	 J45oc7lF4pt05X/Nh/sgFbVLOyPMlEWK616jIEAob8LAnEoOXa+pZfGj9N2IlwLdIzyM5
	 jMo4hP1jImsdUZGIdHZw12/1juWJ40nFoKdOEBFDhrxopd+J6zDee9VsFX5Emw27JD+vp
	 rM/UQ0wKH8qUwMpq9zHm16MZwTTFVScRZtWodeW8t5pdYtCKU0/DRNOua+jRMgA6GVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910511;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BL5D0/WZj458TeySRRvwYKCKYmYadIX33pN5AAYyjoY=;
	b=W2oiUo0pb2eYkokXjAppoCBAi2Wumf3uH0l2c67STmsfjL3NKfAj/i/OOTd5W5VaVVHL
	 1SzgdN/BrKUGVeQtRvYFSItUt0JM/wG55CJS1t9UMXhfAXUTKovYiBP/0X+566bBgZ/PW
	 bC0Ag10E3+zehK72/xqS0gdj1Os9uHYHRl/t/jCJdd6ojdT+Rt5A8Klf98EXNq7TFSwKZ
	 Xy4wo1NIk6d809mUD/SPXa4Ys1fvVHAkL8h0MJY7DfZEJZ1bCsDr4SIdjb4wAOxDXgMIp
	 SdSEgGw7S0ZRi5sdhaHxzCfQeM0xsfIC/2sT95ws2Veb8FKS+qX5hKfQRJAv1NFYasg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="wcG/CnLz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38DD606A327;
	Thu, 10 Dec 2026 13:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wcG/CnLz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38BCF1F00A10;
	Thu, 10 Dec 2026 13:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910510;
	bh=BL5D0/WZj458TeySRRvwYKCKYmYadIX33pN5AAYyjoY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wcG/CnLzZbW/9ZXrxPMXvZF6/ZBO9zd9L78qIzHSZ8im5debXG4DSj13C6/klrZu0
	 0vvhhkP+Q7abuOQElxV84SRIK9qI9agmvqYuXRXlj5DYQzm21DyGVa0Adm+jYziHwo
	 ph4VTIJPEuQgh+cUgckeKBC90TTgMueSAh1M3SDo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sergio Lopez <slp@redhat.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>
Subject: [PATCH 7.3 138/509] vsock/vmci: reject datagram binds in local network namespaces
Date: Thu, 10 Dec 2026 14:34:45 +0100
Message-ID: <20261210134027.027332278@linuxfoundation.org>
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

From: Sergio Lopez <slp@redhat.com>

commit 00f445721c7f0e48aaff9813cfe1c065c6eb3b71 upstream.

VMCI already rejects datagram sends from local network namespaces, but a
datagram bind still creates a receive handle in VMCI's global port space.
A VMCI sender outside the namespace can therefore deliver to the local
socket. Its handle also prevents a global-namespace socket from binding
the same port.

Reject VMCI datagram binds in local namespaces. No namespace-local
datagram transport exists, so EOPNOTSUPP reflects the available receive
paths. The receive callback also rejects any local-mode socket as a
defensive check.

In a KASAN/lockdep QEMU guest, a reproducer observed cross-namespace
delivery and the global port collision before the fix. After the fix,
local bind returns EOPNOTSUPP, the global bind succeeds, and a global
VMCI datagram still reaches the global socket.

Fixes: eafb64f40ca4 ("vsock: add netns to vsock core")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/sashiko-outbox-212907@kernel.org/
Signed-off-by: Sergio Lopez <slp@redhat.com>
Acked-by: Bobby Eshleman <bobbyeshleman@meta.com>
Signed-off-by: Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/vmw_vsock/vmci_transport.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/vmw_vsock/vmci_transport.c b/net/vmw_vsock/vmci_transport.c
index 1f186e8f8364..282131544c42 100644
--- a/net/vmw_vsock/vmci_transport.c
+++ b/net/vmw_vsock/vmci_transport.c
@@ -627,6 +627,8 @@ static int vmci_transport_recv_dgram_cb(void *data, struct vmci_datagram *dg)
 	 * outside of the create and destruct socket functions.
 	 */
 	vsk = vsock_sk(sk);
+	if (!vsock_net_mode_global(vsk))
+		return VMCI_ERROR_NO_ACCESS;
 	if (!vmci_transport_allow_dgram(vsk, dg->src.context))
 		return VMCI_ERROR_NO_ACCESS;
 
@@ -1697,6 +1699,10 @@ static int vmci_transport_dgram_bind(struct vsock_sock *vsk,
 	u32 flags;
 	int err;
 
+	/* VMCI handles are global and cannot serve local namespaces. */
+	if (!vsock_net_mode_global(vsk))
+		return -EOPNOTSUPP;
+
 	/* VMCI will select a resource ID for us if we provide
 	 * VMCI_INVALID_ID.
 	 */
-- 
2.56.1



