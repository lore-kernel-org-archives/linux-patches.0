Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913369;
	b=IP77jt4HOFVXlnInWNekbYDy6gFkpqWvBzWok3i6rQlu8SvUhH5ahDgR5YxI7kkMf1NI
	 FckNebyqmMsw55t+CSWE/jrv7C4qGzgQraPbdcB5PCAl7+yQMrUAgnwgEvgZjnS5k3mYd
	 B0L49l2Zg4hgoUAExgcnMnlswnK6YaxaKpiA1MjHlhabpHrZjtHq4OWHmE3SDwwdnSmL4
	 RrRonfgyTHKL8T5OXt55ZO6uL5icjiQ5Geh1akgtT7M7Wf1MWwTKVYf6um+4AndGH/WHd
	 C11XIkiexlhZ/tRsZ1pxM4AYlVNmYvpDReBC0czabZUh+ekHAt8x+sa3r0XPiWRyMVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913369;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x2RKtLoGPUrmDRGh7chsk4TKsHIFpPsL+7X0WOFC/n4=;
	b=bc20Kghgg5OtEFJ8urg8zEQvGhm/ud6gdQdcUyXIhdQQ/Kzovz6ntN4HW6rXr7MbDc+A
	 b74Fl1xYfTWZ9i/KttmYZVwnk2Uvr7iuAmagTZIAjKz1+qxD6JTPIIx3Z9ek7CazKTPzG
	 RibnVS3iAV5/QkBck/SgrOpwWHUqIsVr8khg+4LaR2cU77fexfYIzfJlk3PANcyeaXa1U
	 gt6RK8ozuzap0m4Tku9+f6TapyQE01U7/WW/0n1lgRNuKTjMkktU03Q6i0pd4h3LBwG+C
	 WgbddXgu9WMHGIe2u+eiXtohJum/x9ObIqBggXX/QndSOOnrFRd/pNn2JaxTxxpt8jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gDTzHT8C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E3D606A327;
	Thu, 10 Dec 2026 14:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gDTzHT8C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B63061F0092B;
	Thu, 10 Dec 2026 14:36:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913369;
	bh=x2RKtLoGPUrmDRGh7chsk4TKsHIFpPsL+7X0WOFC/n4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gDTzHT8CGQQuEYkgkdlcvW8B9J1f9/lD9l5FVGxvRl07dyZWsszJzZZ6h6a+boiI2
	 e2w8lJ0sZIMBtoEXMNQD/4xYyxV0WytpQ2Vvh4kjXR06wfUPdLPgMhDfvgQV1695FY
	 lg9BBm2/BJf7XqZhIPTtEDekJexkOpUbZZEZ86qk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mark Syms <mark.syms@citrix.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 471/588] xen-netfront: unregister the XDP rxq before destroying its page_pool
Date: Thu, 10 Dec 2026 14:39:03 +0100
Message-ID: <20261210134043.906687541@linuxfoundation.org>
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
 


