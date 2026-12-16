Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443851;
	b=DJuCuwsBo/aGbSU4Cb9S1yMRnvNZZhh8pyjaW1xddNxhvJaaFXws9ZjLOQ11QA7NU9sQ
	 DWsUjguygprCVt3uUtk+67a92WvQnXW4v2EBdYFSFipV0Fvac/2zvAA4prdrC1dWx1Eii
	 fIcINsg3ArIXg94SwK6sRmGqklHTxxOYu9n6BYpmFKbFGqNHQwRTW9rkoF5GzCCdYctqs
	 NoQKickXLhPbLOCych1LhJNCanqdcIGDqdMu8uEBo/CZotxhRu/jWpMuzO2tDMDGK3Gi+
	 uioAtHE56uVSoQrqZQ/jkOQVcJtP6OjRK+jgDaIAhitl0J7ApniL+HHX4V11tJgSloQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443851;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LJEQWVaPQMRpxJs5AD03EOR569NaBQV5lmZMo24Dt0g=;
	b=G34z1TPyDGXhMgHolV0vfHT3YXkbn3FcXNYiKT7vTcq2rHG0E/opCU8bowyvmkeAi52X
	 B0P/kn9vpTXjZcRfrEDtagDHoz8SRjGEh7T0cvjBxWQzDzytUKnt7G/VN4MWsYF6POQGA
	 bKhbzvU2+8UyG+3IujA3i7nyD5jfn4wADUI/28fulIi7+uIGJZOI7dfDE4UcxBOyn1J/i
	 XGW1//r45dLdyYo0J3uTkIHQlRvq1yD2pnlCzJeVoC3BCocIsL82hUE9ubPmpe0uHn7Tz
	 yHzoQqA+GOXN8ITMdS7B4ekT6gPhsWAA90Bwm9MFh7FhLtmWBpXYKq3lhRZJW1vNB8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SsMRUDnw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D1DE606A321;
	Wed, 16 Dec 2026 17:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SsMRUDnw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 800AA1F01562;
	Wed, 16 Dec 2026 17:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443851;
	bh=LJEQWVaPQMRpxJs5AD03EOR569NaBQV5lmZMo24Dt0g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SsMRUDnwFkrEO+mtAeMsg2amLnWeJQg5B4HrCd5bJ6h7xicXZsgUmIBHdKivmXTX3
	 lm85XddGQF5zfu/8oMo3gYXXJesiN9AW9Ge9GI8ohLyyykfKNvY2w3P9RrFElKUfQs
	 qJUDwMF0msgsro3jztTVybLPvGW7/A7MOTWnI2vQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wentao Liang <vulab@iscas.ac.cn>,
	Martin Schiller <ms@dev.tdt.de>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.6 526/631] net/x25: release the route on a nonblocking connect
Date: Wed, 16 Dec 2026 15:51:42 +0100
Message-ID: <20261216145308.187164918@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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


