Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917521;
	b=vrMP7vP44eE/XpmBYMn71KJsFjGD0Bcwm0LKxTAS2dS1IaF+5l2agtyyor22xnr+wWPA
	 PDCMTrzvv3PXVivumV9Wf6rulpO7zS0AY9Zz6XcBnmF+S2wa+whKcf8Bo53wyl9HxniGu
	 pt3D71j7YYK5yVZEMMJOam+KfOfl9bqJnFzFbzAoWt4fjdbIZ7EHO3QtY0udbGM3cyOL6
	 X7LamzZt4L/fW4KJmWJUZtsxIkqKTgUcVvDk3rFX6mYlyILInc9zhtGx7bZVuUYfAnOgA
	 2HZngoK6K4LS9KHlDKe+9QyD8iI7SCQh2rNcXsr7lYHvr4MNHmeQmFya/75hJYMDL4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917521;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XU7OrgJmFHXltPXkCPb5mwfwQatr5tGChJQ5EnPcqDc=;
	b=fk3il4AF37gN5d9KKlKhaKiyt0SIPsrGqP9vH++5hmP0um6VRSaHfRu+LShkP1kkM1fq
	 /PxjqQcPV+1UVBwURmajwoABeHfhoV/tvf60jmbvXFKMHJPfoKpWvEJsqQDONlWnA9m9W
	 Eb9I7jG/MrWRZAYcGR6JRY/UWUhjhnC5wBO7KwcVUzCBPr4CaX/D9X54VR7rvd8mFBZB/
	 L/IhNEcvMQGwuXNMD79x1l+3MmS7vEzF4m6VG9n8RYW3fp0KFe0iTxVqGfQzUKvNUWlSv
	 oPPx7JM2Q2XM8vHEiSLYRcyWB23NQRIkbv7rhQOmfhaQtjIYTapCxiOcGKS5Y2j5rCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CJW7XrN9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13535606A31D;
	Thu, 10 Dec 2026 15:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CJW7XrN9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 279831F0092B;
	Thu, 10 Dec 2026 15:45:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917520;
	bh=XU7OrgJmFHXltPXkCPb5mwfwQatr5tGChJQ5EnPcqDc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CJW7XrN9A9pck1aYk48fyugmPeNv+CLesrO4ODH1FomPBnRFqWpiJcKTyRV5SIX1W
	 d6G9utiPlduEccMrdlTBq1NOln1EXO5WW/WW2yDvgsYgE1njTAuheEHmUdFMsGitaj
	 AWiizhY2FFljdQSMO867DJ7XISCqEkGxWWoe5ZXE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Waiman Long <longman@redhat.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 258/443] cgroup/cpuset: Protect current->mems_allowed read in cpuset_fork()
Date: Thu, 10 Dec 2026 14:37:41 +0100
Message-ID: <20261210134026.974691062@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Waiman Long <longman@redhat.com>

[ Upstream commit a25cc4c75fdd8921f160bc3950665889eba7374b ]

Reading mems_allowed of the current task outside of cpuset_mutex critical
section should be protected by using mems_allowed_seq seqlock as the
nodemask can be updated concurrently leading to a torn read. Such
protection is currently not implemented in cpuset_fork() for the
!CLONE_INTO_CGROUP case. As a result, the child task may inherit an empty
or corrupted mems_allowed nodemask. This violates NUMA memory policy
constraints and causes subsequent page allocations to unconditionally
fail, potentially leading to crashes or spurious OOM killer invocations
for the child task.

Fix that by using a read_mems_allowed_begin/read_mems_allowed_retry()
loop to protect the mems_allowed read.

Fixes: 06f4e9489891 ("cpuset: make sure new tasks conform to the current config of the cpuset")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-601100b4-fa77-45fd-99f9-bfbd4385201f
Signed-off-by: Waiman Long <longman@redhat.com>
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Signed-off-by: Tejun Heo <tj@kernel.org>
[ sashal: Adapted the context line to this tree's same_cs variable (if (same_cs) {) instead of upstream's if (cs == oldcs) {. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/cgroup/cpuset.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 29307bf342695..4d363089fcfdb 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -3236,11 +3236,20 @@ static void cpuset_fork(struct task_struct *task)
 	rcu_read_unlock();
 
 	if (same_cs) {
+		unsigned int seq;
+
 		if (cs == &top_cpuset)
 			return;
 
 		set_cpus_allowed_ptr(task, current->cpus_ptr);
-		task->mems_allowed = current->mems_allowed;
+		/*
+		 * A cpuset.mems update can update current->mems_allowed
+		 * concurrently, so retry it again if it really happens.
+		 */
+		do {
+			seq = read_mems_allowed_begin();
+			task->mems_allowed = current->mems_allowed;
+		} while (read_mems_allowed_retry(seq));
 		return;
 	}
 
-- 
2.53.0



