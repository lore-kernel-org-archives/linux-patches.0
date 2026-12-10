Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910268;
	b=mMC/xYVIrOeY8C+QSDgsPi8bVe72K3/5ADM+Y9+UlNekOrFsYdoK5T8cWkPUpRsCp6i9
	 k0PQW3rAUC6fHVcB3G2gJgrrvhxRjr6uiUQAJNx70BE92Ad6T9zzRDo6+wlotCdYmfmEV
	 gHsAryhcPN1azzjmpmJS8oiaDCBhME9T8BNMn5HKy3mJoYUBT9U620JxDp5yzv2F7dC3U
	 XGgiqniLY/8hgOW9KvUi0BosOD2hB/lWpK9z0WfKl+MgsElTRt0lzH+c7tJpKRnVqZ5ju
	 bP852UQPPmsufPonzRy3N7kez6nOSaxoUxEazOw9f2tne6Va/J257p2F+0J5bDyx0BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910268;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=83NFF5NOycvUvDoZgmUaMHNSaQ1uST9ORBNF620SYoI=;
	b=fW4feG3Qa7VG1SWwH2VQFV8irYt5+bVMskFYKkuhiNWfMKP+yTLQfDC5I5yojGzSwqDx
	 AxiMK3KUcu+kDk8ENw1DKovBvviH6O1YGniGPN4HQItulJ0hFKMVUZ3WUSRV48Ev+lMcp
	 uDGzs+4zT7KbVkZUmxQNTi9mjP3fAsqfCMB/fZX+RSzY8EISehk6pZBVsNxNt7Y7O+axs
	 vhtPGv3o0Ik4OvfQlrdz0rCxsbsdJjpn9tjw1lRqoM1Og6FRETgbzciUpGadFQIZh+kAl
	 Hwa5sEqQbFRapzYDxkTdyjxc4GIBncSQcpCeH+K+Ku2/4xdMSeuef89c25x0neQ5b+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0OUPN1Tu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC7B606A31A;
	Thu, 10 Dec 2026 13:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0OUPN1Tu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96F0B1F00936;
	Thu, 10 Dec 2026 13:44:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910268;
	bh=83NFF5NOycvUvDoZgmUaMHNSaQ1uST9ORBNF620SYoI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0OUPN1TuXz43GzUyJSZnommtfg8gArAmiaM2ZNvhy0kTerG892lbCHWvhx4TXRQyq
	 vP/3X6fuF5K7Q23oFfBMZ+7UsaoxmEVVqV/hfFC2oZc1C+s7sF5ZKVJ9I8UbVTSAIb
	 /V/JHuR0BFPnZ6w9B4mIF7cLuZkgxyvIIUJiMbT0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 052/509] tipc: restore write readiness when a sockets group goes away
Date: Thu, 10 Dec 2026 14:33:19 +0100
Message-ID: <20261210134024.673221877@linuxfoundation.org>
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
@@ -3096,8 +3096,12 @@ static int tipc_sk_join(struct tipc_sock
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
@@ -3109,6 +3113,8 @@ static int tipc_sk_join(struct tipc_sock
 	if (rc) {
 		tipc_group_delete(net, grp);
 		tsk->group = NULL;
+		tsk->group_is_open = true;
+		tsk->sk.sk_write_space(&tsk->sk);
 		return rc;
 	}
 	/* Eliminate any risk that a broadcast overtakes sent JOINs */
@@ -3132,7 +3138,9 @@ static int tipc_sk_leave(struct tipc_soc
 	ua.scope = scope;
 	tipc_group_delete(net, grp);
 	tsk->group = NULL;
+	tsk->group_is_open = true;
 	tipc_sk_withdraw(tsk, &ua);
+	tsk->sk.sk_write_space(&tsk->sk);
 	return 0;
 }
 


