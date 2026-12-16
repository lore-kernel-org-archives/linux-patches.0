Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433049;
	b=JFs3y2YDEeuq0iqQ2BIJEPNj7De4PoBPWCsfBuFxx5IJJLv/ugomBlZHMBu8TNHSynEq
	 pX4WhhrfJw+Vdq95uemDIg4LD4rNx1ORt/eMs1qc6a/iDp42zBrE6ipnGtk6ZTF8T6uOr
	 SLTvoyFUgAK/79TR32Uqqb1wZIbLy036fUZY85KR9qSGh6kRIsfMPQIYxS8FBI6yqtmXY
	 EgOZkMmW25cRNH0womWkRI7EPIA1vPoNFP8Gpi2p8Sscx9xv+piRt+StUrUigHI2npPqM
	 PhsH2dmM1aX2suEoD78uFEYxqn/7xIPvoYRcVPcvyTwrQZqj9Jid1fuSnG3flc1EjbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433049;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u7WyEujg3HOhpKdGtwoWur8LcHW3cFpSdHnSpG0h8Go=;
	b=w+TOiVnqvSVJzg++xsoBsB7QWz8PCU8xUkFIXlo8dKMln9VQQdm//qFqbv6yQv/4OOl3
	 x/YwC7IzbFIup9+3eTo7h/G55YPiJKmz9inhJ0w0LQkvjm4I6scQS7E89OsfMQlFxjzXf
	 rQXbXSr1vi5JA2LD+z/jZd4V5sEJH+kTH/EVK2mYRSaqq/0rVIt9PJtYJZqeJGbYe69Gq
	 FW94BkxbWeeCDMH4PU3KKW1OhuxcBfdSFJw4i6fwieo70jAU5kfyCwxpWRMB0WI+hRfP7
	 pg948fz8aiFKgS957zb1E42GEpchH+3oG01eOzGBP8eWWoz6xiZmkgXuL4F15AwaD4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xc6oRa+g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3873E606A320;
	Wed, 16 Dec 2026 14:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xc6oRa+g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90B101F00936;
	Wed, 16 Dec 2026 14:57:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433049;
	bh=u7WyEujg3HOhpKdGtwoWur8LcHW3cFpSdHnSpG0h8Go=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xc6oRa+gZrVIeK+jZmIc4pWxYjffTgdLf6l/6WqOWettPwPRpt+OzJ1K7Jnc6kOTk
	 3HRaY0x5CIqk1/sSRLuBTxog0JTgArZ8eqYxON+oDDAb5lJMZ2RwpZEy15rwNNt3IV
	 G3J8NVYzHLPVeRz2z32h+AZbajkK7POBhouYxYv4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	Michal Luczaj <mhal@rbox.co>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0065/1124] vsock: only undo SS_CONNECTING when connect() fails
Date: Wed, 16 Dec 2026 15:36:46 +0100
Message-ID: <20261216145344.285234917@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Bobby Eshleman <bobbyeshleman@meta.com>

[ Upstream commit a2966c7be52ff8f9833cb28ca82af908bef3cb92 ]

vsock_connect() sleeps with the socket unlocked. Meanwhile the transport
can complete the handshake, setting sock->state to SS_CONNECTED, and then
reset the connection, e.g. in vhost_vsock_reset_orphans(),
virtio_vsock_reset_sock() or vmci_transport_handle_detach(). When
connect() gets the lock back, it finds sk_err set and moves the socket
back to SS_UNCONNECTED. Userspace can then connect() the socket again,
and a connect() to a CID on another transport makes
vsock_assign_transport() release the transport the socket was connected
on.

Only move the socket back to SS_UNCONNECTED if it is still
SS_CONNECTING. A socket that got connected stays SS_CONNECTED, and
another connect() fails with -EISCONN.

Likewise, only move sk_state to TCP_CLOSE if it is still TCP_SYN_SENT.
Otherwise a second thread blocked in connect() on the same socket can
time out after the first one failed and called listen(), and overwrite
TCP_LISTEN.

Fixes: d021c344051a ("VSOCK: Introduce VM Sockets")
Reported-by: Kyle Zeng <kylebot@openai.com>
Link: https://lore.kernel.org/netdev/20260909-vsock-connect-reset-closing-v1-1-50298b9ccfbf@rbox.co/
Suggested-by: Michal Luczaj <mhal@rbox.co>
Reviewed-by: Michal Luczaj <mhal@rbox.co>
Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
Link: https://patch.msgid.link/20261130-vsock-connect-close-v3-1-7a9abc4e3474@meta.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/vmw_vsock/af_vsock.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 9f9b02d1e0508..a343b069a60f4 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -1703,6 +1703,21 @@ static void vsock_connect_timeout(struct work_struct *work)
 	sock_put(sk);
 }
 
+/* Undo only the state this connect() attempt set. While we slept, the
+ * transport may have connected and then reset the socket (it is still in
+ * vsock_connected_table, so it must not go back to SS_UNCONNECTED), or
+ * another thread may have turned it into a listener.
+ */
+static void vsock_connect_close(struct socket *sock)
+{
+	struct sock *sk = sock->sk;
+
+	if (sk->sk_state == TCP_SYN_SENT)
+		sk->sk_state = TCP_CLOSE;
+	if (sock->state == SS_CONNECTING)
+		sock->state = SS_UNCONNECTED;
+}
+
 static int vsock_connect(struct socket *sock, struct sockaddr_unsized *addr,
 			 int addr_len, int flags)
 {
@@ -1861,8 +1876,7 @@ static int vsock_connect(struct socket *sock, struct sockaddr_unsized *addr,
 			 * sk_state == TCP_SYN_SENT, which hereby we break.
 			 * In such case VIRTIO_VSOCK_OP_RST will follow.
 			 */
-			sk->sk_state = TCP_CLOSE;
-			sock->state = SS_UNCONNECTED;
+			vsock_connect_close(sock);
 
 			/* Try to cancel VIRTIO_VSOCK_OP_REQUEST skb sent out by
 			 * transport->connect().
@@ -1876,10 +1890,8 @@ static int vsock_connect(struct socket *sock, struct sockaddr_unsized *addr,
 	}
 
 	err = sock_error(sk);
-	if (err) {
-		sk->sk_state = TCP_CLOSE;
-		sock->state = SS_UNCONNECTED;
-	}
+	if (err)
+		vsock_connect_close(sock);
 
 out_wait:
 	finish_wait(sk_sleep(sk), &wait);
-- 
2.53.0



