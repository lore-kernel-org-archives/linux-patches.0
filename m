Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439443;
	b=PAWPTjm3kaSiCl7OQO0SlOWsrKseMDppi8pJtcFWRau8jOy6nbASxquggdyaCdq7Ibnn
	 hIYRY7B5y5PGtYHMmU4vf+rs1iKonZiELgmoRS7VxZJEBDqHt5ZPpwVGCBG1tEJS+/SUP
	 Qk8Aw5yYlxiNPdV/wySbCCzu6UXiF/I22GONGbVYwUh4JHFElcUhtuc0H5WSZq5PNQgkD
	 W9HIIdnX0FVi5cG/I0MLiG0QaRSU4Jbvn2Ha6Krcu45FkgXK5FyVFxC9s7aP6Unsi0S9K
	 LdcJ4bYH5cwS9yn1rW3HhHzvIZKObfM+uIN8A0Gmv8RDk2MgQC6EURxw/4ngTIep38A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439443;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hxphJNOr6vb+xTXtRKxmv4BaMBGf/aDBydbRe+V7aAI=;
	b=Li1p66kh9zEtTKu6qloWDfLO1xyvM4i5EodVFdeYF46UVNzZU54BPAlpYucohxbgXcqQ
	 2rG7FGa4DSJa1eiynpDShCA5TWMttQOII8AjcpwqNA0Ok6oK5ra6K4IFyLo6404dc7Ioi
	 nZ6jytmEA4hAyftVNE/u4x3+v2oAtVO3bBw/lT+XfuvPoxL7nh1ZoV5JHrTFxJtmx/zoE
	 WyRXhb7YvE9exCCU4szst9OEmuwV2RFKp8Zim7ZZ3pXqDPHYFrZ9wFAxG9vKYqSUgW24T
	 FDh4OO+QSbF7OnIZeoV4/Vsl7bESIVHxzL6i35F+si67JhwA4Pi2zZ+e4CmOYzYJnPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q2IxpHcm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E9F606A31D;
	Wed, 16 Dec 2026 16:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q2IxpHcm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99D571F00936;
	Wed, 16 Dec 2026 16:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439443;
	bh=hxphJNOr6vb+xTXtRKxmv4BaMBGf/aDBydbRe+V7aAI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q2IxpHcmHJpNjMTGAkkuvoIKcKcFolYk3y8dT1OWL5/00fSpLRdYQnWIwUu++NYdE
	 j+VFYjSbEKvwyg/08nsvQh39VZUUmcel0JsUoItcF9MXVmCl0GHtps/1oztSGqGu6j
	 7LYsRMo6YwLCsnQFDU2JwJm1VuNyb0Xsw3FRrLiI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wentao Liang <vulab@iscas.ac.cn>,
	Martin Schiller <ms@dev.tdt.de>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 699/986] net/x25: release the route on a nonblocking connect
Date: Wed, 16 Dec 2026 15:49:18 +0100
Message-ID: <20261216145345.664452895@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Wentao Liang <vulab@iscas.ac.cn>

commit d7125270506fc835861b11c289d2202fea9fc777 upstream.

x25_connect() takes a reference on the route with x25_get_route() and
drops it at out_put_route.  The nonblocking path after
x25_write_internal() jumps straight to out instead, so the reference
is leaked on every nonblocking connect.

That path cannot use out_put_neigh because the neighbour is still
needed by the pending call, but the route is no longer referenced
once the neighbour has been looked up.

Jump to out_put_route so only the route reference is dropped.

The leak is easy to trigger without kernel changes: after a single
nonblocking connect() and deleting the route with SIOCDELRT, kmemleak
reports the route, which was allocated in x25_route_ioctl():

  unreferenced object 0xffff8880008cf940 (size 64):
    comm "x25test", pid 26, jiffies 4294892916
    backtrace (crc 40ba0c57):
      __kmalloc_cache_noprof+0x3c/0x69
      x25_route_ioctl+0xe8/0x1bf
      sock_ioctl+0x2d4/0x35d
      __x64_sys_ioctl+0x56a/0x77c

With this patch, kmemleak reports nothing in the same test.

Fixes: e21dba7a4df4 ("net/x25: fix nonblocking connect")
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
[ms: describe how the leak shows up, drop the Assisted-by tag]
Signed-off-by: Martin Schiller <ms@dev.tdt.de>
Link: https://patch.msgid.link/20261130-x25-route-leak-v2-1-dec62d76bfbc@dev.tdt.de
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/x25/af_x25.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/net/x25/af_x25.c
+++ b/net/x25/af_x25.c
@@ -820,7 +820,7 @@ static int x25_connect(struct socket *so
 	/* Now the loop */
 	rc = -EINPROGRESS;
 	if (sk->sk_state != TCP_ESTABLISHED && (flags & O_NONBLOCK))
-		goto out;
+		goto out_put_route;
 
 	rc = x25_wait_for_connection_establishment(sk);
 	if (rc)


