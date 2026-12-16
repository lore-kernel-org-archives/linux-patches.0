Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435806;
	b=PCUqL/5OkcjvfttT4LYKur1AxuFLoFvkLloN4POIaapts2G94nPLZnsGJP8MPZpOQCno
	 quckraMqOHFcyorVurK8B2OMG6f7wqWIn6W37m6pq8qMw3KOCWM4qC+HLUf5/MCuefG6l
	 BHtIXa88HoHxcaksTQDovTiUymWA026eQ7v8SqeM1lxZLaPdboyGeZ89PbuRh3Sn7/dG3
	 8V4C3XGXnIebe8Esf1MJzuHKgOe3MAihuwn1JzbsGqSKF+tyrh77J7MLxTKnCUIoPn6EJ
	 3Pw0uBywCtPgkkkuuM9Mzy+UZ5YkAsi+df84+Fo5YQIIay4Gc1tMtfylYo0icsLsCgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435806;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z1A5oR7sLxQv9EWI4a9pqHsawzFiXajYezFii+N09c0=;
	b=Ekwppx3C4jLz4idx4Dp5JvdLMNCXgY1U6JARGDHWWDdUtn4U6qIAWzrFWLLXe0USeC/Y
	 +ACCeOvdRkXkFIvryLOt+sRsoMD209j00uylw+/32LYNdw53ISCU36h09NW5Cx60TdoJm
	 ZK0PSqhZ4RUDMy58GDioHm9mK3Kwtd8HjOVv/o0TrDw6vKnpGvH4FCCH+yQTeDC3dNfdV
	 2Xg9M4O341LRf5vs1WpDasAy9+MNwWiRBOwHLp1e3dmd1uYWF7eAfzyMx6m5Pwac+iykb
	 rbkLfaRYZO89/emMQGLBdPQfiZEm1DMEkFQe7okxtl5qTrNMCPRZ+FnQG1KVB0SXzTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oXujbkvN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F67606A320;
	Wed, 16 Dec 2026 15:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oXujbkvN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D88121F00936;
	Wed, 16 Dec 2026 15:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435806;
	bh=z1A5oR7sLxQv9EWI4a9pqHsawzFiXajYezFii+N09c0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oXujbkvNF5418yb6+junbVmo3agsM+dI2MMuo8GyRRkkGed8ihcXS+O1mPVOlzKj2
	 GUh7yeAl5PFvSOe4ECmcqfNXlX8xmahiGPUyz3dPwqlfbS5n+8TSH616APCsw1btuQ
	 j5FytrZWDO89Qx+3T4+11E5pfSUq1AMZuepsBDzE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wentao Liang <vulab@iscas.ac.cn>,
	Martin Schiller <ms@dev.tdt.de>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 0831/1124] net/x25: release the route on a nonblocking connect
Date: Wed, 16 Dec 2026 15:49:32 +0100
Message-ID: <20261216145403.648978588@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -816,7 +816,7 @@ static int x25_connect(struct socket *so
 	/* Now the loop */
 	rc = -EINPROGRESS;
 	if (sk->sk_state != TCP_ESTABLISHED && (flags & O_NONBLOCK))
-		goto out;
+		goto out_put_route;
 
 	rc = x25_wait_for_connection_establishment(sk);
 	if (rc)


