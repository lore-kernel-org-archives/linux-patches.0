Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916243;
	b=noNTHD825bzOvNV4C27KXuL7Z/vjLP74eOcqjFA7Xd+7wD1Lwa9dTwXwcl56AqlO9UYw
	 emmFNn0KCg9eBwKfDAC/KfzpmsM+W6rak1BItZpSAXtQTYV58yy7RzJAML8upyW0jtrnw
	 4PyWMxUpBdMUrBUH9BV5MrKepa6srcBEM/2VfG8l0RlK2zN9+31SRaswIk+xrwraFwuY/
	 az2yI58805zOjAUtXS6wK8W2R+Vncjt1P7aEeWh38S/28HtaXpOmWoty6E660NXHL7FVZ
	 Mp/fizheY0G3nN1XnLmmuxBKxIRJVO7Vlm6X/gwH0TmZoh5fZ++6aou2E8x5FLdarsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916243;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HeYKLXC5jEcYurb6UDNN1h7PnZQNeUyHJH3vdxFSUxo=;
	b=cMIJTPJi6wTgvGdI4EpXsEDD95Gche4+Q8qrXU82ikhRCTtgU6snLaUGekHpjF0pEdry
	 PdrE2+Z3W//hO9/fc+xJVl15d+wR8McOqMGaC3DoRkIbTxJXh84ZNzVZ5ornGf7RqcBE3
	 R1upqmQ8eweNnP+bkNkrpoa7h5FZaMy/XY4mfDfibBf1bUtggGgCuBiC2ed8tj21MlxT6
	 C4jZQbl9zFiL8jEvrqZdEPq/LkNMfRqXAzlbrDaZObkG7AaCucR9HJtuEUNLIKDClDzOz
	 NWXO7ikW/qebhyjDkv83ize4WpvEVjhvzOPXKOwbkDB5LHrqu7AKAbZZH67S9kve0Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QNpiux79;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A664606A31A;
	Thu, 10 Dec 2026 15:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QNpiux79
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 482551F0092B;
	Thu, 10 Dec 2026 15:24:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916243;
	bh=HeYKLXC5jEcYurb6UDNN1h7PnZQNeUyHJH3vdxFSUxo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QNpiux79aXH5LNlNnN25xJoUA5z+CHwInIcj8Ep7+8ikr5aFhUTzvhjV6rm8jN35K
	 KPDLlXvkN8ch+yxu2AUgBMZVUG01HWcPsnSST/pkNEf/l3GW+WQUoFIhMD8b7zCrdk
	 ek16khdD5GwRN9plQlocUcvoHZfmtFFWlmaFGx8I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Waiman Long <longman@redhat.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 307/502] cgroup/cpuset: Protect current->mems_allowed read in cpuset_fork()
Date: Thu, 10 Dec 2026 14:37:35 +0100
Message-ID: <20261210134031.320922887@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
[ sashal: Used same_cs in place of the direct cs == oldcs test so the comparison stays under the RCU read lock. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/cgroup/cpuset.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index ad1727f3390e7..9b7fa85cbe54c 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -3291,11 +3291,20 @@ static void cpuset_fork(struct task_struct *task)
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



