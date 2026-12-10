Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917035;
	b=XzEeTR7NFzppkFdUAiBBFG9fXM/QB0gk35BCgkTjkrbnpN+aYvx7BWmuuDwMrKViG197
	 XO+X+pacU96K8fh9tmHyT+ATxG8PTvc4FDjwnF+roFPZybF65yjw0KvwyjTNPf83SMCas
	 +971DELw01pY3fkC4zPUrnNHMoxMGEVKi6VpzT3kwD3FKa1Nc7lSUGsNQbvMTwY0y3e7z
	 SRsENird+mawzQZQ5D3MVrnrd64LOSVndVDDHS8BstxsqzR+ALq9jC8YQJYzvT84593EM
	 Gx1hfRyYJbg3afaCl9wvrG0tjT3EWCzTVe/iwJgvBsWVOvfHZP0LjPtn9NjKtZjem5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917035;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aX05bG0l/M6P45npW0ksqsGkZCoOhaHxkXSd0X8EPmg=;
	b=muh0KmOngSK91dDDFdBV0yATIKbFXh/mbMlsSzBKNHKxgqXmhed0xgoSZDoO3gsrVPUG
	 5QCYZ/YXOucd3ld2EN+CsY7UQneCrsw5TWoEVeLF6Q0Q9uR3p+JxM+FzMsXJWagHb0lsz
	 LNgrZn/WwqFhnkNJDlA1tAarj8RF5haQTArTaPMAq9U9vpRsbFxekhkqWuvjEo4CQ5/5H
	 hLSek7sEQooRdem4RrKuHZhCjyt0r8jvOdqXNZUhdJIjn7Kdm+++9Xtq9H8gCJZDAG+Lf
	 WsPkVjEwieOz7c0zWQ4/a5ONGRR/BIpbGTwNeRfD8K7z0ftMzLCbSNsm0hcNrWVdhUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z8r0GT4Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0ED7606A31D;
	Thu, 10 Dec 2026 15:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z8r0GT4Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 101981F0092B;
	Thu, 10 Dec 2026 15:37:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917035;
	bh=aX05bG0l/M6P45npW0ksqsGkZCoOhaHxkXSd0X8EPmg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=z8r0GT4Y0WjWEemTYqngVHiTEnJ7ES0ZUlLQrMR6NvWhxXg/5EbKihZTE/eIShyjI
	 8L6bgSIAfhIstJvKQzENtHeG7pGiVhTfXIBAX6NacOL0dOZ3Mb6bOH0Wnll75nFMfN
	 j01sVhCWAJaJ7fXqvBnUlZmr4P4pfNnC9M/vvJvA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.1 087/443] tipc: restore write readiness when a sockets group goes away
Date: Thu, 10 Dec 2026 14:34:50 +0100
Message-ID: <20261210134022.286843475@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
@@ -3100,8 +3100,12 @@ static int tipc_sk_join(struct tipc_sock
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
@@ -3113,6 +3117,8 @@ static int tipc_sk_join(struct tipc_sock
 	if (rc) {
 		tipc_group_delete(net, grp);
 		tsk->group = NULL;
+		tsk->group_is_open = true;
+		tsk->sk.sk_write_space(&tsk->sk);
 		return rc;
 	}
 	/* Eliminate any risk that a broadcast overtakes sent JOINs */
@@ -3136,7 +3142,9 @@ static int tipc_sk_leave(struct tipc_soc
 	ua.scope = scope;
 	tipc_group_delete(net, grp);
 	tsk->group = NULL;
+	tsk->group_is_open = true;
 	tipc_sk_withdraw(tsk, &ua);
+	tsk->sk.sk_write_space(&tsk->sk);
 	return 0;
 }
 


