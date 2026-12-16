Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434625;
	b=2uXZ3yIVkH3jh7yKGzpKhaOMf3WVF1aWne9RSd9PlL75XHfP/KHpu8JjESTHqxKJvTSp
	 w9gwBift1IyvnDdQUH5ZPjG9TzGYkCACgxoc3/uNnAg/AIltlfBRNpiK7CXmsyZoqGi+u
	 Wv32e+b/jwkl8ko4orKsK8RyfgYrOXaTVb0zST8+BnKHjv1IDX5EQL3af1zOA8hNYJdYZ
	 6aNkE9T7nKVm/LURivl6q7dpvauL7C8OhI4iNEXxrBitUlw6okJJL4GkBLtO0zZcZLozN
	 f1Kn9hMVB/neVY+/f0D3N8JbK3EW1hUgLlejQprOVoFn+BNEowPlgLRcbIdirrDQ0Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434625;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R9zf622mBy8ZkplLHk6zOuKijU5klfBKCKw5Y9JNEhU=;
	b=h9QrhL0En/7eROXFqSNTI14q63lt/ixGYTvMoMrHVxxy/g4EMfKuBeG/KoqzONPb+eQm
	 HSLsbhMF6Indxy129aFppN/WuRkGq7kZIx5vi+ZjsPCDU7jfAaJk6MQzpILBbp4AF3egQ
	 Cq9OPoBp8iPy29i1tezhh9TSX1+p0lQNmycxddCQ3sICpWp18s5ZBx/bDaRuEsLn9adWJ
	 79g+l0mxQ3Ph2WAyf+WDBy2F/8PI5wFWfsDqEDWFPouwiUcfOGhHl3F9UxJ7SUkvuzTyu
	 GSCjlK6hFbVPbW8/jTUxdBMd6PpGrVzAa0MSbURfAde+mLk19LJKbbW+uCRLLap80Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FBWssvO2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77FE4606A327;
	Wed, 16 Dec 2026 15:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FBWssvO2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D360F1F01569;
	Wed, 16 Dec 2026 15:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434625;
	bh=R9zf622mBy8ZkplLHk6zOuKijU5klfBKCKw5Y9JNEhU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FBWssvO2GAIONoII7zuLTB8l1c8dyEXu/rPu/TLnuni4Sgo0eTmww/7NF23U8NMjF
	 bv487/WgHhLW9vM15Yxgod/hQ7mJWrwBCR0O/Q5S/fn6/AfkaFsx8uzW0ikjNl0BLa
	 yCbOPblkVPJfJDWwiEZBiDjXNhNMxlwuRbl7+bgc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Chen Yu <yu.c.chen@intel.com>,
	Christian Loehle <christian.loehle@arm.com>,
	Alexey Charkov <alchark@flipper.net>,
	Vlad Poenaru <vlad.wing@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0373/1124] sched/fair: Fix h_nr_runnable leak in dequeue_hierarchy()
Date: Wed, 16 Dec 2026 15:41:54 +0100
Message-ID: <20261216145351.756896520@linuxfoundation.org>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

[ Upstream commit 029fd68a263364583b6f9b34d22761acf0a3940c ]

Commit 486c3d06b902 ("sched/fair: Avoid transient double accounting
for delayed tasks") changed the h_nr_runnable logic in
dequeue_hierarchy() from "set to 1 unless delayed" to "set to 0 if
delayed", but left the initialiser at 0:

	int h_nr_runnable = 0;
	...
	if (se->sched_delayed)
		h_nr_runnable = 0;

h_nr_runnable is therefore always 0, so dequeuing a task that is not
delayed no longer decrements cfs_rq->h_nr_runnable. The count only
grows, which inflates se->runnable_weight and skews PELT runnable_avg
and load balancing.

Initialise h_nr_runnable to 1 so that only delayed tasks, which
set_delayed() has already accounted for, skip the decrement.

Fixes: 486c3d06b902 ("sched/fair: Avoid transient double accounting for delayed tasks")
Closes: https://lore.kernel.org/oe-lkp/202611230853.e2e6401-lkp@intel.com
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: K Prateek Nayak <kprateek.nayak@amd.com>
Tested-by: Chen Yu <yu.c.chen@intel.com>
Tested-by: Christian Loehle <christian.loehle@arm.com>
Tested-by: Alexey Charkov <alchark@flipper.net>
Tested-by: Vlad Poenaru <vlad.wing@gmail.com>
Link: https://patch.msgid.link/20261123001213.7609-1-prabhakar.mahadev-lad.rj@bp.renesas.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/fair.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index df9a38cdfd6a0..f13a546a1f9a7 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -8291,7 +8291,7 @@ static void dequeue_hierarchy(struct task_struct *p, int flags)
 {
 	struct sched_entity *se = &p->se;
 	bool task_throttled = flags & DEQUEUE_THROTTLE;
-	int h_nr_runnable = 0;
+	int h_nr_runnable = 1;
 	int h_nr_idle = task_has_idle_policy(p);
 	bool dequeue = true;
 
-- 
2.53.0



