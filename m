Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443778;
	b=RSt5xvqDnwrfuy7DGor2PCCm0fup0SVP7G2zujn2xwviYIUa5gS3Ibr7g2Se0WUc7SJx
	 Qjz14mvzZVn5tPMOIkw6CxSk5GWLvYONgsJbkbWWt1FxsmOibi/Rct30YoLHq6kf75Y8J
	 9J2X3pphMzcKTVJNjfdk9x+9b1m1E0sU5lm/R5rjw3sz7Kjltgfn4xXxT22e2zH0hlhDK
	 Dbn6vDTUW0/tK9r7WrGEmvnCws+c7VcqRicrnatUbfGb3H+SGk/j9sZLU0sf3qcyMwMI6
	 OEKuRxA7JRxi70LUrjfqTp8LPN1pvU2sH1yJxZOE61qB5GaCaxy7+BLappdXMb2j+9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443778;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5zD/tElXtDa8oHYOH1R8V2+MbHlfqmNaiRuxk3Cg1Ks=;
	b=oJO/4rZsa/xJ7QlkvmFl+2ENuF1gxPr+hwnwFCApfE2brzvmLzbQvtZe6gLFQtzMk1Lp
	 DxPN1wrhKGo1JONICOZnJl5jksLUF9D8DCxZsMPnJzD4BCTZ7XLWzRYPPdxYu/niDSLPu
	 0GVwZXAvg/pBBqMwsIqgbac+fGEhIEyUlRO63JF3xK1d8nICMktawrxTIVV8xgNWuFjqO
	 a0N2M0vu8OA9Bg0Cx68W89tt5sMovJKxeNRHtSGnZYjlDGDWkse47mXgJd01tlOs6oNBh
	 wttpwVPRkw7/OoSiwTiazZ8yOYXcf4SrR8+ZhbWIiUh6QoJZcTUQYkXSPUMrriZl73g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dMRQ8Kfx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB456606A31D;
	Wed, 16 Dec 2026 17:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dMRQ8Kfx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE3F11F00936;
	Wed, 16 Dec 2026 17:56:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443778;
	bh=5zD/tElXtDa8oHYOH1R8V2+MbHlfqmNaiRuxk3Cg1Ks=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dMRQ8KfxX94aEGvPsf5Gz4BSR7hCiukbJtUIwBJlAeA7gxJ5Us0mPjVwtwC2UyQ4n
	 p7UfmoWH///pPJ1P+AwFcjHvkfqB0Q9ZDqCK74AxrEiSD3UKhKGGxWv5KXwSWI43Of
	 fQowxamZS0wg/e4P73XkDeUH3/sQ93qHpfAUPc8A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hyunho Song <songhh06101@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Davidlohr Bueso <dave@stgolabs.net>
Subject: [PATCH 6.6 507/631] ipc/msg: serialize receive permission checks with IPC_SET
Date: Wed, 16 Dec 2026 15:51:23 +0100
Message-ID: <20261216145307.672291334@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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


