Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442010;
	b=nClWuiCcEYP31hOfjtDgbrLChIelma3joFQrLwXxrEwGHSFONvgMp5Ei5TBnvp/N1rHV
	 JFj7xsz3dzk6ocmnpv4I3XU1L/0HZszkAtWWWMP6MFTCBjopmawoaI8PQch0aJbMcpT2Z
	 mzJ3moXhEkxkMhdJE4nHTsUslfX7UFCm7VQNvZ0QBmM3u/5coUnxL1szPNaoHJhDWARci
	 4EtSbV8rBFAXFiUOr8nVVxZL2LHfyhhmldg1ua4ylJXwzNImqZSRUkWYj8ajQpOF/GWsz
	 7UZIVkZ0QPEa+TOgvMD1EFWAwptKJV8hNSC7XrPr9Oh2g4wFRH6VPOVA7MzFsg4OHiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442010;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S5K8R+KuxEs1b1Y5NsTW9d9dWDTZ0FTgP9nvxeTgf5U=;
	b=H+p+kvSpZJwwJxUiZlSQaRv+YMyaON8x764/I894p726sK5zq/WQQN/nkokunj/9TgT9
	 tdVItID0+REtriO3yvzKF/vVm1BYqE3LHTN7w7xAr3yTz6ehQRcm+rVa6gf2BZ0mV8AKw
	 7Zl9f70lWz3bfcyxqcgo2nHVvvQZRaPbDQyIGe4yJMXC5CtYAveS3x6zXHpoVSt/rIvy2
	 4I9gIbZjLiH8bxagCXu0DMUgjOgVLehHpSgT198FRTW+DiZ7JbgAC/gUgf+2GYLBBC47n
	 CgSSspB/qRYrWL9AHwrZX0G2lhwwSaBf1mwVEsQwlDEl9Qbi7YAKI6BGRIlepMzEi1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YJPjIzW1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC289606A31D;
	Wed, 16 Dec 2026 17:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YJPjIzW1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BB8B1F01562;
	Wed, 16 Dec 2026 17:26:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442009;
	bh=S5K8R+KuxEs1b1Y5NsTW9d9dWDTZ0FTgP9nvxeTgf5U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YJPjIzW1vM6m8z/o4jOl4fZdR7tzdvriq5Z3FG62J4YLrBQq621duu1/f/XDAJATx
	 W5ylqU9JMkrmMm3F8WRlcwu9YbK/w7yu0Rc30Du7cZjoh1qZyhdvr1EaWAoNJO8HjN
	 MJs/L7AV1lVWkkvIHynDe61KzSnDG02QxmdqS53w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hyunho Song <songhh06101@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Davidlohr Bueso <dave@stgolabs.net>
Subject: [PATCH 6.12 591/747] ipc/msg: keep expelled receivers from taking new messages
Date: Wed, 16 Dec 2026 15:51:01 +0100
Message-ID: <20261216145321.584227003@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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


