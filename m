Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914850;
	b=1z7t3gR+RtSK0rcIxVM9GU3SMXTOfVFF46P8D3D7f77+0OqNB/eTlNmG1iKo9LbKiNCY
	 AkR5vXYt3b/xLMrA9F/fMHLHwjnpxUVN2h8XRi/3S86E8sxAwMKs5Cv2HNybWIp7Q32Od
	 /3I9N/9HIOJ0FaGvn0f6e5Dk2hQuGY3eHaX3SBh9AgXEiceIgC9Sl4s4n7ebKsnLVaHOA
	 ahb1ykGdQeZ+39ouiGmBrCXvAKowYRm8iEpVCvLQpoNBr+0T9F7zLCqBi8ZqpQ2XxuYcj
	 GqQMCv/Un/lkJFtey0AgTfB+rMm3u0zqBhJAWS/zzY0G7TJiGhe2wdaBXc83fR2RW2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914850;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FmMOhAS5c5A91ztEq3JvYyYZNaoFfBuJv1Lp8CmCyyA=;
	b=RLpkF1Dd6bNieTTzTAqImqV7I9RuytDoZzelLki2HBAoqJbulKLvKUjiv8HlT7fONaQp
	 y/nn0AwJwp/5wg13cgjXXIBFRoaXBWExy1h4eaYgz8x+uYNw/z++hgFkS3bS+sq9CqCMC
	 h9xbbFRWVpPeBgB8JwVAsGfvxe+8UNIY+QlraC9EhhM1JLjmv7qK7XK9X/WD32YARQgem
	 AA9uuyAz2zhEh+aLth6j04nwr04dv5EXAM50kpjAghjI6yFdW4vaFWRyZs1vV/ayu/ln8
	 h9T4GNmHGCjHGb6HJ10M7NNeoUf+U34pzyILCue+ET/5yujnariRYzqPFi8DVBFBNgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FJGGwGXe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA31F60A380E;
	Thu, 10 Dec 2026 15:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FJGGwGXe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 087121F00A1A;
	Thu, 10 Dec 2026 15:00:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914850;
	bh=FmMOhAS5c5A91ztEq3JvYyYZNaoFfBuJv1Lp8CmCyyA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FJGGwGXeIf1pqXvlFFKcKZXlV+JNZhOTys6o7jgQU7RaGBqyqBe6+q2IDBnl2AKE3
	 auKriU3jHP6wzroELGhNKty6JyW+UZ3SWaNRXHkSZITK5CAccOL/G8bvkCQ14/Cn72
	 CqzLexdfB5qwGt99XCfHkl/rTqffeFBF1nmNyX4E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kang Chen <k.chen@smail.nju.edu.cn>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 414/592] sched_ext: make DSQ iterator stay drained after NULL
Date: Thu, 10 Dec 2026 14:38:05 +0100
Message-ID: <20261210134042.776972439@linuxfoundation.org>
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
[ sashal: Adapted the drained flag handling to the inline cursor walk in bpf_iter_scx_dsq_next(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/ext.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index 16b006111b296..fc2a77fc06b21 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -1265,11 +1265,13 @@ enum scx_dsq_iter_flags {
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
@@ -6990,7 +6992,7 @@ __bpf_kfunc struct task_struct *bpf_iter_scx_dsq_next(struct bpf_iter_scx_dsq *i
 	struct task_struct *p;
 	unsigned long flags;
 
-	if (!kit->dsq)
+	if (!kit->dsq || (kit->cursor.flags & __SCX_DSQ_ITER_DRAINED))
 		return NULL;
 
 	raw_spin_lock_irqsave(&kit->dsq->lock, flags);
@@ -7016,6 +7018,12 @@ __bpf_kfunc struct task_struct *bpf_iter_scx_dsq_next(struct bpf_iter_scx_dsq *i
 			list_move(&kit->cursor.node, &p->scx.dsq_list.node);
 	} else {
 		list_del_init(&kit->cursor.node);
+		/*
+		 * An unlinked cursor starts from the DSQ head. The verifier
+		 * relies on an iterator which returned NULL to keep returning
+		 * NULL (see process_iter_next_call()), so remember this state.
+		 */
+		kit->cursor.flags |= __SCX_DSQ_ITER_DRAINED;
 	}
 
 	raw_spin_unlock_irqrestore(&kit->dsq->lock, flags);
-- 
2.53.0



