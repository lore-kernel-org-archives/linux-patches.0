Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914460;
	b=SH15aa95xVJaY6NQjNOOR462MPgGkkmOHmDB/mV77Rhls0VCMiElLrXADOZ5gw5Xzscv
	 8MuQa/lP5ILU4P2Q7q6n7r5/RqWagU4KuX84e1LOMXje+0DDW81FIdsSfNQSzfKkEwPSf
	 Z4r2+rTaq419wGEACe5Frsn3t/dkKrnE/zIGH+avmoN+ds1zBhHjMvevwgb5z9b3U7uL8
	 YjDaV9KEal8XHanyBon9LrjDrG947dNx5ybxLVSPBMo0FsqlnsAzvYb1AlBY/3y8qKagm
	 RvhkNPngZIi2YwV0eJLKXuti3Y5pNVf1wEQF/nUHkheSmwERczaakl3Zfk77ur7dQyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914460;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QdAaNhc77AWlMcYsiroXrUo4g22UVTQ9k4OwvM6at74=;
	b=RqDfBm2P5sFtZ6IuBl0juBDtqxvYAK+uQBl0kQJgI2uF4m3Hvw+thJCLwT9CZjfocUrR
	 CuLyLxIdHokFXksnSHBJrdAb3qa7plZD67V0N3Ig9gujECdE5NekAh6O+Vh6BmUVKvlIZ
	 41L4PYdDbA//WYRfuw5X3jm2FWa6q1mtnZgnSfdVkvD9u4gLk87rWJ1EFS9PazghWw7jf
	 msvbLn+Xze5brb25IhmQsh9cL7OJ+NOeZr8VJan541aLrPaafY/Ethfu7+Q0UrPLLuWAt
	 NEwBBan/3eIWdmmkLSwgoMRXP8TRlnkOQuU1RfAacUhjtzScw+amgOXtwBFb9N/Cerw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RQ8OvNTf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A0D606A31A;
	Thu, 10 Dec 2026 14:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RQ8OvNTf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3133D1F0092B;
	Thu, 10 Dec 2026 14:54:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914460;
	bh=QdAaNhc77AWlMcYsiroXrUo4g22UVTQ9k4OwvM6at74=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RQ8OvNTfhiy9fJ0VHppz7nCLeV53dP8FChJlaAWMvuRwMMi+wL1Wll+bFNG6Mi7ue
	 ibIliT/Pzj2JQ4kHEiYMVA3uX/u084BEtWw/LeRAdwIf5rH7SUPppy1Qp8vAfEtFk7
	 Ds3yxy2rwQTriLjDujpB26c+cHShLeuXKJ8C6neY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+a2220efe757ca2a7358d@syzkaller.appspotmail.com,
	Jiayi Zhang <zhangjiayi1014@gmail.com>,
	Shuai Liu <847807867@qq.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 277/592] tap: do not take consumer_lock in tap_sock_destruct()
Date: Thu, 10 Dec 2026 14:35:48 +0100
Message-ID: <20261210134039.491421731@linuxfoundation.org>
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

From: Jiayi Zhang <zhangjiayi1014@gmail.com>

[ Upstream commit b0d3ff0f5a22f6cbe8816815809b2ac6ceac00a1 ]

syzbot reported an inconsistent lock state for the consumer_lock of the
ptr_ring of a tap queue:

  WARNING: inconsistent lock state
  inconsistent {IN-SOFTIRQ-W} -> {SOFTIRQ-ON-W} usage.
  (&r->consumer_lock#4){+.?.}-{3:3}, at: tap_sock_destruct+0x13b/0x330
  {IN-SOFTIRQ-W} state was registered at:
    ptr_ring_consume include/linux/ptr_ring.h:363 [inline]
    ptr_ring_cleanup include/linux/ptr_ring.h:700 [inline]
    tap_sock_destruct+0x13b/0x330 drivers/net/tap.c:444
    __sk_destruct+0x85/0xb70 net/core/sock.c:2386
    sock_wfree+0x254/0x7f0 net/core/sock.c:2754
    [...]
    llc_rcv+0x4d5/0xa70 net/llc/llc_input.c:112
  Call Trace:
    tap_sock_destruct+0x13b/0x330 drivers/net/tap.c:444
    __sk_destruct+0x85/0xb70 net/core/sock.c:2386
    tap_put_queue drivers/net/tap.c:179 [inline]
    tap_release+0x2fc/0x450 drivers/net/tap.c:517

tap_sock_destruct() drains the ring with ptr_ring_cleanup(), which takes
consumer_lock with spin_lock(). The destructor runs in process context
when tap_release() drops the last reference. It also runs in softirq
context: skbs sent through the tap file are charged to the socket by
sock_alloc_send_pskb(), so if some of them are still in flight when the
file is closed, the socket is destroyed from sock_wfree() when the last
one is freed, here by llc_rcv().

All other users of the lock run in process context: tap_do_read(),
tap_poll(), tap_peek_len() and vhost-net's vhost_net_buf_produce() take
it with spin_lock(), tap_queue_resize() with spin_lock_bh().

This cannot deadlock: a ring that is being destroyed has no other user,
and lockdep complains because all tap rings share one lock class. When
the destructor runs, the file and the device have dropped their
references and the queue was unlinked from the device under RTNL.
tap_handle_frame() can no longer reach it either: tap_put_queue() waits
for an RCU grace period, and the dellink paths unregister the rx handler
before tap_del_queues().

So the destructor does not need the lock. Drain the ring with
__ptr_ring_consume() and let ptr_ring_cleanup() only free the array.
Making every user of the lock BH-safe instead would add work to the read
path of tap and of vhost-net for a ring that nobody else can access.

Tested with lockdep and KASAN, using the syzbot config. The syzbot
reproducer no longer triggers the report. I also wrote a test that
closes a macvtap queue while frames are still unread in its ring and
while frames it sent are held back by netem, so that the destructor
runs in softirq. It triggers the same report on an unpatched kernel and
runs clean with this patch. The tap selftest passes, and so does
tools/virtio/vhost_net_test changed to use a macvtap queue as backend.

Fixes: 362899b8725b ("macvtap: switch to use skb array")
Reported-by: syzbot+a2220efe757ca2a7358d@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a2220efe757ca2a7358d
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
Reviewed-by: Shuai Liu <847807867@qq.com>
Tested-by: Shuai Liu <847807867@qq.com>
Link: https://patch.msgid.link/20261126090306.3416278-1-zhangjiayi1014@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/tap.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/tap.c b/drivers/net/tap.c
index bc69e5b5ce46d..7a6cc8a7e5ca5 100644
--- a/drivers/net/tap.c
+++ b/drivers/net/tap.c
@@ -504,8 +504,12 @@ static void tap_sock_write_space(struct sock *sk)
 static void tap_sock_destruct(struct sock *sk)
 {
 	struct tap_queue *q = container_of(sk, struct tap_queue, sk);
+	struct sk_buff *skb;
 
-	ptr_ring_cleanup(&q->ring, __skb_array_destroy_skb);
+	/* The ring has no other user left: no need for consumer_lock. */
+	while ((skb = __ptr_ring_consume(&q->ring)))
+		kfree_skb(skb);
+	ptr_ring_cleanup(&q->ring, NULL);
 }
 
 static int tap_open(struct inode *inode, struct file *file)
-- 
2.53.0



