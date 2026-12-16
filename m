Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439509;
	b=2/XTMkrGs3dZ/O4iDw4CDdE0xXKodFdfLBlcAku/cd/JhUxvGh2bCVCKVbWokVi1JNGC
	 Ytc2J7r/TXgrnh/qz07qKzkDrseDHnqu8bIpN4lVY0epcvgYjOKz9eWLSTxvfOWz3YFVr
	 rWEcNvluTvzVQJfcg2cPWSJnOpwS8ZYzvgKIUqYlOZ45xxEUOlgtdk0nFqXx8ETMFaiq+
	 +WFB8yFQ5/KG5tY0XY6lYjGZRvqWxeZI9Ns2mdLvwoBZrL/N9/ZbtQEZmPCnXyqnLfyKM
	 01ZN1lMP/Xm8FoSoWRNvZ8NZBW+sdfrvJDaUkeKmb7inSk45r7GjJ04lO31TMPP3hIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439509;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9NaZSm1zFWTc5do/GuA607FSDr0mPPrwjfZ1I6VulQQ=;
	b=V7j6sowdyutO2+wZ/VXEeep46a7S2q+cxFA3zESdiveUYQuSHH/PVnKzxsmYT8pF0xRw
	 r6GlImF2Rb9jVAD7v/lmbNVR+Kdg1qXUG1rtLaUu5YJ6N9/EE9m8Wkz4VR8iVXCAEHTBJ
	 WJFjUgS95e1KWNOHDtq0rydveV3XGO0WVT94C1srF4EX+NDAyHcdjQ0Ph3RCZi/U1iT4B
	 4sq/8tyIdsv4QfD54L+9cmxt60Ne5yJ8PtEL8tXIiIUsum9KiS7dGGW7sLI6HnU85DqcZ
	 FPItO12gQozg14f88VY+RIXy+pfcvnyOCWvL/dlA9yImvUjq7l2LXPt62kkHk9Wr1dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="PZ/30PNW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80676606A321;
	Wed, 16 Dec 2026 16:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PZ/30PNW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0F851F00936;
	Wed, 16 Dec 2026 16:45:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439509;
	bh=9NaZSm1zFWTc5do/GuA607FSDr0mPPrwjfZ1I6VulQQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PZ/30PNWf21CjZgrOvqjlM4HuyIzPtxvwAgEhjfNBCNV8o3NL1pGrz6RMCHut4fwx
	 7IGKzQAjRNXaPqI9Vdp13PL1bRZhc8UTiR9tUqQAmacKyflaGOeLcnimY26fQaKZry
	 lnrJAChfVLOTXdcMyf4VAXxMfWFg0FePmhmulvk0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hyunho Song <songhh06101@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Davidlohr Bueso <dave@stgolabs.net>
Subject: [PATCH 6.18 675/986] ipc/msg: serialize receive permission checks with IPC_SET
Date: Wed, 16 Dec 2026 15:48:54 +0100
Message-ID: <20261216145345.087306329@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Hyunho Song <songhh06101@gmail.com>

commit 3c19a3c827f1c47541dae8a541a35a0606c64cf9 upstream.

do_msgrcv() checks read permission before taking the queue lock.  IPC_SET
can revoke access after that check and before the receiver joins
q_receivers.  It then misses the IPC_SET wakeup and can receive a later
message despite losing access.

Take the queue lock before the receive loop so the permission check,
message lookup and insertion into q_receivers are serialized with IPC_SET.
The receiver releases the lock before sleeping.  On an -EAGAIN wakeup it
reacquires the lock, removes itself from q_receivers, and keeps the lock
for the next permission check.  The earlier revision [1] unlocked at the
bottom of the loop only to lock again at the top.

Signed-off-by: Hyunho Song <songhh06101@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Hyunho Song <songhh06101@gmail.com>
Suggested-by: Manfred Spraul <manfred@colorfullife.com>
Reviewed-by: Manfred Spraul <manfred@colorfullife.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>
Cc: <stable@vger.kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 ipc/msg.c |    7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)
---
 ipc/msg.c |    7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

--- a/ipc/msg.c
+++ b/ipc/msg.c
@@ -1132,14 +1132,13 @@ static long do_msgrcv(int msqid, void __
 		return PTR_ERR(msq);
 	}
 
+	ipc_lock_object(&msq->q_perm);
 	for (;;) {
 		struct msg_receiver msr_d;
 
 		msg = ERR_PTR(-EACCES);
 		if (ipcperms(ns, &msq->q_perm, S_IRUGO))
-			goto out_unlock1;
-
-		ipc_lock_object(&msq->q_perm);
+			goto out_unlock0;
 
 		/* raced with RMID? */
 		if (!ipc_valid_object(&msq->q_perm)) {
@@ -1248,8 +1247,6 @@ static long do_msgrcv(int msqid, void __
 			msg = ERR_PTR(-ERESTARTNOHAND);
 			goto out_unlock0;
 		}
-
-		ipc_unlock_object(&msq->q_perm);
 	}
 
 out_unlock0:


