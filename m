Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918037;
	b=aM7b9IJPdhkw/6THpg7URo6BCr36z9bXepy2gjbWyKklczKSOuZs3dJM2mSJF5qRdY1O
	 y6d6ucJhdL5DcqGa0/k4CMmIF9QjP1z0uERGoBLtiX1av+s2sAuN0TbKTTmrbXdCk24+S
	 Q5GN496FSzhy1p42vwqtc/r2JTMaj8FpdBD91e+xxRs9uOe9bQcB9WZ0wO+gagm4sbO1z
	 etMnKYxi8dVLBN10VpBr+UFEXXnK7mfQ4RMom9VbOSCNIjvdF4fV5/OBxuj13dusOknNN
	 rANa7N7ucyZlkBNtnAXfA64Uv1lYKwiSlfCGVtHnDrPmbQvmin5Tio/zlcN2e97BwOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gIXPtJ6RqNxD2UmGAtVZ0sBEFfYFk+lHIxFJk0jVmGg=;
	b=vrQqVjDrrSHVHm9q636LJNPC1u/rrECu7p6eGrvDiUM6yins6r7whzWvKKcfzfvK51c5
	 UTzu8PNo7Rc/U47XwTwcFHi5ZsXLHr10GS8GOPKkG/W5iKfFmF+cAUe1cRUK3imPc/0kk
	 dtZEuQrtYAXpo32TLsk9EgP1XiAzzAKe3IYUHpTta5APhZeGSoNsk3RFSvUISEYKOzU9p
	 rR12VMR9s63e5tBpBuxiCwgg+eAd8DsYpWpfMGhw31qZCmI/0oLDTwVUiHJLTomB14CWi
	 BhH1tRuyNs+ZKH7u7irkXjEEn8nePISj/m4z/F9ZPpgM0XiZFbMgHQVzHQNhMODlhcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="n/Js0Urh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06114606A31D;
	Thu, 10 Dec 2026 15:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n/Js0Urh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2220E1F00A14;
	Thu, 10 Dec 2026 15:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796918036;
	bh=gIXPtJ6RqNxD2UmGAtVZ0sBEFfYFk+lHIxFJk0jVmGg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n/Js0Urh7cGvG0MXKRsdi4CHaZ2Xa9Je8RBbKfavpR8VKEeCULa/cN1bRqszBjdIB
	 SXS245TvY/ZcwO9+FhasGrcXb6BmnfXJHr9ng9hPNFfdXQrFWZi6D/wxcWTzkVq+GT
	 b3DXJfxox06QEtnOEMGKrUucNa7GyB9CQs0HnLeQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mark Syms <mark.syms@citrix.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.1 403/443] xen-netfront: unregister the XDP rxq before destroying its page_pool
Date: Thu, 10 Dec 2026 14:40:06 +0100
Message-ID: <20261210134030.778394933@linuxfoundation.org>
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
@@ -1857,7 +1857,10 @@ static void xennet_disconnect_backend(st
 		queue->tx.sring = NULL;
 		queue->rx.sring = NULL;
 
+		if (xdp_rxq_info_is_reg(&queue->xdp_rxq))
+			xdp_rxq_info_unreg(&queue->xdp_rxq);
 		page_pool_destroy(queue->page_pool);
+		queue->page_pool = NULL;
 	}
 }
 


