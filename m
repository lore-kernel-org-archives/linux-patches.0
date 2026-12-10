Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911200;
	b=Iiv3nGUWoleweSqIsSwlxj+r3PrdvKrjKwMS0pc2Zv7Mrs90i6guE91DnVRbFJWso+7z
	 MRMLAQOBA5jBAfHsm5aUDYsigpMjcrtvuAye5FcpR9+Q4r3twiEojKtT51FBFZh4+0LTa
	 slh97RdWq/xdoig8i6X8+Ky7eNPXkiDRKK5rb2saJ4A76LmWalVTdIPYKOEvRMU+UH6mx
	 dSLegjyewYgr6xAkdLjSo/inUuewTgJ2/TJKFD81j5hYmU6emRCRzTQfdeLXt7LA5D2Po
	 YQw3bSfhWhToAgJjqq4ZshAPvFiZQC1gph8yM5MduL0I87Yu4tZCBIXKinA+y4VINtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911200;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CFL1F1glrGR+bQWoxs37Wcr7QzIIxBSbzpf72aplDzY=;
	b=uvKxZypwrRGfoY+a1ekyhMQs9dqcvXa1VXbkkM0gf+K+wlpbvHdaxv9JRL8QZJMNhZqg
	 o3ytPVAESewBUD3h+tFvupATx2V3SgXqGgw4Nu0/+cH2a6aYJXuRA6TDAl8E1AbMrGzGD
	 xhTfPXFqo4jp5br/ZyuWJORPG6E1yLHlsST7qTw1jXFOtV64UtUMm/z6RadQSt4Chz5l8
	 5cpZ7KEZTCrHyREHoLGNlK0X6eOWnnL+uGPKsSU9gANhCvC5UmCGyJYuObCcr79vEoHJn
	 jll9MTdu8U/O0JeXMkVlibXAryWFZu9Exls6RSxc57GjL9qGwYrxkndzlxE4DjSI7gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CUJy0l1+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E253606A6A6;
	Thu, 10 Dec 2026 13:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CUJy0l1+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38E481F00A1D;
	Thu, 10 Dec 2026 13:59:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911199;
	bh=CFL1F1glrGR+bQWoxs37Wcr7QzIIxBSbzpf72aplDzY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CUJy0l1+IobozttpEkyD++ZpUCcgPf91mAOTsUBWC4rrgb5J160GjsVAUtqOcgFTq
	 O5wjD9HDBC9mK5xsOx5n124DM78dSzLzfQjrlFEAdf1hBiUV+QOPGJmZlGNFQirYSD
	 XlnEOteHXur+K6Hh83horaHQIgS4UwDUXmAol4Iw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mark Syms <mark.syms@citrix.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 383/509] xen-netfront: unregister the XDP rxq before destroying its page_pool
Date: Thu, 10 Dec 2026 14:38:50 +0100
Message-ID: <20261210134033.510467189@linuxfoundation.org>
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

From: Mark Syms <mark.syms@citrix.com>

commit 98a283a1f3d66342eea6d766a836eaf23694e0a0 upstream.

Each receive queue registers its page_pool as the XDP memory model,
which takes a second reference on the pool. On disconnect,
xennet_disconnect_backend() calls page_pool_destroy() but never
unregisters the rxq, so the pool's user count never reaches zero and
the pool is never released, together with the receive buffers that
xennet_release_rx_bufs() has just recycled into it. Every
suspend/resume or backend reconnect therefore leaks one pool per
receive queue. The pool never begins shutdown, so the page_pool stall
warning does not fire and the leak is silent.

Unregister the rxq before destroying the pool, and clear the pointer
so that a second disconnect without a reconnect is harmless.

The leak was observed in CI testing: in XenServer suspend/resume
stress runs, HVM guests lost available memory on every cycle until
they stalled. Over 100 suspend/resume cycles the loss scaled with the
number of VIFs, on Debian 12 (6.1.0-50) and Ubuntu 26.04 (7.0.0-30)
guests alike; the missing unregister was then found by code
inspection. Reproducing it needs no kernel modification: suspend and
resume a guest repeatedly and compare MemAvailable.

Tested on Debian 12 HVM guests on XenServer 9 (Xen 4.21, AMD EPYC),
running two builds of the same 6.1.192 source with and without this
patch. Over 100 suspend/resume cycles the unpatched kernel lost
1107 KiB per cycle with one VIF and 2279 KiB with two; the patched
kernel lost 51 and 42 KiB. On current mainline the patch builds
without warnings at W=1 but was not boot-tested, and kernel selftests
were not run.

An AI coding assistant (Claude Code) was used to locate the cause,
write the fix and draft this changelog.

Fixes: 6c5aa6fc4def ("xen networking: add basic XDP support for xen-netfront")
Cc: stable@vger.kernel.org
Signed-off-by: Mark Syms <mark.syms@citrix.com>
Link: https://patch.msgid.link/20261124091806.2736453-1-mark.syms@citrix.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/xen-netfront.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/net/xen-netfront.c
+++ b/drivers/net/xen-netfront.c
@@ -1860,7 +1860,10 @@ static void xennet_disconnect_backend(st
 		queue->tx.sring = NULL;
 		queue->rx.sring = NULL;
 
+		if (xdp_rxq_info_is_reg(&queue->xdp_rxq))
+			xdp_rxq_info_unreg(&queue->xdp_rxq);
 		page_pool_destroy(queue->page_pool);
+		queue->page_pool = NULL;
 	}
 }
 


