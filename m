Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911091;
	b=JvAV3V30znxQbH63WTB7HKNIigFMYTGj2uFpPMe49qhHXmyiTA5Oet2yFq8oW+oBjg8q
	 kvTwWjhLy5G1KKznxrROYLsKIqbEbW68qg3uFUGirC6ON04x0gr4Ixqyvqt6fKXxmtWGv
	 xwncUzmPoPnkRUkyKS2Y/8/EdGT96Yzy8pVNy5QnWl2t6WBerlbktTMCCM/ulPsQAPB6U
	 uCKsakBbnUDPKcMuWlUEoanN3jZKfQ5Xszbeh25I8YG6xQcNqVCSe2vlk3xfabgzAYtNs
	 VYJlVjt5fj+vYMnLkxcckbPkYVcP4wvBS3MBn8h+9HQ16xDJAKB7tCJgaTaKU70RZZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911091;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S73O5RLVFcaTiDN83I2/s05zkenFJbSmDjq9z+6qjZg=;
	b=FFBsMAluv76uGiwzb6BgjMEMYickup5BVJRNumfX+Z6h7pqsq6FAzJiT8TkHVT2LhVUx
	 RQaW4L7Ng5dkFYzEhN14sv0Q4+A0vyJTRx7VEN2mbL/jKuX/4BUtyMo6xI41Hnc29dAdQ
	 v3Hdyoo4NOrPHHWKsmI41F/rVOpqt3DQ7oCa42hinDnWzF/VoMh733z4rR/p2cej+leQB
	 xH1TYvx7J4KDY05FSC0fZ1y7kLL7JeO64JB8mQX3i90i+9a+pQOtpJEptG15vXq3+Umll
	 PcAfiuH4dkPL6UWGefZAgqxsOwUDXoQzDrGoV3uI/gO8AgFbfe2FJfSxgKSkUiMYtig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NR3vQtQk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D97C606A31D;
	Thu, 10 Dec 2026 13:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NR3vQtQk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80E6C1F0092B;
	Thu, 10 Dec 2026 13:58:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911091;
	bh=S73O5RLVFcaTiDN83I2/s05zkenFJbSmDjq9z+6qjZg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NR3vQtQkA0/Dhf9nTFpfov7BhrMh97P3+xcVcvD5elyXxSvjPD5JXx/Kb0OPWo+V2
	 86v19ewnvqLMONNGJQzjxt41/Le5+sv0ETFi229psS8jNpq9cjzaGIrIID/RG25sTb
	 yxQ7oHYr1P+In10PRB/HcSctmOTwKn8xjSqTSsu0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 344/509] tcp: fix spurious RST when SYN_RECV race is lost
Date: Thu, 10 Dec 2026 14:38:11 +0100
Message-ID: <20261210134032.467965206@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index a05bb02e204c3..934012cdac276 100644
--- a/net/ipv4/tcp_minisocks.c
+++ b/net/ipv4/tcp_minisocks.c
@@ -962,6 +962,13 @@ struct sock *tcp_check_req(struct sock *sk, struct sk_buff *skb,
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
@@ -973,13 +980,6 @@ struct sock *tcp_check_req(struct sock *sk, struct sk_buff *skb,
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
 
-- 
2.53.0



