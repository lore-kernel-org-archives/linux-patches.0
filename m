Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436898;
	b=wzlfh8GZ3iLHErCSS/zA4+0JGQNpJgJg0SDxWmjpsk6Bx5hcAyeuhdlLZVUpWp4hVdG5
	 sjNlAtpX1xW/b+UQax3JasdfWTHZoRplWmYXZqtkQ8fZ7Wft4vXZ4l5yWdqBIMU3BsxH5
	 K2O4D2SbrnzCeRDKlu/ccPEWSBF3kbpHYSkPUwLHLx3jRAP3nb2HjCmqg3meO/a1SB/bH
	 +4M0UZ97LEEvdtRmmseaDxBLl+TiTsCY6/mSYwQxF+vexAXIDMBzUj6L71LcgcWLs18Eo
	 o+rKZ00/M5C4IF3f4N+GW3xf/GrybtdhYa8dfFbLgzIWVeCD/Uvyf5vE/DxOBdEdZBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436898;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lWPRBQCLQsKpjQstCdjq4ChSg3cyitLDl2sciy8cuNk=;
	b=aPV/KO3PXEHySFyjK0ibwr4BgVschMPnSr8mwgdMrF9Q4ut9UwKNtm8tBvmqnC+3VWmG
	 7AaipuBPiUBD6FZunGADpLPXBpO4o1egZH4Ch+gGtqNTb1rtA0OKcyiBmoI3RktRq1Gy9
	 Z6bjTkBJsZmvVYhO1DjKs0UvqlHrSgyX6KZc4CgmOwyv0F1xweH79we7DwaCB07VBzVZ/
	 DOrpXI1L0kUb9xIot99lmSM4nmKcybGq/SxstQVK1ZH3joJMcZ/49gX+93N88EWlWsjh/
	 GXnnTbhSW9JIxHAtNOLqWF3N4NBfKDlYDVNos4RIHb3YCybd0c2toKDpvHOZR/2KsBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=av7le2MU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED44606A324;
	Wed, 16 Dec 2026 16:01:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=av7le2MU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A84061F00936;
	Wed, 16 Dec 2026 16:01:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436898;
	bh=lWPRBQCLQsKpjQstCdjq4ChSg3cyitLDl2sciy8cuNk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=av7le2MUKuwdeR/tyCa6CB2uxYtaVXMP0f/n//dJLdb+x0vTe1CRKBngwcjuEyqTD
	 aaHFYx8xk0VuvbAeEvkt/+4E+cYuHd31HLkrhDsuAPubiBQM+fIo1o/h2SleesL7JS
	 tRrSjdSsPflf2klKo7/sc1UZwZPna7WQOrUHaIQI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+b3f058b8e3b0d80d5bfb@syzkaller.appspotmail.com,
	Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>,
	Allison Henderson <achender@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 096/986] rds: free zerocopy cookies when the socket is destroyed
Date: Wed, 16 Dec 2026 15:39:15 +0100
Message-ID: <20261216145331.944752949@linuxfoundation.org>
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
index 1412cd329d301..ee7d52c05bb22 100644
--- a/net/rds/af_rds.c
+++ b/net/rds/af_rds.c
@@ -77,7 +77,6 @@ static int rds_release(struct socket *sock)
 	rds_send_drop_to(rs, NULL);
 	rds_rdma_drop_keys(rs);
 	rds_notify_queue_get(rs, NULL);
-	rds_notify_msg_zcopy_purge(&rs->rs_zcookie_queue);
 
 	spin_lock_bh(&rds_sock_lock);
 	list_del_init(&rs->rs_item);
@@ -668,6 +667,9 @@ static void rds_sock_destruct(struct sock *sk)
 
 	WARN_ON((&rs->rs_item != rs->rs_item.next ||
 		 &rs->rs_item != rs->rs_item.prev));
+
+	/* Messages hold a sock ref until they have queued their cookie. */
+	rds_notify_msg_zcopy_purge(&rs->rs_zcookie_queue);
 }
 
 static int __rds_create(struct socket *sock, struct sock *sk, int protocol)
-- 
2.53.0



