Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914870;
	b=hKW3Vf20BF3PZIobfQ2iRN2vp1WlF4VsIOVVmnOmiXEjeSLege8WwiXfIMWUoO7Epca1
	 Pp+BUX6rpjW+Xm+5urR9LHvYX9LuRf0jpDPdc5FBQzSjZnE84jHLx+pXuJOOuP3LEwsus
	 6pjc8JY6Zyaot7zgCctFyg3iWkbG/Rv8OsJ/gwYbLLhClnxfswz/i3IuUYb/fqrBzRkgN
	 N8imXgK0PnLtkTyZLy7Rk0OPrjcvz44gdC4z7RjnXs8XYzSyVSlR3YBt19GhDILsz9Y3f
	 aTDdcnzk7yONTeE7hfgyjvdOoato+q6o+97zm6XOJV8+UPoTXRf/k4IEe/Xn5/4z7dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914870;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jpCJsbYAK1zGS0O1ggSQj/m4WlHzuVwPk0gmKH3ivjA=;
	b=2jf39wqddKJ4sucSe1yI2GB3XEaqO1uo3aO7r9exVmLOD++a0zw3vlShlmDv6KNeGH9d
	 lpxWK43aj0Os/eOBWyvVY70PXf34PRsuJlPoY4ajdxIP5DyY21k9A5VlShH7bjNAzYkfC
	 plpBtrCgzAEbTuDsrgHMgvkB+lzmPsakuAGMMYhJu9FGdfkCHah+z5IiT4PJk0jZucT9v
	 ZYVYn1DXxcMNCqtzTwJwgShhd4HyhGbDng+Z/0kkjxtOq0CMPl2VTwgTyrmpwggDLjP0I
	 HQfy1hciZPlAicV2Kz9ajRLMDGPVBmyDodFdkFlndIGuxTix4G+0CoTcjmH0d4tG8fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xpE1PyJ6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C55C606A31D;
	Thu, 10 Dec 2026 15:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xpE1PyJ6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 763C81F0092B;
	Thu, 10 Dec 2026 15:01:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914870;
	bh=jpCJsbYAK1zGS0O1ggSQj/m4WlHzuVwPk0gmKH3ivjA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xpE1PyJ6+LphpElAz+hEplRXt9s3nAdd9wb5qQlIwTv9dhq8JJ2q9SN+rG5Mz6JeZ
	 dkIXCumMHPJdLvdi5YJOG1CtlSLGcSWUrOm4eZkjRX8G5OS/D7MwGiBtDVroxkx97s
	 dOpDvqVcrKWlE6gkjuSqSHfnf5zmY8AlYi1xGWcM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+9dc8780713b11155dd74@syzkaller.appspotmail.com,
	Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 420/592] Bluetooth: L2CAP: return LE credits from recvmsg under the conn lock
Date: Thu, 10 Dec 2026 14:38:11 +0100
Message-ID: <20261210134042.925363357@linuxfoundation.org>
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

From: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>

[ Upstream commit 5beb86f98c3d45f6d64be5b6d6c77480487b41b4 ]

l2cap_chan_le_send_credits() allocates an ident from conn->tx_ida, sends
L2CAP_LE_CREDITS and frees the ident right away, since the command has
no response. The RX path frees idents in l2cap_put_ident() under
conn->lock. That only works if the credits path holds conn->lock too,
so that no response can be processed between the allocation and the
free.

The RX path does, but l2cap_sock_recvmsg() calls l2cap_publish_rx_avail()
-> l2cap_chan_rx_avail() -> l2cap_chan_le_send_credits() with only the
socket lock held. If the remote answers the credits packet with
L2CAP_COMMAND_REJ, l2cap_put_ident() can free the ident first, and the
credits path then frees it again:

  ida_free called for id=3 which is not allocated.
  WARNING: lib/idr.c:594 at ida_free+0x24c/0x2d4 lib/idr.c:594
  Call trace:
   ida_free+0x24c/0x2d4 lib/idr.c:594
   l2cap_chan_le_send_credits+0x17c/0x29c net/bluetooth/l2cap_core.c:7113
   l2cap_chan_rx_avail+0xb4/0x134 net/bluetooth/l2cap_core.c:7126
   l2cap_publish_rx_avail+0x110/0x168 net/bluetooth/l2cap_sock.c
   l2cap_sock_recvmsg+0x280/0x7b8 net/bluetooth/l2cap_sock.c:1317

The same unlocked call also updates chan->rx_credits and reads chan->sdu
concurrently with the RX path.

Publish rx_avail from recvmsg under conn->lock and chan->lock, taken with
l2cap_chan_lock_conn() as l2cap_sock_defer() already does, before taking
the socket lock to keep the conn->lock -> chan->lock -> sk_lock order.
Assert conn->lock in l2cap_chan_le_send_credits() so that an unlocked
caller is caught by lockdep.

Fixes: 6e1930ece855 ("Bluetooth: L2CAP: fix tx ident leak for commands without a response")
Reported-by: syzbot+9dc8780713b11155dd74@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=9dc8780713b11155dd74
Signed-off-by: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
[ sashal: Replaced the two unavailable locking helpers in l2cap_sock_recvmsg() with existing channel and connection lock primitives. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/l2cap_core.c |  3 +++
 net/bluetooth/l2cap_sock.c | 18 ++++++++++++++++--
 2 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index 57cab57cc3205..d4a12a36f29f0 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -6890,6 +6890,9 @@ static void l2cap_chan_le_send_credits(struct l2cap_chan *chan)
 	pkt.cid     = cpu_to_le16(chan->scid);
 	pkt.credits = cpu_to_le16(return_credits);
 
+	/* Keeps l2cap_put_ident() from releasing ident before we do */
+	lockdep_assert_held(&conn->lock);
+
 	ident = l2cap_get_ident(conn);
 
 	l2cap_send_cmd(conn, ident, L2CAP_LE_CREDITS, sizeof(pkt), &pkt);
diff --git a/net/bluetooth/l2cap_sock.c b/net/bluetooth/l2cap_sock.c
index 4d302ec64d50c..70c16a0136ea8 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1233,6 +1233,7 @@ static int l2cap_sock_recvmsg(struct socket *sock, struct msghdr *msg,
 {
 	struct sock *sk = sock->sk;
 	struct l2cap_pinfo *pi = l2cap_pi(sk);
+	struct l2cap_conn *conn;
 	int err;
 
 	lock_sock(sk);
@@ -1269,9 +1270,22 @@ static int l2cap_sock_recvmsg(struct socket *sock, struct msghdr *msg,
 	    pi->chan->mode != L2CAP_MODE_EXT_FLOWCTL)
 		return err;
 
-	lock_sock(sk);
-
+	/* Returning credits must be serialized with the RX path. Once set,
+	 * chan->conn is held until the channel is destroyed.
+	 */
+	l2cap_chan_lock(pi->chan);
+	conn = pi->chan->conn;
+	if (conn) {
+		l2cap_chan_unlock(pi->chan);
+		mutex_lock(&conn->lock);
+		l2cap_chan_lock(pi->chan);
+	}
 	l2cap_publish_rx_avail(pi->chan);
+	l2cap_chan_unlock(pi->chan);
+	if (conn)
+		mutex_unlock(&conn->lock);
+
+	lock_sock(sk);
 
 	/* Attempt to put pending rx data in the socket buffer */
 	while (!list_empty(&pi->rx_busy)) {
-- 
2.53.0



