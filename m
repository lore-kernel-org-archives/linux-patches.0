Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388353;
	b=qF9vf/PtzSHlCD0AG3bTyq7mSuyGqa6ceBXoZKaETYw6lvQjGp7jRVz87uC5WeHYp5Eh
	 eJlBRN/dfIUwVOrqu8Zi0r3YEDxOWS+wWrZKpdRBrfDDuWrPi7I5Ph+BZCPzGy8pEkwdX
	 vUP5STDZs6pB8Mwhvu04NU/O1UbpNscKejD87HBwS0Ln5dWbaQFrrXzi80HUrBufWi332
	 xL6gqojHPU7Qdl+op97q57sa40vMtgcqltO8hNMiEbbvCg0fPAwD5WBHAeNZlViXAOO9g
	 V+oTy9W8rbuKXv2gzYm5WF4259U60ax4PsH9oYeS16NOuB7vxp3fekiuWX62bPL49gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388353;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VrPVSMG2YfN5ToHRfGDXtkDzbYltms+J4nJgtFZ9G6Q=;
	b=skrAIIu3c6Z+CHDqj70/yu1XXyDhia7KfZ78Ecy0CbBZYGzvDwIvi4ZUZ+3OT+p1q7O6
	 rZT5v5yRPwpV8DYBRrlQ9BJDyKjgz9EY1hZvFAEhiL4KRHlXX3F9HRu91YOE7eCxc/zlN
	 toBttedY4Y7gEZuCNH5e4yRCNU5IfUwiR1e52s6/DHNHCAQqH6ofoBRtUcR9uvZj733Kl
	 QHPui5F8n1BMLi/0UPTh2gWzysIvOJx2RHPoE7yGiZ78mwCrieS6pG2F0vW2L+QFHk84E
	 ZUWZUELzGImnYWDITxkWqEzuuXj+lbZRjnWszWkEafOFV5PKMXZMDzL+aKwTAiUE5Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J7HSsJCV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2A1606A33D;
	Fri,  4 Dec 2026 12:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J7HSsJCV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBF6A1F00937;
	Fri,  4 Dec 2026 12:45:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388353;
	bh=VrPVSMG2YfN5ToHRfGDXtkDzbYltms+J4nJgtFZ9G6Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J7HSsJCVuqJWqHNv9xqhbK4tBl+kwsTXfikyP4Dy9YImc/GZ3R5fH8r0JYd99FSwS
	 IAF2h6M4un4hH9sXWiW0ZM9rikQHFz/9K1uUs7MtNAlKLnWANfeuTKVee+04A5L0Io
	 iPPLvZzLC21oi+ig1+TmvwP/b5NXRyzAFdp00H6A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.1 0541/1059] sctp: reset stored flag for each association
Date: Fri,  4 Dec 2026 19:01:12 +0900
Message-ID: <20261204100658.217460031@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Weiming Shi <bestswngs@gmail.com>

commit 173712d868eb20628ad82deb07f6829a68a9e064 upstream.

sctp_send_asconf_del_ip() walks every association on an endpoint. The
stored flag records that the current association took the single-homed
deferral path and therefore did not allocate an ASCONF chunk. It is
currently scoped to the whole function. Once one association sets it,
later eligible multihomed associations allocate chunks but skip
sctp_send_asconf(), leaking each chunk and its skb.

Reset stored for every association so only an association taking the
deferral path skips transmission. In an A/B kmemleak test, the
vulnerable kernel reported 210 leaked objects from this call path and the
fixed kernel reported none.

Cc: stable@vger.kernel.org
Fixes: 8a07eb0a50ae ("sctp: Add ASCONF operation on the single-homed host")
Reported-by: Xiang Mei <xmei5@asu.edu>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Acked-by: Xin Long <lucien.xin@gmail.com>
Link: https://patch.msgid.link/20261108161149.2774119-1-bestswngs@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/sctp/socket.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/net/sctp/socket.c
+++ b/net/sctp/socket.c
@@ -807,7 +807,6 @@ static int sctp_send_asconf_del_ip(struc
 	struct sctp_sockaddr_entry *saddr;
 	int 			i;
 	int 			retval = 0;
-	int			stored = 0;
 
 	chunk = NULL;
 	sp = sctp_sk(sk);
@@ -820,6 +819,7 @@ static int sctp_send_asconf_del_ip(struc
 		 __func__, sk, addrs, addrcnt);
 
 	list_for_each_entry(asoc, &ep->asocs, asocs) {
+		int stored = 0;
 
 		if (!asoc->peer.asconf_capable)
 			continue;


