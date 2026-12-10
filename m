Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913065;
	b=x485T0jTGBXawbn9bNJjJpdqjbT0f0h24WeZoYZs54aYUUrrQuWbhTzGi/1zyfPZI/1L
	 R8YPI51mYMj/Hc7mNfjfkDdq0NJXDKAXjxnwTNOinFmyeHPp1yYg9G7c2O60oij+uRrc2
	 ZWpQ6ZPkR0GuRj42xQ3ATaHypDxWI3d60FvEgLi1+vE3e2CyK9eM3cVlb1T8KJwJD76Ka
	 5foHohuPW1oWlm5HJoeyTBx1dCUGTZNLJPR4PcvF4AiFPlcRfDR/U2fG6v38W/Y356ScK
	 6RJPfXEjIaj2ixzlOwaddsG1KgnG6jU8YH2oUCWW6vp3QQVM9e+c60cHe4d9/UJan8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913065;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wwmqny+lpz5R2hYgAgkD9bs/Z5klbGHgSoSsjo4AoKA=;
	b=jjYK8E8kvhRl2FM7q0k6DU4tOkNLjgxiH7Y2L9MrDUL5Fp+j3hYTWsSgl/A4La1/qdhi
	 nNquA6HUu3avcffJaPsmwwrr8U5FMTfHQn6piGz9MLFyBI5BPFsHrRfdD9ckb9sQ6y+LV
	 9WoK2rMSz8txsQ+2ol06CVKg0X4Pz8XqiBm15xoF6Jlgvcn7KIXI4/M21lxWbBen1UBaS
	 nIsSO3ScAabrypP2E9rtGDbm6WxJcRyBdGjPDcJavLT/KLlqjfHOD/7wpSiW0czHR8mWr
	 bJuM5KOnxKA5pZubh5ArkNKMeAEkANCHnq6pSBaAnWaX0poAkwRfyFavCw070jWsjFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lyl7pkHz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12974606A31D;
	Thu, 10 Dec 2026 14:31:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lyl7pkHz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A1941F0092B;
	Thu, 10 Dec 2026 14:31:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913064;
	bh=wwmqny+lpz5R2hYgAgkD9bs/Z5klbGHgSoSsjo4AoKA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lyl7pkHzkl2Pr7qc885nr1tnNf4R3AXpjP4VbilMJ6yF2TOoFocE00QePkVKsU+r2
	 G4rl7YRSs6fqZnsQFQpSalF2kP4/g32YJMz023WhRojW1RLWIRYdPYkDoLX8rwcLYc
	 uCp4Z+lSPos4SdIvE1xKPbz00jxwha6az96MVT/U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kang Chen <k.chen@smail.nju.edu.cn>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 380/588] sched_ext: make DSQ iterator stay drained after NULL
Date: Thu, 10 Dec 2026 14:37:32 +0100
Message-ID: <20261210134041.680300725@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Kang Chen <k.chen@smail.nju.edu.cn>

[ Upstream commit fcbff7b56a881bbe041b6c5ba12831a3c1ac1bb4 ]

nldsq_cursor_next_task() unlinks the iteration cursor when it reaches the
end of the DSQ.  A later call sees list_empty(&cursor->node), starts
from the DSQ head again, and returns the first task of the same
iteration.

The verifier relies on the iterator contract that once next() returns
NULL it keeps returning NULL: process_iter_next_call() marks the
iterator DRAINED and treats the result of later next() calls as the
constant zero.  A restarted DSQ iteration therefore hands the BPF
program a task pointer while the verifier believes R0 == 0.

Remember the drained state in the cursor flags and return NULL on every
later next() call.  The cursor has spare flag bits and the BPF-visible
iterator layout is unchanged.

Fixes: 650ba21b131e ("sched_ext: Implement DSQ iterator")
Signed-off-by: Kang Chen <k.chen@smail.nju.edu.cn>
Signed-off-by: Tejun Heo <tj@kernel.org>
[ sashal: Moved the logic inline into bpf_iter_scx_dsq_next() because the helper nldsq_cursor_next_task() doesn't exist here, and dropped the HAS_REENQ enum context. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/ext.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index bfeced00518fc..5856ae05d7322 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -436,11 +436,13 @@ enum scx_dsq_iter_flags {
 	/* iterate in the reverse dispatch order */
 	SCX_DSQ_ITER_REV		= 1U << 16,
 
+	__SCX_DSQ_ITER_DRAINED		= 1U << 28,
 	__SCX_DSQ_ITER_HAS_SLICE	= 1U << 30,
 	__SCX_DSQ_ITER_HAS_VTIME	= 1U << 31,
 
 	__SCX_DSQ_ITER_USER_FLAGS	= SCX_DSQ_ITER_REV,
 	__SCX_DSQ_ITER_ALL_FLAGS	= __SCX_DSQ_ITER_USER_FLAGS |
+					  __SCX_DSQ_ITER_DRAINED |
 					  __SCX_DSQ_ITER_HAS_SLICE |
 					  __SCX_DSQ_ITER_HAS_VTIME,
 };
@@ -6428,7 +6430,7 @@ __bpf_kfunc struct task_struct *bpf_iter_scx_dsq_next(struct bpf_iter_scx_dsq *i
 	struct task_struct *p;
 	unsigned long flags;
 
-	if (!kit->dsq)
+	if (!kit->dsq || (kit->cursor.flags & __SCX_DSQ_ITER_DRAINED))
 		return NULL;
 
 	raw_spin_lock_irqsave(&kit->dsq->lock, flags);
@@ -6454,6 +6456,12 @@ __bpf_kfunc struct task_struct *bpf_iter_scx_dsq_next(struct bpf_iter_scx_dsq *i
 			list_move(&kit->cursor.node, &p->scx.dsq_list.node);
 	} else {
 		list_del_init(&kit->cursor.node);
+		/*
+		 * The verifier relies on an iterator which returned NULL to
+		 * keep returning NULL (see process_iter_next_call()), so
+		 * remember the drained state.
+		 */
+		kit->cursor.flags |= __SCX_DSQ_ITER_DRAINED;
 	}
 
 	raw_spin_unlock_irqrestore(&kit->dsq->lock, flags);
-- 
2.53.0



