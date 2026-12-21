Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869566;
	b=ZOvNqAuDLJlo0lWgHZe7E9jEzp3VJBJHuleBD9QmZwy1SpG/eRrKTzSoZP+v14CcqOZQ
	 5OnyzyYUthQQMCd0aAdlRlSb6CRdgu0SZLVBk5f0hVcfgfXqdI50nOvYQx68JRR70KlNW
	 /HMaIknsYWu5JzBiXi4f339fxUuJAr2B8vYibIyyriri2KdUzUF4BUoI2XnmkTTkZUiJy
	 +WhtvYv9EC/BKZ9eCPUi1qHl2f0EMboLBwnnnGR8MIHpXhfQPq/73AKqFXKajFwf+bDfe
	 4gGipE8/vyJyUUp36VKxZVsaNTx+pg8iqENorn3AWVm1Vn8fn1o8Em2d26jdHD8FfQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869566;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZrggE4RO8AkjW9/8VdS+uTt44oeAaWVlWEXS6dSIzGA=;
	b=GREGzI8LGL7lg4hAsvmUVqj3t9lZKKEmgC+xorWiYCJZ9HE8bAV7boY8ILOSsdFjQHPL
	 f2t8qDApFd1Ekyo/tLhNyf8Ow3GkNUOgUunO6ANbYaFr/ZLDKb8HRDAkc718U4tPl7wWX
	 uflUBEKjDjWjmqyYlc34xtCgeJ92E9NpJ6zB1364w7hWypoeQmaCvYJq2GTEVrh/5NnZT
	 eXm0P4D2StFpqrNBq9glHbMYxwQAxexXwTZaVNI4TZNs2PH6cDl+XE3hJ4CxQJq3KyXUC
	 gkcifq6H9dtuw7BRItmeeQ7UdAcNDVx9z6zaLuDQEpRstj6IVfyD+RkO6sHx01EfAqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Md9fZg7X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D27606A31A;
	Mon, 21 Dec 2026 16:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Md9fZg7X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57C311F000D9;
	Mon, 21 Dec 2026 16:12:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869565;
	bh=ZrggE4RO8AkjW9/8VdS+uTt44oeAaWVlWEXS6dSIzGA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Md9fZg7Xot+UEJvUUAx0h7fJmll+Kmw51hL7ZQd9iRC79tD7T2Ck/y+J+vlLzX3iC
	 0sgmDOhDRXoVfthL2J3JhOfdQdwOtJGMWWt1AYX/b6+lJKXHTvfxTZ78xQRaAp0ZBl
	 mfHpdsG2VUPdtZUNL3wxW+feo4lmOoYpjrDVBZx8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pauli Virtanen <pav@iki.fi>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Mark Bundschuh <mkbund@amazon.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 088/336] Bluetooth: 6lowpan: use l2cap_chan_close_unlocked()
Date: Mon, 21 Dec 2026 16:50:29 +0100
Message-ID: <20261221155105.377028629@linuxfoundation.org>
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

[ Upstream commit a69dd52612ea6c763f76553e355ee03b981b4ed4 ]

6lowpan.c is using l2cap_chan_close() without taking chan->conn->lock,
so it may modify conn->chan_l without holding the guarding lock.

Fix the locking by using the l2cap_chan_close_unlocked() helper that
acquires the necessary locks.

Fixes: 15f32cabf426 ("Bluetooth: 6lowpan: add missing l2cap_chan_lock()")
Link: https://syzkaller.appspot.com/bug?extid=0e4ebcc970728e056324
Signed-off-by: Pauli Virtanen <pav@iki.fi>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
[ 6.18 0a76b130866b ("Bluetooth: 6lowpan: avoid concurrent peer_del() in
  bt_6lowpan_disconnect") on this branch holds a local chan reference,
  so l2cap_chan_close_unlocked() closes that chan before its
  l2cap_chan_put(). ]
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/6lowpan.c | 27 +++++++++------------------
 1 file changed, 9 insertions(+), 18 deletions(-)

diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index 52e475e00a9fb..4f5a91cddafe4 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -938,9 +938,7 @@ static int bt_6lowpan_disconnect(struct l2cap_conn *conn, u8 dst_type)
 
 	BT_DBG("peer %p chan %p", peer, chan);
 
-	l2cap_chan_lock(chan);
-	l2cap_chan_close(chan, ENOENT);
-	l2cap_chan_unlock(chan);
+	l2cap_chan_close_unlocked(chan, ENOENT);
 	l2cap_chan_put(chan);
 
 	return 0;
@@ -1041,9 +1039,9 @@ static void disconnect_all_peers(void)
 	struct lowpan_peer *peer;
 	int nchans;
 
-	/* l2cap_chan_close() cannot be called from RCU, and lock ordering
-	 * chan->lock > devices_lock prevents taking write side lock, so copy
-	 * then close.
+	/* l2cap_chan_close_unlocked() cannot be called from RCU, and lock
+	 * ordering chan->lock > devices_lock prevents taking write side lock,
+	 * so copy then close.
 	 */
 
 	rcu_read_lock();
@@ -1078,9 +1076,7 @@ static void disconnect_all_peers(void)
 		spin_unlock(&devices_lock);
 
 		for (i = 0; i < nchans; ++i) {
-			l2cap_chan_lock(chans[i]);
-			l2cap_chan_close(chans[i], ENOENT);
-			l2cap_chan_unlock(chans[i]);
+			l2cap_chan_close_unlocked(chans[i], ENOENT);
 			l2cap_chan_put(chans[i]);
 		}
 	} while (nchans);
@@ -1098,9 +1094,7 @@ static void do_enable_set(bool flag)
 
 	mutex_lock(&set_lock);
 	if (listen_chan) {
-		l2cap_chan_lock(listen_chan);
-		l2cap_chan_close(listen_chan, 0);
-		l2cap_chan_unlock(listen_chan);
+		l2cap_chan_close_unlocked(listen_chan, 0);
 		l2cap_chan_put(listen_chan);
 	}
 
@@ -1148,9 +1142,7 @@ static ssize_t lowpan_control_write(struct file *fp,
 
 		mutex_lock(&set_lock);
 		if (listen_chan) {
-			l2cap_chan_lock(listen_chan);
-			l2cap_chan_close(listen_chan, 0);
-			l2cap_chan_unlock(listen_chan);
+			l2cap_chan_close_unlocked(listen_chan, 0);
 			l2cap_chan_put(listen_chan);
 			listen_chan = NULL;
 		}
@@ -1320,10 +1312,9 @@ static void __exit bt_6lowpan_exit(void)
 	debugfs_remove(lowpan_control_debugfs);
 
 	if (listen_chan) {
-		l2cap_chan_lock(listen_chan);
-		l2cap_chan_close(listen_chan, 0);
-		l2cap_chan_unlock(listen_chan);
+		l2cap_chan_close_unlocked(listen_chan, 0);
 		l2cap_chan_put(listen_chan);
+		listen_chan = NULL;
 	}
 
 	disconnect_devices();
-- 
2.53.0



