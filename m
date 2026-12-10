Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911749;
	b=C9Kz+FsojGKMNmU9+U+A2hZRWXJj8U9CNXMcOm2OOgMiQU0v4ROjM1XlmLxorNziL8ec
	 ci7jflXmFKGd0jqHoMhzlQuePD8A5uEKcQyr5bldBlbEkEeK1weXCNTeTqYC5ReYzpfVz
	 dr3EEAEwSbFsmADwP5OWjfdhjtmi636yZBak9Uv4C2Ouvhsbh5UxL7u1xbThX2gxxh6GE
	 ZWWuTOIDezZFdiDTHledsdfWpyTuoHJ2j1zJIOxMKC36Jee4p7H6sIzyc7P6I9aZyU35p
	 PNPZPvXVPXpM+kYqLkn7mcfCP3gJoKRUqPEO+D3C1/EOb1xtps425NezuV/l29KBOIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911749;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uVhsE096TOSSIOtUWb4YyDEYdGPHxmB8a5ddkHEJmlc=;
	b=smmrG8anqj8AEI7wJ2meUpNcjlwZlR6LKtw4Z6uZMs6waggFUHzg9vZwYY6H1LTnx/JV
	 aGOOLIyCNGoJPE4U1pwObnLGMxAZrbbhUtL7ns6fX6fj+IV+8cArtOBn62B1HFq2Dv/iC
	 H8jlDSROem7COddMTA68gz9yFRcvqJwAM2peLHbSXA40e00hDL3jlHTWct8Zo6H71utrO
	 GDRhj4LR2Hji7oX1N+cvWp3mZ9Xo+mIEmDK1n6oERvwsJnMmxfzs39ivIALGCkaHydG1Q
	 DEFBWHk5OO+xGi10l5aLk5Q+hqfItGYjnQIqpEJgM86tMSVGTQ1tMNZupDcTkFNFOgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VoeGYO35;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F319606A31A;
	Thu, 10 Dec 2026 14:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VoeGYO35
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A61321F00A04;
	Thu, 10 Dec 2026 14:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911749;
	bh=uVhsE096TOSSIOtUWb4YyDEYdGPHxmB8a5ddkHEJmlc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VoeGYO35v+oT+tWBFDXu4iS+hoL8TJB85Vno+LwVUznJLtwetVbcfCzPWkmkpqbtx
	 JRnP4y8NFGYrxZuPvG8t1fCplBNtqWDFB8U7vfPHQ/QGqdNJAgCPKSeghOq2tBKjhs
	 BRatFMGm64ain4nfw9+Qp0rINa0Xfhce5ksttLWs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 070/588] tipc: restore write readiness when a sockets group goes away
Date: Thu, 10 Dec 2026 14:32:22 +0100
Message-ID: <20261210134033.840873627@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

commit 39738c813c716c64a55767bfbe30da13f17e6dc3 upstream.

tipc_group_create() sets tsk->group_is_open to false, and tipc_poll()
only reports EPOLLOUT for a socket in TIPC_OPEN state when that flag is
true. Commit 1b22bcad7e39 ("tipc: correct initial value for group
congestion flag") made sure the flag is true for sockets that never
join a group, since otherwise "SOCK_RDM/DGRAM sockets sending datagrams
never receive POLLOUT".

The flag is not set back when the group goes away again, though:

- tipc_group_create() clears the flag and then fails when the topology
  subscription cannot be created, for example when TIPC_MAX_SUBSCR
  subscriptions exist already;
- tipc_sk_join() deletes the new group when tipc_sk_publish() fails,
  for example when the node's publication limit is reached;
- tipc_sk_leave() deletes the group while the flag may still be false,
  e.g. because of group congestion, or because the group has no other
  members yet.

In all three cases the socket is back to an ordinary RDM/DGRAM socket,
but poll() never reports EPOLLOUT for it again. Before commit
60c253069632 ("tipc: fix race between poll() and setsockopt()"),
tipc_poll() also reported EPOLLOUT when tsk->group was NULL, so
deleting the group was enough; since then the flag has to be reset.

Set tsk->group_is_open to true in these three places, as it is for a
socket that never had a group, and call sk_write_space() so that a
task already waiting for EPOLLOUT is woken up, as tipc_sk_filter_rcv()
does when a group becomes open again.

Found with a static analysis tool and checked by hand.

Fixes: 60c253069632 ("tipc: fix race between poll() and setsockopt()")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
Reviewed-by: Tung Nguyen <tung.quang.nguyen@est.tech>
Link: https://patch.msgid.link/20261119-tipc-group-open-v1-1-cb725145da51@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/tipc/socket.c |   10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

--- a/net/tipc/socket.c
+++ b/net/tipc/socket.c
@@ -3097,8 +3097,12 @@ static int tipc_sk_join(struct tipc_sock
 	if (grp)
 		return -EACCES;
 	grp = tipc_group_create(net, tsk->portid, mreq, &tsk->group_is_open);
-	if (!grp)
+	if (!grp) {
+		/* tipc_group_create() may have cleared it before failing */
+		tsk->group_is_open = true;
+		tsk->sk.sk_write_space(&tsk->sk);
 		return -ENOMEM;
+	}
 	tsk->group = grp;
 	msg_set_lookup_scope(hdr, mreq->scope);
 	msg_set_nametype(hdr, mreq->type);
@@ -3110,6 +3114,8 @@ static int tipc_sk_join(struct tipc_sock
 	if (rc) {
 		tipc_group_delete(net, grp);
 		tsk->group = NULL;
+		tsk->group_is_open = true;
+		tsk->sk.sk_write_space(&tsk->sk);
 		return rc;
 	}
 	/* Eliminate any risk that a broadcast overtakes sent JOINs */
@@ -3133,7 +3139,9 @@ static int tipc_sk_leave(struct tipc_soc
 	ua.scope = scope;
 	tipc_group_delete(net, grp);
 	tsk->group = NULL;
+	tsk->group_is_open = true;
 	tipc_sk_withdraw(tsk, &ua);
+	tsk->sk.sk_write_space(&tsk->sk);
 	return 0;
 }
 


