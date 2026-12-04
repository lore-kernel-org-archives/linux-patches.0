Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383564;
	b=TbNrU3uSQEPpwXQ1xwAxF63oRn8zlW4eItej+Nyx21efgYJFjr9EQQjNTqPvMCGsSv7U
	 VFyPDTqTgTo43PkhX7OgVzZlnAHmTZXKK3fXTVK6f2zx1Tco18qiYIZYrbV5BOm1I9Y1Q
	 26iQuqBpgnD3RPsZWHTrrga4n1FXzES7w2Kd/qFS/IOgfoMZeGSxO/WEQecQkMSwSyehE
	 aOcu2+n675o4yrQ/XeTDJWOBls+qmjCbDcAIqrZsrJx3XQBLNYr0/wpn+hat3ynyhXp5r
	 9mcfJrehcxBFs2ieS6ZFnEtwNdUnETiM7BFHkg0k8YMou5TFplLLpgKHI6AK2ijfzKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383564;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=INww12i3Rk87eDBFwHu4Gpo8t+xIpgAwBwXBIwXvNs0=;
	b=3oaWMP0qGU6a3+0X54R23E1upkXl5x94X8ypd9ean0pmxPwJfRpe7Dy85CmR+SP+lXWc
	 cRrDhHa/R7PSsgqpiMzyIrkhmKCwlnTNgj6Ugsi5AwYAdD7b2QDrakw9q86ekGrBHPIIu
	 /kJFsrDBk8hpHJllHIi5JkZazxGME2klBw7jhcyTsrbgEm1LMlKe34JYg6g63+P9rtMFy
	 FdXPSV2fbNvgn6RtRufwsV5wZRhlVu1I3DW9sjZvNQ96D5tckha4A8/9pZJPSyvWuzZPn
	 bZyWhaYrPjfbGLT7fC7AIGOgv8W12yNYwMk2VsKoH4qOIBRYN1xsSD8wdFW/i1vtWpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uKpHIUmx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6F0606A332;
	Fri,  4 Dec 2026 11:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uKpHIUmx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 075401F000C2;
	Fri,  4 Dec 2026 11:26:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383564;
	bh=INww12i3Rk87eDBFwHu4Gpo8t+xIpgAwBwXBIwXvNs0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uKpHIUmxXfMFW6jhrezZOiW8Wxo7MTS8w4fsvJN3gpyIK/knRGDj+sKy5EAZGus9g
	 4vE2ZA4IZnnFDV84NoxYwezYCzB2/FeVGHUFXvfM4XtKrnDSebx4cmFbOOqI4Iz4b/
	 qQUBpXYcs9eFl4tH63A9ADLN1nxtpaXq9W69QhcU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 273/555] workqueue: Skip redundant unbound updates during CPU bringup
Date: Fri,  4 Dec 2026 19:05:16 +0900
Message-ID: <20261204100619.553355856@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/workqueue.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index f6dde83c9466f..9ac39907627e7 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -6714,6 +6714,14 @@ int workqueue_online_cpu(unsigned int cpu)
 		mutex_unlock(&wq_pool_attach_mutex);
 	}
 
+	/*
+	 * Before topology initialization, the SYSTEM pod covers all possible
+	 * CPUs, so CPU onlining does not require updating pwq mappings.
+	 * wq_update_node_max_active() also returns early at this stage.
+	 */
+	if (!wq_topo_initialized)
+		goto out_unlock;
+
 	/* update pod affinity of unbound workqueues */
 	list_for_each_entry(wq, &workqueues, list) {
 		struct workqueue_attrs *attrs = wq->unbound_attrs;
@@ -6731,6 +6739,7 @@ int workqueue_online_cpu(unsigned int cpu)
 		}
 	}
 
+out_unlock:
 	mutex_unlock(&wq_pool_mutex);
 	return 0;
 }
-- 
2.53.0



