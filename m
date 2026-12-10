Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914766;
	b=vzzLWYqBKU6goATA9o2fqXd/jswPB87tW3iNRZKXMYshjKeNsJ9fAyTdOrrQkBmVNycH
	 JjmwWJ2Nst0NiQIjcWddCSTWbdrcvUubEiw2Njo0yu454S54KI1TNyCM7YjRB+YJTG54S
	 t9ptFSUmvMH25kweuaIJqQQU6Lzm83IttJ7NoVq+1uRXifIeImrR+64PaXW0Wzp1n5U0d
	 PnDyBHvjPv4xnHEM9CkqrVvBp9zVR/S43YZbaYcOjy+Jx3huZeauazb0jRCj6oIX7XaZK
	 Uj/6DtSN9IJpxHMRjSg1oKGRpI1nugtCeoP+TyuBeeQb2HtKIouJ2vUqQ3izVnLZTgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914766;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=edIE1Y4hhh847jhFlM5kNY3HJL+Djgy1GqnrmTiQ9Nw=;
	b=mNYcGKOOxa2NxY9rPSwH8SnXIjw3pjb42Ey1glMthoiXFp4kTPnyoBT4oYUKyXcYCWGG
	 vGCgKFWlpVg2KjGaMQfMHdF8Vyk5c0ioU32WaJmKwXRD4Fh+G8k+7ux7ue27vnibvG6EM
	 b/Kt9klYoD21oM6u5cMOBUlWvNNS69q4sG/JKKKKXPFgXn3Ce0qg0EQaTsUVFvRMIsUtu
	 fDaPeCDxpdfA1lOs9caBAW4vb0GGvVayNcbj5WrcXtYsWC1QZBUrpdMUuZPrqbQtuSqym
	 TDUOz7UISRH16MTY6OEtgSkhOLG7ZzR4n+33o62dMsZP3kjTjrEZomJgQ3nxgKSEjrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FFI6KkDb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D29606A6AD;
	Thu, 10 Dec 2026 14:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FFI6KkDb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F53D1F0092B;
	Thu, 10 Dec 2026 14:59:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914766;
	bh=edIE1Y4hhh847jhFlM5kNY3HJL+Djgy1GqnrmTiQ9Nw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FFI6KkDbQ4p2IDL2YerStS0RiCJ1UdyEeqCNdlenVaI9wZXy9alvovfXKTLE2c4jD
	 7zGIIh/FMpa/WAjTrCb+LcB90nX4b0VMyPygIF1+fyF+5YUxHWpzWHdprYJEDz68va
	 cUmQiqNiycTtLR7toLmQTl2WQXJFMy6qK3DY+G+E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Waiman Long <longman@redhat.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 384/592] cgroup/cpuset: Protect current->mems_allowed read in cpuset_fork()
Date: Thu, 10 Dec 2026 14:37:35 +0100
Message-ID: <20261210134042.059672359@linuxfoundation.org>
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
[ sashal: Kept the existing same_cs check in cpuset_fork() in place of upstream's cs == oldcs comparison. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/cgroup/cpuset.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index a8024feac0bd6..5de39cc9b2d87 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -3727,11 +3727,20 @@ static void cpuset_fork(struct task_struct *task)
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



