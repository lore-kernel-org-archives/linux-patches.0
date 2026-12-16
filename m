Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445445;
	b=OHDah3btr2U9Xwhz5IPqZdSgZa/gJaLkypNfFyhaDgzNoMieFdrm6Ba+HkUk0YJcgK68
	 5dJGLFxij7DyBann1bfDaPxzVkmWvsnqbKgZWlTyXnrpaaZHIKPJn6SuGVbviHmpmEp7p
	 tXzuvdlumk2GRj7yL3+guoYVkamrDoQAKbFRd0TjqcM8DMhyyArGNHgbrOIf9tylvTQe/
	 ASU1cSR8zpn/pIpkb5T66VF++5m9gJEhFHDeItGuFALapY+zpqTSUPklWZtp29Mf8nUBU
	 L5hzhNW+LR6+hnO73o+IMej+J+r31YG8UA6xAeL1UhYuu+js0IbY6gxw+8cnsRgxT3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445445;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QlFx7jOHb+mN3CYdg8fU1nazvGIbF4/f4hFwoeHa7FY=;
	b=mGGpbCUxrlimFZBowQJ+EciMWlWkswLex6EeKg3/SS+4W1bhLWL/EKxt9Hoa6QZN/XfP
	 QvJZDHgh8JGQLozjCxKGJI+FbsqwATJ+HPBxlBH+1qT0NqkCq/jXu+KhfFKySa3i1vSpP
	 hY4U9NAxQViIbTL8ATcpLIvcOoJW9HHWmsAzstcHoWDhXTRlvo1gCLeDWvidE3XEmqTRk
	 Pod508BXzBB3o5KUcUeo/6/6Np2r66OuaMf15buicT5ixnDjkoqddL5Tyvdg4Na1Fl05v
	 kMcVhUXnUL0MDWQliGfAo8BYnkFsh3qkvn2/7XjbqQq7/XRdOwx27ibp+y0Ya/P6KUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X0dPFEdN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2192606A31D;
	Wed, 16 Dec 2026 18:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X0dPFEdN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F40E1F00936;
	Wed, 16 Dec 2026 18:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445444;
	bh=QlFx7jOHb+mN3CYdg8fU1nazvGIbF4/f4hFwoeHa7FY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X0dPFEdNKqvWCSJuk5/tZF+/uNRuOydb87gXrpOVxlshpU+B7t2q/pufgvrobidOH
	 ejw1gkxFqXz29Cs2zfluZOjUw0q49z2JHwy34EJC/hU9DzrVy0vXTDsD/tjjqlZXqe
	 NZtpoZ15B8g0EXaHZhjTrpX+PYGUebXDJw4m6wyM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wentao Liang <vulab@iscas.ac.cn>,
	Martin Schiller <ms@dev.tdt.de>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.1 464/540] net/x25: release the route on a nonblocking connect
Date: Wed, 16 Dec 2026 15:52:01 +0100
Message-ID: <20261216145259.091726828@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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


