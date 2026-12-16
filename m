Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442615;
	b=TT/nvYmbWKjD/bK7v16hjFPLPiM7V0FP3OZCVyJssscRLobhwZy5gZ6MqI9P5Dom1SQM
	 k6BTcuRukYJDQaeNtlRiBWBD1P7bvWA1sMW5VJdXhaFO1fBKkscwXKKUaaecoMSojKwhc
	 Dlup/OSH+nbAuIz3W6iDLb7H9z4TxpoJ6Ae87RCbSf5ke+dyIqcxNQnMCe+46RZ18FYFw
	 JpRcfSqNuGyNHT+pmYU0/WXFJt+Rhx95xKJ1ZdwIHWapXwQnOvHcLMTvV6HZjo+qRPA/b
	 q82K7PeKwwMKa48+dz6y+rFw3z1nJrLEPJPKDYC4Xc4YSGDXSyNx3J1EVSe+jRWDidw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442615;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uJzjVYSB7LoIDNQ+EdgcK/8Ay7nQx2bdzV6bRoAA6uk=;
	b=wa5qAbBhCc8r58qcIwIEJsbpY8fPBr2NzWm+It9ThkLkDO2HVJsdeAX0MnhS3avfrsSg
	 a+OOdM88yh7q/wSE0U2t0nfpqKGAAwK1CRe9/IZK3R1Es4m9sF5+Nz/94fKOshCznkVUW
	 cvZrdtxAt/5j6iLa2441gPvgMc9kl5ssOMWtFDTr8KXosKK65adQE2qog+kq9EoP5wlrt
	 WkNsgsSBzFFjNVKuQ1DwZOChP4ZYXmQ0xS6N1vn/A+9lbUjm1dQs8ttsbcBN8LZ4nejOn
	 p0T3zXH6e4HOnXBYwrwY/isl+Eu2CPQIl1nhMC7tUqPhz4jaFd3zyIlfzvKXMt+RJ5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="cED/7F9z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA769606A31D;
	Wed, 16 Dec 2026 17:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cED/7F9z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30C2A1F00936;
	Wed, 16 Dec 2026 17:36:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442615;
	bh=uJzjVYSB7LoIDNQ+EdgcK/8Ay7nQx2bdzV6bRoAA6uk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cED/7F9zbXRrvZL1Vhn8rBa+hqUxGls7KRc+mKOkX71PpP/gherePMO8TwCJzJ1tj
	 PvkBK7NDVvdCEUMYekDbZ/Ol9ivKuXf7ICV6K8SlGGHUiRWAdg+fbjC07RhTJTDv+z
	 HsQ5EIObQQ4gUUNAOc3ywT6DvUn1KiHqlbEzieHw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+b3f058b8e3b0d80d5bfb@syzkaller.appspotmail.com,
	Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>,
	Allison Henderson <achender@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 099/631] rds: free zerocopy cookies when the socket is destroyed
Date: Wed, 16 Dec 2026 15:44:35 +0100
Message-ID: <20261216145256.719439213@linuxfoundation.org>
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
index 942ee11c67a9f..82577773766d8 100644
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



