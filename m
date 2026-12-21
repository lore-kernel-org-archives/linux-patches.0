Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869563;
	b=qXZc/84y1FGNW+D9TE7BxqE9R3R+3xhY8kYJCjv29hyvbYBoG3XOew8WvKtI6zUtVUGF
	 HA71gGfAhWW/NjsV+3Rvwo91DWUWjxsxghXh/xeCGSzijQ4fLb5nCyfMOQDl5d875bTI5
	 H/B9XedaqDHqUHsn8V9LhBmJqNvp6VYvKkQI280FruCWbPfkcju/vXWoZshqciOFGGFhF
	 ZWiJSlwzZNWAxPngvdmHwKqH1zyKapnTn4gzqa57iMH4sqJ2gbrj8b076My+mwNg6vdjN
	 7x0yOwbZxy6AhmGQxRTo3oOj5DWdV515Ill639OdvZ9h4I2rXeRGB6H7CYw5KSIcP8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869563;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q9DuNdL1AgXwP/0vdcO8iQjvb17HJAjEcgVO6L9n7Fs=;
	b=2ocFl3mV1q1+jBaATgmEGuWS+YF5CYIRNCidgxLBAeahWPBbsWLQ1eO/Kkie5ZrCk17A
	 cFzpKgdDDGDjma4B4BYRUfe2Wxo9q9SwUkhV+MEjyZEBPHilMD0TyCUpboBZNhnVRM4fe
	 QEwK/YuxzuBFfqAXniGtlhvtAERSX0Buqan5rCsNzFNuQEgeSE33C3LydEBZPgAlFnyOA
	 If3mJL/GjDqk9WppJnqLtYEg16E1lNH9dLHkZsejbK1R8IpHpUxinRfIapO6eE/XCJGhW
	 3rqQaJ+/Y3Q0OS0Rl8+agq2bf30gM89VsYOgR/92apVO3WaLIzPZ82AJagERk9yp+MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M2w9KBFv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76368606A31A;
	Mon, 21 Dec 2026 16:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M2w9KBFv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA28F1F000D9;
	Mon, 21 Dec 2026 16:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869563;
	bh=q9DuNdL1AgXwP/0vdcO8iQjvb17HJAjEcgVO6L9n7Fs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M2w9KBFvspQhXR8PZqoDxdkwKkYPaPfnH7RNCtDV/REDm8CsFv84hM46SkC3kHjYN
	 z+xZaAxmrcvQNWgKe3/4/1JBZiYV5r1DjKUXnxhH/xCt5IluU/WZ7Rmjg3ITpdW3jD
	 0+Po+d5PX4ySCmtbOH7Qc5W4y9jNz1Ft9sQWatC0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eulgyu Kim <eulgyukim@snu.ac.kr>,
	Jaeyoung Chung <jjy600901@snu.ac.kr>,
	Pauli Virtanen <pav@iki.fi>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Mark Bundschuh <mkbund@amazon.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 087/336] Bluetooth: L2CAP: fix race condition in l2cap_sock_shutdown()
Date: Mon, 21 Dec 2026 16:50:28 +0100
Message-ID: <20261221155105.353513634@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Pauli Virtanen <pav@iki.fi>

[ Upstream commit 79ff49a72c06abdf76872dccc687e2a83c4f407f ]

l2cap_sock_shutdown() has the race condition

    [Task 1]                      [Task 2]
    l2cap_sock_shutdown           l2cap_sock_connect
      l2cap_chan_lock               l2cap_chan_connect
      conn = ... /* == NULL*/
      l2cap_chan_unlock ------------> l2cap_chan_lock
      if (conn) /* false */
                                      __l2cap_chan_add(conn, chan)
      l2cap_chan_lock <-------------- l2cap_chan_unlock
      l2cap_chan_close /* chan->conn->lock not held! */

conn->lock protects conn->chan_l and is not properly held here.

Use the l2cap_chan_close_unlocked() helper that ensures conn->lock is
held for l2cap_chan_close().

Fixes: ab4eedb790ca ("Bluetooth: L2CAP: Fix corrupted list in hci_chan_del")
Reported-by: Eulgyu Kim <eulgyukim@snu.ac.kr>
Reported-by: Jaeyoung Chung <jjy600901@snu.ac.kr>
Link: https://lore.kernel.org/linux-bluetooth/20260824153908.2327306-1-jjy600901@snu.ac.kr/
Link: https://syzkaller.appspot.com/bug?extid=0e4ebcc970728e056324
Signed-off-by: Pauli Virtanen <pav@iki.fi>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/l2cap_sock.c | 19 +------------------
 1 file changed, 1 insertion(+), 18 deletions(-)

diff --git a/net/bluetooth/l2cap_sock.c b/net/bluetooth/l2cap_sock.c
index 648bba4e86c7f..13b173e434f44 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1387,7 +1387,6 @@ static int l2cap_sock_shutdown(struct socket *sock, int how)
 {
 	struct sock *sk = sock->sk;
 	struct l2cap_chan *chan;
-	struct l2cap_conn *conn;
 	int err = 0;
 
 	BT_DBG("sock %p, sk %p, how %d", sock, sk, how);
@@ -1444,23 +1443,7 @@ static int l2cap_sock_shutdown(struct socket *sock, int how)
 	sk->sk_shutdown |= SEND_SHUTDOWN;
 	release_sock(sk);
 
-	l2cap_chan_lock(chan);
-	/* prevent conn structure from being freed */
-	conn = l2cap_conn_hold_unless_zero(chan->conn);
-	l2cap_chan_unlock(chan);
-
-	if (conn)
-		/* mutex lock must be taken before l2cap_chan_lock() */
-		mutex_lock(&conn->lock);
-
-	l2cap_chan_lock(chan);
-	l2cap_chan_close(chan, 0);
-	l2cap_chan_unlock(chan);
-
-	if (conn) {
-		mutex_unlock(&conn->lock);
-		l2cap_conn_put(conn);
-	}
+	l2cap_chan_close_unlocked(chan, 0);
 
 	lock_sock(sk);
 
-- 
2.53.0



