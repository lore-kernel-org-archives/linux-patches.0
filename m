Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445408;
	b=407gtbgLLQP4w1crBLmaxWrH/sAYPlb6/SpgnBlM2ZVJ9AcPYrCE7i021GkhLf3OLwHH
	 GVEvSRITrMPqeE8cYJAy7jbsuYUSzTm3nVTOpumkb6WuUY/bCAtbx4HBBr3WywJFfyRRi
	 vhifUDZVt2lkSFC0vntYLfGHhas10URKLdsPFkTLouAAq725v7+MfeHJI/yXMsnTwyhkC
	 9GpbrhhulGCjAl7mwC+P9MT6bOPqQydFm8m1af5CEjsy8K58RJMmVjgnqJLT0N05qSThE
	 NbXr3VOzs9jq78+uExFGTBX2sQdOUAHL8uILnsL+iAg8KX7cMHhZiExAaMHk+egKewA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445408;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ac4l9ksuDJvxM3wAR4ukaCFEPsQHP94BtLMZhmVBARw=;
	b=4xZgjRTIXve3RpVXllF5vnSIXF2wbHIu7b4JVyBjPodsF9/U+Sr9iwhm/0BsaItqAdYV
	 baKUXMOWN4CMO5N2c9IY2LstuSmnmZkyAgGLK60/ttDcvNru6wYNkFJXLZvLQP9DzARWC
	 LZ8qyYRzDZsSIjn1TwZPwpto8hY+U+4Mf6c4kRvnjCKrFxjeYfLCsyEmwGkpo2w8d5grB
	 sjaG9F7RQvvUfHk+rMzuRRWtYpCq9laa8BFZ8EguejscnNa7v+zBuHuiFj0dnoWMEeYBi
	 iv4AMEGuTsW+f5ajq0NPKaUxkNPLv9knVYcdIUOqm/Hi27KY5n6MiDOHhDTGWfe8c/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Czd/5Bb7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5F8606A31D;
	Wed, 16 Dec 2026 18:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Czd/5Bb7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A74C1F00936;
	Wed, 16 Dec 2026 18:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445408;
	bh=ac4l9ksuDJvxM3wAR4ukaCFEPsQHP94BtLMZhmVBARw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Czd/5Bb7PGlAXoKJBuYtTBXTgh3AwJx9G/UfIpjS78DOV7qsz/Kw4tGkHxYTYC6Sx
	 pYouYUgkCQjVC6g1lRot3PUPBV5h/nfIk83ALpnuH7WhnFIVN0bfRNCKsdRvGI09Ad
	 0eB3RYMysowiRv+ZUnMZmB3Q4ky81ohGrUvrBZc0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hyunho Song <songhh06101@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Davidlohr Bueso <dave@stgolabs.net>
Subject: [PATCH 6.1 448/540] ipc/msg: serialize receive permission checks with IPC_SET
Date: Wed, 16 Dec 2026 15:51:45 +0100
Message-ID: <20261216145258.673003977@linuxfoundation.org>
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


