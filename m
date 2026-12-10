Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910658;
	b=EU5CJ4YlBtO+aQOR9Y90hfW29BUlJh61A+WGaU7hiMHp+ZDC3x6V4BtUirx5r/s8rC6c
	 oQGshdfUVjIkk8IeLZocVu/AL/6Teo7X8+JZLZ0QKyEUpnrqVmQ/AkZu0De8Tb2zncUn3
	 u4UQEm0eDAaX0XWiaLQ/jaBtQHImUiwKa9jb3aOKtMIjFQGpNNMvvdW7XifMt7LQrEHOV
	 76AG8d6zkdo3GjJov+U1dNy3IIFng9Tiyz3ylJGqcotcPwFDeKeijh45pKFWvULTiE1mj
	 ojXczPCx4MQt8lZ3f0aSkBbShNBNJ/Z5sOVCWTwIY64aSJ0mYZO6pNrPYpSO/d5oEcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910658;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r098MPEMjoGn8CQ+UUy3s6qYtm6Pt3NCW7ChIos+bHQ=;
	b=P0VHXi5RxoebqHSlF2ApsRT1+VuSla/DdJZ1mP8JBuIZR9p1jilP+JflJXT+eol6k4K9
	 hekF6cwNZ+GJId1fp2ggygSWxgxnxoV1dESQ8RNHISvfTXKPgs3JPfa2zF58/V7lBw5q4
	 KrWFle+Bd65b/BCVZfj5zYofw2DOjhitNu3aevNG0wnBTB9aUx2o86brOCJiurh5jLAJp
	 Onll7DZ6dtXetrGhfQmvIlUzBe7F/z/V4fYDDvqjuVVqgcrk4iiYnNgWAfAjdj+7sFUvo
	 HuwXZ0GtEk8gTZY/SAgUtFX4dWk8CqUIeaGU/IXWukl3b6gT447LD6/FUfUjbWkWnTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T0TK4t8m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7AC606A31A;
	Thu, 10 Dec 2026 13:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T0TK4t8m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D8D91F0092B;
	Thu, 10 Dec 2026 13:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910658;
	bh=r098MPEMjoGn8CQ+UUy3s6qYtm6Pt3NCW7ChIos+bHQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T0TK4t8mO0tB4elW8tR5f0uk3rKxGxtwYWn4io4AuU5MlAJwL1uucU9M15bWTuVQ/
	 mu0u8MyrTIowXC3WOeTdPFrlZh5S6kAxR7JT2OinT62KPh9XBG96pRu4FuyXhJLAMi
	 Yt9b4wB/XTMyDWX3MsO7bZBvKUy2DDCTaFCb2CJY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cen Zhang <zzzccc427@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 190/509] Bluetooth: RFCOMM: Close the socket before transferring its DLC
Date: Thu, 10 Dec 2026 14:35:37 +0100
Message-ID: <20261210134028.407405935@linuxfoundation.org>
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

From: Cen Zhang <zzzccc427@gmail.com>

[ Upstream commit 56bc551ef79c96a4cf6d71ea75c86109e57d7524 ]

RFCOMM_REUSE_DLC changes the DLC owner and callbacks to the TTY before
marking the old socket closed, without waiting for that socket's lock.
RFCOMM_CONNINFO can have passed its state check before this handoff:

  Socket getter                     TTY handoff / RFCOMM worker
  lock socket; check CONNECTED
                                    replace owner and callbacks
                                    close and free the session
  follow dlc->session->sock

The replacement TTY callback does not serialize with the old socket, so
the getter's socket lock no longer protects session teardown. Close the
old socket under its lock before replacing the callbacks. Existing
getters finish first and later getters reject the closed socket.

The excerpt below retains the headline and stack traces.

KASAN report as below:

    KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]

    RIP: 0010:rfcomm_sock_getsockopt+0x60a/0x950

    Call Trace:
     <TASK>
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? __pfx_rfcomm_sock_getsockopt+0x10/0x10
     ? __might_fault+0x135/0x190
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? free_zapped_rcu+0xd0/0x1e0
     ? __might_fault+0xdd/0x190
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? __might_fault+0x14e/0x190
     do_sock_getsockopt+0x342/0xa20
     ? __pfx_do_sock_getsockopt+0x10/0x10
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? _copy_to_user+0x7b/0x90
     ? srso_alias_return_thunk+0x5/0xfbef5
     __sys_getsockopt+0x113/0x1a0
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? __x64_sys_getsockopt+0xc2/0x160
     ? srso_alias_return_thunk+0x5/0xfbef5
     __x64_sys_getsockopt+0xc2/0x160
     ? srso_alias_return_thunk+0x5/0xfbef5
     ? trace_hardirqs_on+0x18/0x160
     do_syscall_64+0x115/0x6a0
     entry_SYSCALL_64_after_hwframe+0x77/0x7f
    RIP: 0033:0x7ff8b2e9007a

     </TASK>

    RIP: 0010:rfcomm_sock_getsockopt+0x60a/0x950

Fixes: 08d1914293da ("Bluetooth: RFCOMM: FIX possible deadlock in rfcomm_sk_state_change")
Signed-off-by: Cen Zhang <zzzccc427@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/rfcomm/tty.c | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/net/bluetooth/rfcomm/tty.c b/net/bluetooth/rfcomm/tty.c
index 309d54dab1dea..745cf1e4bb2c3 100644
--- a/net/bluetooth/rfcomm/tty.c
+++ b/net/bluetooth/rfcomm/tty.c
@@ -292,6 +292,13 @@ static struct rfcomm_dev *__rfcomm_dev_add(struct rfcomm_dev_req *req,
 			skb_queue_tail(&dev->pending, skb);
 			atomic_sub(skb->len, &sk->sk_rmem_alloc);
 		}
+
+		/* Finish RFCOMM_CONNINFO before replacing the callback
+		 * which serializes session teardown with the socket.
+		 */
+		lock_sock(sk);
+		sk->sk_state = BT_CLOSED;
+		release_sock(sk);
 	}
 
 	dlc->data_ready   = rfcomm_dev_data_ready;
@@ -404,7 +411,6 @@ static int __rfcomm_create_dev(struct sock *sk, void __user *arg)
 {
 	struct rfcomm_dev_req req;
 	struct rfcomm_dlc *dlc;
-	int id;
 
 	if (copy_from_user(&req, arg, sizeof(req)))
 		return -EFAULT;
@@ -433,17 +439,7 @@ static int __rfcomm_create_dev(struct sock *sk, void __user *arg)
 			return -ENOMEM;
 	}
 
-	id = rfcomm_dev_add(&req, dlc);
-	if (id < 0)
-		return id;
-
-	if (req.flags & (1 << RFCOMM_REUSE_DLC)) {
-		/* DLC is now used by device.
-		 * Socket must be disconnected */
-		sk->sk_state = BT_CLOSED;
-	}
-
-	return id;
+	return rfcomm_dev_add(&req, dlc);
 }
 
 static int __rfcomm_release_dev(void __user *arg)
-- 
2.53.0



