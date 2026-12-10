Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913102;
	b=zPLBBuVsCHB+2yUCITA8A+WWhAU/0WGhklBYCEb2pmdiHmvL1jB1WfhJBGPa0TaIkws/
	 KNFGhHZECDcHlzhBwgap2KRwFa2Yu0lYRR64jer7tcPY6htv54ba79QuMbVDqhTwmgqFr
	 Elv/KPcT+Z7KELt2P1qhHOpEpHt9gW6Pz7oXEan+Wh4kEdt+eccFIfgjMkfNpNZno5qdG
	 Z3VlmR8cdbPRbmLlxHy/XuFtaZwTjuw9ImjeU24PrHxIGwEVMVis2MCFj0/YaAlOEVI8u
	 vXlIlzu1l99t/UM8nqyzsX8KnOX2pLY/c/3fl3eNpJftLBfhgEr/5jYEwG9ycm9BYbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913102;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ENEzs08S9tspffx8W/WzwYkEabmylEzpzu27A00I4Ek=;
	b=y4+zjW9HCnra6tUGHrxbiDIpy3qxVcNtwP9AV697ozuRpFx8dSQbounNjPmxzEBguCX+
	 Iczp3rKO8OnxyJ8pJ53Ybkpq8qoAN4z+EzcHSW6/ySSc6vjp70YdRa5EwXr4hvkVa44I8
	 Et3fs2r4IE/U9DHPQOqPDqCqYTm0DWQujSO71J7UkDzESZBPT+McRzEd8+taRKO3rU64N
	 gbuawrdbOPAxUXuFBR4DyiZjHCuEc+BKn76auDLskzEoVYRG0sgnUnxj/Pfs1BVaRvxHj
	 Dq4i2nU7NV8gqrGwoBZ7DTmsC3c5jPxKSWJXH/OcJHeIMr/RrcJTLMIMvKQ/lcK0OEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mt46oR0K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D245606A31D;
	Thu, 10 Dec 2026 14:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mt46oR0K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 595B11F00936;
	Thu, 10 Dec 2026 14:31:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913101;
	bh=ENEzs08S9tspffx8W/WzwYkEabmylEzpzu27A00I4Ek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mt46oR0KRndc2KBt/zFNOeqDAENqwlvPtndrW0+uwVMy7csC1q7SZMLIObIi71U96
	 5Xxmz1k/hcJ8saNutsbyKNVtkvLi7LQvaB3eYplpNoKcYN5Yu3kYyuIEP/4hl51u56
	 PZfmzdA9daVlad2hUQpoE3Hqi+avQp7N7AZ7qrWc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Waiman Long <longman@redhat.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 356/588] cgroup/cpuset: Protect current->mems_allowed read in cpuset_fork()
Date: Thu, 10 Dec 2026 14:37:08 +0100
Message-ID: <20261210134041.110670118@linuxfoundation.org>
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
[ sashal: adapted if (cs == oldcs) context to the tree's existing if (same_cs) condition; the fix itself is unchanged. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/cgroup/cpuset.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 60e650ff5e623..a2e9b5ccabc7c 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -4016,11 +4016,20 @@ static void cpuset_fork(struct task_struct *task)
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



