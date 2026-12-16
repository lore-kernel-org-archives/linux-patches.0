Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444403;
	b=Awv91rLeoQP79MWXkbSdRU2Uze6trDzYgYjtJkXk73btIKv3J2GP1hq+Ok8TjT/bpIn/
	 lCvTE02Vx46YS09KWFFIMnSuW58BxdriSxcmaxoh6gFnBqmx29gbwjtBrpvye2gdOYdvr
	 U/Wh+XNoLxjXkYgZLSz8CPxKoCUsL6H5y2iup2OmCg1+bAKJfI1PN0bHaiDMPAAT471ZB
	 h3G3vaPZfIaEyQ14ROSSztLsBtwWL54LCi9KC6y7eLGa3LggrHEmTxaCLcJ/4Hyob+Kx2
	 xjDYAgQ5tjTLpXAf9KyW1F5FqUcCd7hs7cAEQf9xRiuUDH2ybTF25vsQZ5ZgEr2ffwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444403;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3bk9Lw6UjMpdO9ngc4Uv+UMX4MbthMq5WVcm1tiPfhg=;
	b=auP13XZtI0hlRUTscHPJwMQ+7pL2+nSFxfhK7SWCBqK7RNrG0EfTsN3Zc2r8gb1TMpib
	 Q4IEp8VH+SQy328zAFz0f6Hjxw+y8AmdyDijXGnbl16xO2LG9dj7CJyQoXV/jBQzaG1rb
	 98a3Yln6Xr5xbJIMwzfGIKiy/XsLEjyx3+xeeMu7Qd2ZV+ZIH0xk6UAjR2cB5QZPkuBFH
	 wIFQLQnzZSdjMSdz0N7Wx7ReE2cqKorKdPfgTKvXJHnX705JSpacuGnavKlTeimM6i30/
	 tHwvnrGtDVLCVUBWhYwdGwJILVpwDKFw/H3yhuNkR+pZZ57I+3zNYqpQ0H1kCE7hiSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gagwIkVI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A2F606A693;
	Wed, 16 Dec 2026 18:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gagwIkVI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B66991F00936;
	Wed, 16 Dec 2026 18:06:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444403;
	bh=3bk9Lw6UjMpdO9ngc4Uv+UMX4MbthMq5WVcm1tiPfhg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gagwIkVIM0ShWNKiQbbziM9UWFf86AOrR9rYGI1fbbnf6J+dKqpt13+QhqYHeKZCh
	 J2G5tKHsppTqg9zMQpAgGFqyF94ys3wAEE6Ru3Y1WMbkm7eArjEXR5NKKeO+t+Wsxg
	 i/JLAMJ23GZp51DqHLtL6jBwvaWDHV9CW34yfnik=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+b3f058b8e3b0d80d5bfb@syzkaller.appspotmail.com,
	Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>,
	Allison Henderson <achender@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 097/540] rds: free zerocopy cookies when the socket is destroyed
Date: Wed, 16 Dec 2026 15:45:54 +0100
Message-ID: <20261216145248.761114681@linuxfoundation.org>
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

From: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>

[ Upstream commit 43435bd91b77c5c5716a9e30c04a3d1a3734d2ca ]

rds_release() frees the zerocopy completion cookies still queued on the
socket, but more can be queued after that. A cookie is only queued when
the last reference to its message is dropped, and rds_send_drop_to()
does not wait for references held elsewhere:

 - over loopback, the receiver's queue holds the message itself, so it
   outlives the sender if the sender closes first;

 - rds_send_xmit() holds a reference to the message it is sending, and
   may be running in a worker or in another socket's sendmsg().

rds_message_purge() then adds the cookie to the closed socket and drops
the message's socket reference. Nothing empties the queue again before
the socket is freed, so the cookie is leaked:

  unreferenced object 0xffff88812a3e1880 (size 64):
    backtrace:
      __kmalloc_cache_noprof
      rds_message_copy_from_user
      rds_sendmsg

Free the cookies in rds_sock_destruct() instead. Each queued message
holds a socket reference until its cookie has been queued, so none can
be added after that. The purge doesn't sleep, so it is safe in the RCU
callback that destroys bound sockets.

Fixes: 401910db4cd4 ("rds: deliver zerocopy completion notification with data")
Reported-by: syzbot+b3f058b8e3b0d80d5bfb@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=b3f058b8e3b0d80d5bfb
Signed-off-by: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
Reviewed-by: Allison Henderson <achender@kernel.org>
Link: https://patch.msgid.link/20261130145025.123903-1-ngocthang2710.1999@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/rds/af_rds.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/rds/af_rds.c b/net/rds/af_rds.c
index fdb153e61bdb5..1b1521f52d754 100644
--- a/net/rds/af_rds.c
+++ b/net/rds/af_rds.c
@@ -77,7 +77,6 @@ static int rds_release(struct socket *sock)
 	rds_send_drop_to(rs, NULL);
 	rds_rdma_drop_keys(rs);
 	rds_notify_queue_get(rs, NULL);
-	rds_notify_msg_zcopy_purge(&rs->rs_zcookie_queue);
 
 	spin_lock_bh(&rds_sock_lock);
 	list_del_init(&rs->rs_item);
@@ -669,6 +668,9 @@ static void rds_sock_destruct(struct sock *sk)
 
 	WARN_ON((&rs->rs_item != rs->rs_item.next ||
 		 &rs->rs_item != rs->rs_item.prev));
+
+	/* Messages hold a sock ref until they have queued their cookie. */
+	rds_notify_msg_zcopy_purge(&rs->rs_zcookie_queue);
 }
 
 static int __rds_create(struct socket *sock, struct sock *sk, int protocol)
-- 
2.53.0



