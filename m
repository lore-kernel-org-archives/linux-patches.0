Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441968;
	b=ox6cyQVGYFkE8OqtlojJsExB0CwUBtUh9TDB9tFBT6WlgCLQHHjEqPBf+4KyrV6vWUF0
	 8c70EF++q6wsK8hMKOTRn3o1wtgsmErjRAwgzeRVom+tlfloHKQnH/PHq1UcPBLUE5vj1
	 wZSOmxZBLh2q4F5XPC2Tx+NRCgwiBMuz1Onh2cr81pEbgk7m3hi+tepYTM557VE88VOpg
	 iv+tQrPpeWljN6OqbC2705zbVkJ8KGhe2sdciK481J1Brg2cC6mq+c45gvmNay1o8GXEW
	 9GZgrBvdCuEWLX5E4jlg+EF9rv5JjypV5u1IhG/Tol9lCykGv74e1fG0dWPg4rXfrew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441968;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OFshkGVhckOrIjpHHBzEAC/E15PvyLFh5cyu/o8JsYQ=;
	b=5TWHXxrLWyDmP6AEB2a0LqR9BRUJG6AHdrlXtxkABs49WtH0+nUt1DhnEkltvHbcYFGR
	 SMo+xnsnEsJ55UuEzD3s2I+zhk6GxX/Uiuknt43m3+fQE1ooQuua3fFjJW5R8gC4TYPSk
	 YtMen8QPi46fcBKhlLfsOS/bYRkxBgzA/u7lM1ts0bjQlmoFSh2n0Iw3HFnLyeM8EZYqP
	 rQRGtfac4+MJDBE5mhfDYVMli42GlXNBQnFuuhfGdH98WmnuZZRK0WygVHRE8XFaTSjw+
	 DItQwlpmVLzsm+lqLXkLDT8oAlHdEE8X26/e9wXl4pk0m43BYQbAIVQrZF4iHKx5QKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eGKAlH4f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFB3606A31D;
	Wed, 16 Dec 2026 17:26:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eGKAlH4f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED0261F00936;
	Wed, 16 Dec 2026 17:26:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441968;
	bh=OFshkGVhckOrIjpHHBzEAC/E15PvyLFh5cyu/o8JsYQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eGKAlH4fZN0dTZ+LCOxMtrYt84Km3LY/ehFcPLI+m1Jx+5bwkhLkxT3l81O53+jER
	 q0LjRKfjd+Uh/kldXjOHTVc2iC5JBVPKp/dNdkR1pEOip/puXVhDFf+x5tG19tNFXA
	 GWEioTmD0AsJ3OJ4GofuyM1r+9eoZB+JzLq4Jx/A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wentao Liang <vulab@iscas.ac.cn>,
	Martin Schiller <ms@dev.tdt.de>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.12 613/747] net/x25: release the route on a nonblocking connect
Date: Wed, 16 Dec 2026 15:51:23 +0100
Message-ID: <20261216145322.109183497@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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


