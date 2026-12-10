Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914519;
	b=jmijIxphXp9tfctgkfps3sOIw+BXDS4xkDvokK3+3yd84IkYx0LHgQTshvvFgBH25PBb
	 d6YHVz660Lu1qa3jHmHbIBY8IQKFgLP5IRizRSis4wom83znXKZ3/jvXOOMaaUdPm4M8u
	 0QXhRdgAfB09J1lNGSkF91aezU0x4CME2mpAhM4Nk0Mo2BP98On+uZBb34Bc65NPNmiE/
	 Sjc7hD5qGK8QdYu6voQ3s6xh2gaQ246NsOgUulh4o7YOElFN7C7wOaYBfcXuPinVIAajc
	 BE7yQlG6XSrMJujYIlSCFqMNPeUJRmwhkr+//vP2j4g1VJatSzRSnsQBto3AkbrE5lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914519;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VQ1lfw+2M1NSz50TWpNGjQUEUiuqYcxXLJ4XSsbhiD4=;
	b=47/Ri72K6rVossAN6UKUUKWyK9NgcSlSubE6zxXXkxkJuULfeZG5vNREL4TRRO3Bi12n
	 co8wFbWkkCEWCgNyYYXHtyHTHMmYONmmi6TCj/RRMea6MXJug9dMqSG8ZFnSU2WYGWI9i
	 qt/1zRHhZwFWx44yjWgYkhjt4HV/hC0pgVIl6W4GEAXexSp5TwHUOzfflBq321Mx1P2Bv
	 Q7Bl1hlaEeX+K2iETbVbwne0mSD8GdtwWoCvLMXQIIENZt2nia8Glw9tO5VNYsVGCs9Mb
	 KcMM5xSUHNF3cjUx6BkDv7JeXxFNOn1lzNDUWWhLMx+jbfvu6zTXtvde5BIaQ2mM0hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Nq3GABYK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9320606A31D;
	Thu, 10 Dec 2026 14:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Nq3GABYK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44D151F0092B;
	Thu, 10 Dec 2026 14:55:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914518;
	bh=VQ1lfw+2M1NSz50TWpNGjQUEUiuqYcxXLJ4XSsbhiD4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nq3GABYKs/+0kuqrazdRwOQfIkYzj0IvcCus9OXewNZk9O/Hec5fztD60XopWX/hZ
	 KmUuchVWiVSy+am2CNMzz1aF9oJwj25WW2IwR6atbfPeFSb11CWbdK9qPBBmPqaJNT
	 IVRDXxNzkJrIBkgxmkvNgGWV1lT5ORPfSiy/h+vc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 295/592] tcp: fix spurious RST when SYN_RECV race is lost
Date: Thu, 10 Dec 2026 14:36:06 +0100
Message-ID: <20261210134039.922356282@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Jiayuan Chen <jiayuan.chen@linux.dev>

[ Upstream commit 7e11cfaed2bd4eb2784b2ac43a9d054db64e9bdb ]

When the last ACK of 3WHS and the first data packet are processed on
different cpus, both can find the same req. The winner creates the
child and adds it to the accept queue. If this makes the accept queue
full, syn_recv_sock() fails for the loser and tcp_check_req() sends a
RST when tcp_abort_on_overflow is set. Only after that it finds the
req was stolen, and the packet is fed to the child.

The client gets a RST for a connection the server has accepted, and
the server application can even read the data.

Drop the req first, and do not send the RST if another cpu already
took it.

Fixes: 079096f103fa ("tcp/dccp: install syn_recv requests into ehash table")
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261125124653.289409-1-jiayuan.chen@linux.dev
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_minisocks.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/net/ipv4/tcp_minisocks.c b/net/ipv4/tcp_minisocks.c
index 567710d43c13f..2a008b72204df 100644
--- a/net/ipv4/tcp_minisocks.c
+++ b/net/ipv4/tcp_minisocks.c
@@ -888,6 +888,13 @@ struct sock *tcp_check_req(struct sock *sk, struct sk_buff *skb,
 	}
 
 embryonic_reset:
+	if (!fastopen) {
+		if (!inet_csk_reqsk_queue_drop(req->rsk_listener, req)) {
+			*req_stolen = true;
+			return NULL;
+		}
+		__NET_INC_STATS(sock_net(sk), LINUX_MIB_EMBRYONICRSTS);
+	}
 	if (!(flg & TCP_FLAG_RST)) {
 		/* Received a bad SYN pkt - for TFO We try not to reset
 		 * the local connection unless it's really necessary to
@@ -899,13 +906,6 @@ struct sock *tcp_check_req(struct sock *sk, struct sk_buff *skb,
 		reqsk_fastopen_remove(sk, req, true);
 		tcp_reset(sk, skb);
 	}
-	if (!fastopen) {
-		bool unlinked = inet_csk_reqsk_queue_drop(req->rsk_listener, req);
-
-		if (unlinked)
-			__NET_INC_STATS(sock_net(sk), LINUX_MIB_EMBRYONICRSTS);
-		*req_stolen = !unlinked;
-	}
 	return NULL;
 }
 EXPORT_IPV6_MOD(tcp_check_req);
-- 
2.53.0



