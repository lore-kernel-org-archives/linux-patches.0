Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915660;
	b=jydWYF/1xwFAcIn/wLanCRjo6F/MWGHAwA9SCfIKo66XndHJprXQJ3OGsTccDSkLW1Gy
	 GCmw7IZEry7Gt8/ZK5oCTHLXcAcY4PCpYLxysmPryM247N6qllsGUfAtrVwZZmoE5pn5P
	 wLhFByMc2aDGkE2exke0iRoz0enXZILEH1VLX5m0E+4DxCpBBS0U0LKPF52fQI1P+DSy+
	 lxAu/1IiWRljrfTwgo3B2ARTNqzcwAh0CZ5tnXS1/6W/fMxh4y8JHyGfdmeOVccywfenZ
	 5cNUf8YFARxidhOG8v5sHpeWhIHoFJaZzNnzJj2W6Qjzuo80HpsQhDNS/NjaWazfN4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915660;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mxP2GG6hkBQDMITSdxNrKMSEP8PjONjOz1PkSwxV9Mk=;
	b=jopsuwx/MaOtVd4fRcQFjZC5iIw6cHPSkIZ7thIIAVc+jLI2EvnGWUBzFUwAFDFvLPFh
	 /3veG/76frdzFug9BZTylygqOBJNIMAIPq7SspePKvDUpgLpKhKIFSAmU/9WXbQEi8Apb
	 NwTwdFS7MPN+Iel38EHoA41R0zlgikdQHvJwCrPaJmORTt4sTvwxUI/0ZqWZiaSIkYN1A
	 2qZgFof9ufvti8KhqvXZg+qrUgNC5sQoEyrTx2gCREDBHF+/41j28XEIxUG/YOR1A/I2Q
	 up/oXW04pQhcI7NLuSe19gIDX3R+o2BIZCmJsEpMtgzh04HsChP5tQaiPwGcWXBjQGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1fUt9snr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A8D606A31A;
	Thu, 10 Dec 2026 15:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1fUt9snr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84D1F1F00936;
	Thu, 10 Dec 2026 15:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915660;
	bh=mxP2GG6hkBQDMITSdxNrKMSEP8PjONjOz1PkSwxV9Mk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1fUt9snrpY+j6OrMwxaY/+conJ8juEz35ul+KkbOA98z7EAV2boyAezgQuOVLoLoF
	 bNK08daWib36NFM+eWA5t+agHGATfDqsW0lobbERw0aAQwlKYu2fP8u35HITf0WfmO
	 QMiR8uA/RrERHM6lNlgm2g+amlgNgZHmAXFVku1M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.6 113/502] tipc: restore write readiness when a sockets group goes away
Date: Thu, 10 Dec 2026 14:34:21 +0100
Message-ID: <20261210134026.205479050@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
@@ -3103,8 +3103,12 @@ static int tipc_sk_join(struct tipc_sock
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
@@ -3116,6 +3120,8 @@ static int tipc_sk_join(struct tipc_sock
 	if (rc) {
 		tipc_group_delete(net, grp);
 		tsk->group = NULL;
+		tsk->group_is_open = true;
+		tsk->sk.sk_write_space(&tsk->sk);
 		return rc;
 	}
 	/* Eliminate any risk that a broadcast overtakes sent JOINs */
@@ -3139,7 +3145,9 @@ static int tipc_sk_leave(struct tipc_soc
 	ua.scope = scope;
 	tipc_group_delete(net, grp);
 	tsk->group = NULL;
+	tsk->group_is_open = true;
 	tipc_sk_withdraw(tsk, &ua);
+	tsk->sk.sk_write_space(&tsk->sk);
 	return 0;
 }
 


