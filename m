Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445069;
	b=gu5TLLZjyIq31cZSn47KZbXqEU8QURdNsLXp+v3fblYOolh+VT8jZrZ1YsrXrhyFhAP1
	 Qvhu4BOAmGW0dPJtv6Xh1Zyt2xTVdtwJnxM4afzMSrisJfaM55PbwrCfrAyEESiWBa+Y6
	 JHpnSwtPAPdo/g4SPQdsMkPk+fhGr9GCPpG47rLs7C64wxvbKALZd1/QDISjdgneww9EK
	 XaQ9IUUpZk6cbSjkXdFyi9UxW8VsDlWV3XEnBdexrV7nMzUUPrlZ9V8+21d3NKzyqjMm4
	 CbgVNQHzlefr5+bW7xuUwVUtaxrZlJSSuqzrTdNdnH9SLFZLaZf/VqTj1cCJ8fMHNSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445069;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nei45AEPo3EwKRvAtYWF2xGm7YAqCrwYXykdjxZ3vKg=;
	b=3hfPsdY0A40I1C+l92PdmRCEQDEGM94p4WpvTrImJuF1+wirYRWZhdju/KVanPZbbD/H
	 Lu9iAmuDs+3+tsWfTi/wLUigaKW59AXJtw/LdobsGJ5FtEq0s2Q9Wcduc9ikcnbcHs5hL
	 yFmC4ywEpSNu3bYis99Y0s6sHqs44YMro0pUpZOufmZ13R5NTeWQIx2Vge2ETlrSLYmI3
	 ODIn5qcxQzzP9As70uffxAfMtEXdQ+Vfg076bmubwVxCqLuUW2n4Ok+gDJfJWSiI0QSgu
	 1wFyKp81JIfRK85a2eIi7/BbtCdpEpirtvVUhNJJD7byv8RwwGY8zyb2vUVaAICPscg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LeQYgQRq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4FA4606A338;
	Wed, 16 Dec 2026 18:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LeQYgQRq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 242D11F00936;
	Wed, 16 Dec 2026 18:17:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445069;
	bh=Nei45AEPo3EwKRvAtYWF2xGm7YAqCrwYXykdjxZ3vKg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LeQYgQRqoDTpFnslVP+6ZNs/S4oFLfakszIMyLKcTkmb72G26cUrQxyFUXnuKOyRI
	 RtlYUQkAWT1r1MjIk7F2wpHytSHFvK/aNLwvklUwoleFp0/y/LsAGGe37/hikRQ/3+
	 xzP4EFKKGmiA56uVBrFw/XJyrJwABiPbJU3ZInaE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Wade <danjwade95@gmail.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.1 303/540] scsi: target: iscsi: Queue login_work under sk_callback_lock
Date: Wed, 16 Dec 2026 15:49:20 +0100
Message-ID: <20261216145254.628886074@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Daniel Wade <danjwade95@gmail.com>

commit 1b495c4bf5e65c1707a1b789b382599e91f3ba33 upstream.

iscsi_target_sk_state_change() drops sk_callback_lock before queueing
conn->login_work:

	write_unlock_bh(&sk->sk_callback_lock);
	orig_state_change(sk);
	if (!state)
		schedule_delayed_work(&conn->login_work, 0);

Racing this, iscsi_target_do_login_rx() can take its err: path, which
restores the socket callbacks, calls cancel_delayed_work() and then frees
conn. The cancel does not help: the callback read conn from
sk->sk_user_data before the unlock, so clearing it changes nothing, and
cancel_delayed_work() cannot cancel a queueing that has not happened
yet. Nor can the err: path wait for it, being itself login_work.

The callback can therefore queue login_work after the cancel has run, and
conn is freed with that work still linked on a worker pool's list.  The
core then unlinks it, reading the list pointers out of the freed object and
writing through them:

  BUG: KASAN: slab-use-after-free in __list_del_entry_valid_or_report
  Read of size 8 at addr ffff88800d94c440 by task kworker/1:2/32
  Call Trace:
   move_linked_works+0xa7/0x2a0
   assign_work+0x168/0x3c0
   worker_thread+0x3f2/0xd10
  Freed by task 32:
   kfree+0x179/0x530
   iscsi_target_do_login_rx+0x3b7/0x7e0
  Last potentially related work creation:
   queue_delayed_work_on+0x80/0x90
   tcp_fin+0x238/0x470

CONFIG_DEBUG_LIST catches it there; without it the unlink proceeds.

The window is a couple of microseconds against an idle target, but it
widens to milliseconds while many logins are in flight. An unauthenticated
initiator looping logins against 64 portals faulted an unmodified 6.12.117
once in 19577 attempts, on a stock config with no sanitizers, that time
inside iscsi_target_do_login_rx() itself: conn->tpg read back as NULL from
the freed conn, and tpg_state_lock is at offset 0x1c. An unprivileged local
user reaching the portal on loopback hits it far more often, about once per
258 attempts.

Either path oopses in a kworker. With panic_on_oops set the machine goes
down with it. No credentials are needed: the race is in login negotiation,
so any host able to reach the portal can trigger it.

iscsi_target_sk_data_ready() already queues login_work while holding
sk_callback_lock. Doing the same here makes the read of conn and the
queueing atomic against iscsi_target_restore_sock_callbacks(), which clears
sk->sk_user_data under the same lock. Either the work is queued first and
the following cancel_delayed_work() finds it, or the clear happens first
and the callback returns at the !conn check without
queueing. orig_state_change() is still called after the unlock.

With the patch applied that local reproducer makes 11212 attempts without a
fault.

Fixes: 25cdda95fda7 ("iscsi-target: Fix initial login PDU asynchronous socket close OOPs")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Wade <danjwade95@gmail.com>
Link: https://patch.msgid.link/20261115073003.9927-1-danjwade95@gmail.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/target/iscsi/iscsi_target_nego.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/target/iscsi/iscsi_target_nego.c
+++ b/drivers/target/iscsi/iscsi_target_nego.c
@@ -721,12 +721,12 @@ static void iscsi_target_sk_state_change
 		pr_debug("iscsi_target_sk_state_change got failed state\n");
 		set_bit(LOGIN_FLAGS_CLOSED, &conn->login_flags);
 		state = test_bit(LOGIN_FLAGS_INITIAL_PDU, &conn->login_flags);
+		if (!state)
+			schedule_delayed_work(&conn->login_work, 0);
 		write_unlock_bh(&sk->sk_callback_lock);
 
 		orig_state_change(sk);
 
-		if (!state)
-			schedule_delayed_work(&conn->login_work, 0);
 		return;
 	}
 	write_unlock_bh(&sk->sk_callback_lock);


