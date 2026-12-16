Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435717;
	b=cPlZs/t6w30GNosEdwZ/63n/OzYwlieDA4bN4vkcr3oIGTmPV7g2TsNj5EVAQqAEt3K+
	 dSFAp8f5ttBGnT/s3Uaqt5eUdUNJW4ww46pgTe0J44gOPa/n+ryW/Zs9X6vB5b/kalr9G
	 +FKOgcBwXPSezBW99NAUS7gWjlTKAtdSTMKaJGeK12jGCPrt/AZlw2iMuJnMmoqCq16aL
	 Wz6OfMik2nNeSn0d9OuPfVnqnZhYBnFtIVl+sXK5E5D5wZZKMMluH51A2LJNEjXA28eTH
	 hiR3QiCZiaQM9TH579KoANQmTQ1//v1jwzFECVuw0Gn1meISHLRkJJnBsW2xWd07/PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435717;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PiE/bT/bSIn+tRtPXN+ShOsmiREjjTLPWIUqdbzdjdA=;
	b=QQ/bbnijPPQV93y4Mj4sBisFFYrZS1bcEU0u5goaD1TzRZgvstqdUnFc5pAQFBLdUn1J
	 WKS3Pw/m8MZsFtiqzYf8Wc9ZPqBLoXq48WVJnlMnzPDKBJw0YBbl1fFWpp9fQW+evJ5cT
	 gshkSEYeVlSmgaSqzDlOKtBtkFIcKQwi0Vg24sXSzfTI+LzyJwgVzlY6iAjY1O5YnpE+j
	 eTWMY831XM8aek9j6ll2K2gwlzyStKFZuNbvB7Nzdd7lIoODVqaEJXSSuvoc9r8gQiZg9
	 RRqSEDLXMeUkQeXI+qyVNL1x5O7LT5q//6lKeAava2ZZ1ZMw+soCiuelji01lEQ0cHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bDwFJonG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E17606A31D;
	Wed, 16 Dec 2026 15:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bDwFJonG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A2EB1F00936;
	Wed, 16 Dec 2026 15:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435717;
	bh=PiE/bT/bSIn+tRtPXN+ShOsmiREjjTLPWIUqdbzdjdA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bDwFJonGavpa7oLzkVv3kyw0Ew0nFtQiSjvfqoZLiWPUe/iaxSNHYWwXl5pYZGryO
	 Qre+P24WFvbQkQ+hePzWCuC0ALwwWqyHguTM47VvWN9MB5qGYVwWCkbxW7s3TS03rq
	 bYBqHE0qGLJjAo1plBTX4U/T2N3Isb/UWLCbQ8CQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hyunho Song <songhh06101@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Davidlohr Bueso <dave@stgolabs.net>
Subject: [PATCH 7.3 0799/1124] ipc/msg: serialize receive permission checks with IPC_SET
Date: Wed, 16 Dec 2026 15:49:00 +0100
Message-ID: <20261216145402.835946505@linuxfoundation.org>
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


