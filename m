Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916405;
	b=BGE3FEEJb0MSirZHHrW9WLHxEMqVqfCPcJbUbq9g58sC1CZmPbeH3oR6rhVkGDuKdl8Q
	 eqUVQKDiI09bMZe0GkiiNvOOtaFnrtqr/Bh4YJiBTs9TNgWi/lixvyqtdZiLgeCwVxd7A
	 35zboM8FZt+dUis5wgRWzKRtzzBi0R260YKwFh0swk+J49WBadB2dUCJQqmNqe55wbxe1
	 WZ82gttVLzga+doJFccQ2UUhLU4dMxBc2iSFdilGTOZmwIHYpcAKB0npGDm+h3ySMNQ0T
	 VGWy53ZLQ2IamMYNUdTOqpfuAoFJFWcazarEu9JoVP4ldBQoGi4sJEB3ebfgSSybrww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916405;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jqEatldSIUz25MorKwaDeHoiqDFUdGkLJutBXCNEXg0=;
	b=uzDuT4y4nu6oEhKvv5H+v1RgCdfaOlq2yJWZKDdNJwNF2/xAwdoovnIdop//3azGL0wM
	 E89iuZACNnEBLTc4AGugRHQ+3iEwlaJ+zSiYkyOC6W1pwKIVC/gseq6sL8qMX8Pc/1PhP
	 IMbMlscA9BoqcSsW3wZQbO048oFk6Do5E8VO3SB6+8CdN2To8FSB1BlJwRB2sf+nEnRMj
	 wbX8Wkvm3k+VbII3/+YB5AdG3Aq8o/9v/7qzbND9jcuWNOL0jRxC314hfQ8sM6sP5CaJU
	 4TQ0xq9quiAJILP2igMFNSw62QKxZd3DnRzWhdpqth/7+OAI1VLogII0vismtqwvYSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="q/SbTWdm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA1B5606A31A;
	Thu, 10 Dec 2026 15:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q/SbTWdm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DB3F1F00936;
	Thu, 10 Dec 2026 15:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916405;
	bh=jqEatldSIUz25MorKwaDeHoiqDFUdGkLJutBXCNEXg0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=q/SbTWdm66BBpcyLGbURlmcTqV4Z+MJ0UB8mCQ1ngxkaLG97X1mN04hK1E54M41Af
	 ecjdPbzW6OBJVAgbKHvaQG3uQ7SpYPQtQViePrJuIdlSHDE1d60NYbnk8OkAHtGuiI
	 kbS6XDkfgfjmuhvqQKSrK88f19/9pnQvy+IoDQt0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 365/502] workqueue: Skip redundant unbound updates during CPU bringup
Date: Thu, 10 Dec 2026 14:38:33 +0100
Message-ID: <20261210134032.839760508@linuxfoundation.org>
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

From: Saurabh Sengar <ssengar@linux.microsoft.com>

[ Upstream commit edf1066ba69c89c42c3007e4230c7b9cb13405a8 ]

Before workqueue_init_topology(), all CPUs share the SYSTEM pod,
which contains every possible CPU. The effective cpumask and the
per-pod cpumask of an unbound workqueue are therefore identical,
regardless of which CPUs are online.

During this stage, workqueue_online_cpu() walks every possible CPU for
every unbound workqueue each time a secondary CPU comes online. The
pwq mappings cannot change yet, so this repeats redundant work that
scales quadratically with CPU count.

On a 640-vCPU Hyper-V VM, each of the 639 secondary CPU-online
callbacks walks all 640 possible CPUs for each of the 8 unbound
workqueues, giving 3,271,680 unbound_wq_update_pwq() calls that took
about 975 ms in total.

Skip these updates until workqueue_init_topology(). The pwq mappings
already match the effective cpumask, and wq_update_node_max_active()
does nothing before topology initialization. workqueue_init_topology()
will apply the topology-specific mappings and node limits once ready.

Keep worker rebinding and restoration of unbound worker affinity before
the guard. CPU hotplug after topology initialization is unchanged.

On the same VM running a v7.3 kernel, smp_init() took 1054 ms with this
change, compared to 2008 ms without it, a 47.5% reduction.

                                 Before    After    Reduction
  smp_init()                     2008 ms   1054 ms      47.5%

Fixes: 84193c07105c ("workqueue: Generalize unbound CPU pods")
Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
[ sashal: Added the missing wq_topo_initialized flag and set it under wq_pool_mutex after all pod types are initialized. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/workqueue.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index 66baaf1babe47..e467eb2488e76 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -368,6 +368,7 @@ static bool wq_power_efficient = IS_ENABLED(CONFIG_WQ_POWER_EFFICIENT_DEFAULT);
 module_param_named(power_efficient, wq_power_efficient, bool, 0444);
 
 static bool wq_online;			/* can kworkers be created yet? */
+static bool wq_topo_initialized __read_mostly;
 
 /* buf for wq_update_unbound_pod_attrs(), protected by CPU hotplug exclusion */
 static struct workqueue_attrs *wq_update_pod_attrs_buf;
@@ -5645,6 +5646,13 @@ int workqueue_online_cpu(unsigned int cpu)
 		mutex_unlock(&wq_pool_attach_mutex);
 	}
 
+	/*
+	 * Before topology initialization, the SYSTEM pod covers all possible
+	 * CPUs, so CPU onlining does not require updating pwq mappings.
+	 */
+	if (!wq_topo_initialized)
+		goto out_unlock;
+
 	/* update pod affinity of unbound workqueues */
 	list_for_each_entry(wq, &workqueues, list) {
 		struct workqueue_attrs *attrs = wq->unbound_attrs;
@@ -5658,6 +5666,7 @@ int workqueue_online_cpu(unsigned int cpu)
 		}
 	}
 
+out_unlock:
 	mutex_unlock(&wq_pool_mutex);
 	return 0;
 }
@@ -6893,6 +6902,7 @@ void __init workqueue_init_topology(void)
 	init_pod_type(&wq_pod_types[WQ_AFFN_NUMA], cpus_share_numa);
 
 	mutex_lock(&wq_pool_mutex);
+	wq_topo_initialized = true;
 
 	/*
 	 * Workqueues allocated earlier would have all CPUs sharing the default
-- 
2.53.0



