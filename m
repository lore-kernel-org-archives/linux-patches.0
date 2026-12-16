Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445406;
	b=pCGd0Qgfz7bMMTTCsaAt5DM1uwLQ94xHMs1O0MrK5xYNdMhPNdKwDv4XS0PhOvRMxL7w
	 E9p/R17GJ3QhimM1wFAYsQv91bL3o1JQyLXPOZCLx66NpGEYfL32mvUgUmWZR/+iRsrjU
	 gnQBd2anPzPhz2aR0SBaZGdl6IAP0ZUcDEAd/4DqfHg+7phJNZ62eL5A9nSu0YCgKenvq
	 m2kC1tde5Io7t0NTOPlVPWHSUy3C5xcZJb8ocTa5spkqRdmfh2mSBe9kZ5wY3lQeJL3C6
	 3SoKisZ9E9Hj47Nq/ZA3yIHCKSmBIWWyxos0UExSFFs2XGk8iJOfk6rNDcqVACQcpGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445406;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aevXVM6AP2H1uq3Sa2dcEOw2RieK6smYsc8Qj+xhfk8=;
	b=pi7Ku/mUxfLv4XX3lOjQS3ExdYrZ2Dd8zu7t27vosD4qCZXujU7a0EPudc1vbWz02Bid
	 EIHsyse+2Jy3Fe3BlszDLuynxEe39MWrEDkUWmhG/TZFIocb6U/ee9SgQFLn4yLWQ27IY
	 jW+d59RU2dQletiUHT67Vwd9lB8n76Opku/52gkBZnur9yC3p8C5+km/zkPD47g/hk0/+
	 HPcQi+ax5wfEQ2tglsArYN/TxnyDEl5Gt19zwtv1iDxJH/amGawdypz6OYoMdlw9KYkgG
	 lAVSVr4OEqgDG3sr6Xst7eaMp6LIv8aLdciEOhiqZ9Qq0cmFv+uOEriMS2HSTmWel8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uPJkdtUS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FBEC606A320;
	Wed, 16 Dec 2026 18:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uPJkdtUS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DE4D1F00936;
	Wed, 16 Dec 2026 18:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445405;
	bh=aevXVM6AP2H1uq3Sa2dcEOw2RieK6smYsc8Qj+xhfk8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uPJkdtUSGVXqGsSdYNMyusXvTPC3Xc4BUDzrYJId7ibvvbk+UZi3KCDoQ1hoDDAja
	 6hg9kw/jHfu7n37gpx7v+QYmAFqeuL0f8CS6KpBl6m6B4zHkzKGh0cENQOBJdI+VkD
	 6o63aLoGHs2c+HOPszH78LgcezhPudutvIyRNRWM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hyunho Song <songhh06101@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Davidlohr Bueso <dave@stgolabs.net>
Subject: [PATCH 6.1 447/540] ipc/msg: keep expelled receivers from taking new messages
Date: Wed, 16 Dec 2026 15:51:44 +0100
Message-ID: <20261216145258.642726037@linuxfoundation.org>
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

commit c24a7b1e6914a04910b2a3a88a37f723b6cd78dd upstream.

Patch series "ipc/msg: prevent reads after queue permission revocation".

A process whose read access to a SysV message queue was revoked by IPC_SET
can receive a message sent afterward.  A blocked receiver needs no
capability and can have a different UID from the queue owner.  Patch 1
prevents delivery to a receiver awakened by IPC_SET.  Patch 2 closes the
window between the read permission check and waiter insertion.

IPC_SET wakes all blocked receivers, including those whose read access is
unchanged.  Each leaves q_receivers when it runs; a receiver that must
wait again rejoins at the tail, so IPC_SET can change their FIFO order.
Until they run, a sender queues a message instead of handing it to one of
them.  An authorized receiver may then take it from the queue.

Waking only receivers whose access was revoked is not a small change.
IPC_SET runs in the setter's context, but ipcperms() checks current's
credentials and invokes the security hook.  Deciding which waiters lost
access would need a way to check each receiver's credentials and security
policy, with appropriate audit behavior.  Leave that separate from this
fix; IPC_SET is infrequent, and the existing wake-all behavior remains.

This patch (of 2):

IPC_SET sets a blocked receiver's result to -EAGAIN so it retries its read
permission check.  expunge_all() leaves the receiver on q_receivers; a
sender can hand it a new message before it wakes.  If IPC_SET revoked its
read access, it receives data that was sent after the revocation.

Mark every receiver that expunge_all() touched and skip it in
pipelined_send().  Keep it linked until it wakes so IPC_RMID can still
find it and change its result to -EIDRM.  The sender queues the message
instead.  On retry, a receiver with read access can take it from the
queue; a receiver whose read access was revoked gets -EACCES.

Signed-off-by: Hyunho Song <songhh06101@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Hyunho Song <songhh06101@gmail.com>
Reviewed-by: Manfred Spraul <manfred@colorfullife.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>
Cc: <stable@vger.kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 ipc/msg.c |    7 +++++++
 1 file changed, 7 insertions(+)
---
 ipc/msg.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/ipc/msg.c
+++ b/ipc/msg.c
@@ -82,6 +82,7 @@ struct msg_receiver {
 	long			r_maxsize;
 
 	struct msg_msg		*r_msg;
+	bool			r_expunge;
 };
 
 /* one msg_sender for each sleeping sender */
@@ -255,6 +256,8 @@ static void expunge_all(struct msg_queue
 		struct task_struct *r_tsk;
 
 		r_tsk = get_task_struct(msr->r_tsk);
+		/* IPC_RMID must still find this waiter and set -EIDRM. */
+		msr->r_expunge = true;
 
 		/* see MSG_BARRIER for purpose/pairing */
 		smp_store_release(&msr->r_msg, ERR_PTR(res));
@@ -819,6 +822,9 @@ static inline int pipelined_send(struct
 	struct msg_receiver *msr, *t;
 
 	list_for_each_entry_safe(msr, t, &msq->q_receivers, r_list) {
+		/* IPC_SET needs the receiver to recheck its access. */
+		if (msr->r_expunge)
+			continue;
 		if (testmsg(msg, msr->r_msgtype, msr->r_mode) &&
 		    !security_msg_queue_msgrcv(&msq->q_perm, msg, msr->r_tsk,
 					       msr->r_msgtype, msr->r_mode)) {
@@ -1178,6 +1184,7 @@ static long do_msgrcv(int msqid, void __
 			goto out_unlock0;
 		}
 
+		msr_d.r_expunge = false;
 		list_add_tail(&msr_d.r_list, &msq->q_receivers);
 		msr_d.r_tsk = current;
 		msr_d.r_msgtype = msgtyp;


