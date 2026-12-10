Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913121;
	b=B2c8XYdlzado3d+DeA55XOOlljcbImSoRTmHmndt8+K3qeZ2yTl6UJJHGSM/q/AifeyV
	 Jg2FlhMIwsZheHUdWkzGoL4DXgJbzuHMlqyKwMER//TGHx1fsKvGEB0UcUsC05zdxgHK3
	 3TRT08Gi05CmEji75YmML7uJ4hyPVJqeVGUZlxOskS6mjxjRYYwYMCaebbzJdcPR1D6YC
	 +X0Ei9pBUhq34mEiw9+C6l5/50DCKTk7eIU8DomrJd8t2wJUgb+h90K2nXiOj5LZTkLEq
	 fQ1x4zqczHHPhR0o7NelpIkoyfqD1DhwTyfCpac9/Do1Ag4wPHzrdQvTonF+JNOM3PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913121;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Pq3ClIvKXXq5XcAPlYQRIBYT9Ke3YQ5x/2JIhg0tUhY=;
	b=w70vlnyaTIOnL8qdbjYc1QI7YqKBsK1VfNj0nwmAoDZsgNosWvHC7O+afyUM4c0i94zY
	 73VXa8f2rlkTHpmA5M16HxWtMm9CT5x+S1tC8WsuNUVp2Cce6u76iJAV0oIbZxauECNU5
	 EPZwvONKnqCSBslcjFqRyyt1NaOSRGnGknpgc7uBALpj3iwQQU4TErkQWjc1vJLOae0qA
	 5HIp4lo8lVhqiU8fqIQO4+GSuvsEwexYjrUS2uOl+7lzN4GujmIn/1EDwubUbm8DJOvWV
	 ZP/s0DBv8lrdi67INL9Sw5syeAIotZoUpj+os/KFsqcfJsD+jtl6fd8uZOjFUGPMa0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BRzYDj81;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D10BF606A31A;
	Thu, 10 Dec 2026 14:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BRzYDj81
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E4781F0092B;
	Thu, 10 Dec 2026 14:32:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913121;
	bh=Pq3ClIvKXXq5XcAPlYQRIBYT9Ke3YQ5x/2JIhg0tUhY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BRzYDj81dFzgJeiGjTQj7YfBEUpXq+Ut6Cu+36daTO20TPtBM4RAPgwKmzyUeNieD
	 bZt0w5qzmlOdFI5lh1TOrfLU4iY5XAYm+XXb90Y1BbXxbUePxnlCO6ZsbUUz0xiVuR
	 QtEUUUDya6ncbWf/YgnP/WP6gh8wYMMzGqVE04wU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Waiman Long <longman@redhat.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Ridong Chen <ridong.chen@linux.dev>,
	Guopeng Zhang <zhangguopeng@kylinos.cn>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 402/588] tick/sched: Make tick_nohz_full_mask and HK_TYPE_KERNEL_NOISE cpumask consistent
Date: Thu, 10 Dec 2026 14:37:54 +0100
Message-ID: <20261210134042.206119494@linuxfoundation.org>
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

[ Upstream commit 884e88175b95a03ea9f4dc8c89acca5d5b33cbd2 ]

When the nohz_full boot parameter is first set, the cpu list parameter is
passed directly to tick_nohz_full_setup() to set up tick_nohz_full_mask
cpumask. Then the HK_TYPE_KERNEL_NOISE cpumask will be set up as the
inverse of given cpu list parameter. Some of the timer code and RCU
uses tick_nohz_full_mask directly while other timer code, scheduler
and other subsystems use the HK_TYPE_KERNEL_NOISE cpumask.

With CONFIG_PM_SLEEP_SMP && !CONFIG_PM_SLEEP_SMP_NONZERO_CPU config
options, the boot CPU will be cleared from tick_nohz_full_mask if set
while the corresponding HK_TYPE_KERNEL_NOISE cpumask isn't touched.
The nohz_full entry in kernel-parameters.txt does state that the boot
CPU will be forced outside the range to maintain the timekeeping. So it
makes sense that the HK_TYPE_KERNEL_NOISE should be modified accordingly.

Fix this inconsistency problem by adding a new cpumask_set_cpu() init
function to be called by tick_nohz_init() when the boot CPU is cleared
from tick_nohz_full_mask.

In the special case that "nohz_full=0" and CPU 0 is cleared in
tick_nohz_init(), tick_nohz_full_running will be set to false. However,
housekeeping_enabled(HK_TYPE_KERNEL_NOISE) will stil be true with
housekeeping_cpumask(HK_TYPE_KERNEL_NOISE) equal to cpu_possible_mask.
So some unneeded code paths will be activated, but no harm will be done
other than wasting some CPU cycles.

Another problem that needs further thought but is not handled in
this patch is when arch_irq_work_has_interrupt() turns out to be
false. When this happens, tick_nohz_full_mask will be cleared and
tick_nohz_full_running will be set back to false in tick_nohz_init().

PM_SLEEP_SMP_NONZERO_CPU depends on ARCH_SUSPEND_NONZERO_CPU which can
only be set for the PowerPC architecture. Moreover CONFIG_PM_SLEEP_SMP is
on by default, it means most kernels will not allow CPU 0 to be set in
the tick_nohz_full_mask and hence should be set in HK_TYPE_KERNEL_NOISE
cpumask.

Fixes: 6f1982fedd59 ("sched/isolation: Handle the nohz_full= parameter")
Signed-off-by: Waiman Long <longman@redhat.com>
Reviewed-by: Frederic Weisbecker <frederic@kernel.org>
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Acked-by: Guopeng Zhang <zhangguopeng@kylinos.cn>
Tested-by: Guopeng Zhang <zhangguopeng@kylinos.cn>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/sched/isolation.h |  2 ++
 kernel/sched/isolation.c        | 11 +++++++++++
 kernel/time/tick-sched.c        |  6 ++++++
 3 files changed, 19 insertions(+)

diff --git a/include/linux/sched/isolation.h b/include/linux/sched/isolation.h
index d8501f4709b58..39f2539d27aed 100644
--- a/include/linux/sched/isolation.h
+++ b/include/linux/sched/isolation.h
@@ -31,6 +31,7 @@ extern const struct cpumask *housekeeping_cpumask(enum hk_type type);
 extern bool housekeeping_enabled(enum hk_type type);
 extern void housekeeping_affine(struct task_struct *t, enum hk_type type);
 extern bool housekeeping_test_cpu(int cpu, enum hk_type type);
+extern void __init housekeeping_set_cpu(int cpu, enum hk_type type);
 extern void __init housekeeping_init(void);
 
 #else
@@ -58,6 +59,7 @@ static inline bool housekeeping_test_cpu(int cpu, enum hk_type type)
 	return true;
 }
 
+static inline void housekeeping_set_cpu(int cpu, enum hk_type type) { }
 static inline void housekeeping_init(void) { }
 #endif /* CONFIG_CPU_ISOLATION */
 
diff --git a/kernel/sched/isolation.c b/kernel/sched/isolation.c
index a4cf17b1fab06..e2e58114812a5 100644
--- a/kernel/sched/isolation.c
+++ b/kernel/sched/isolation.c
@@ -84,6 +84,17 @@ bool housekeeping_test_cpu(int cpu, enum hk_type type)
 }
 EXPORT_SYMBOL_GPL(housekeeping_test_cpu);
 
+void __init housekeeping_set_cpu(int cpu, enum hk_type type)
+{
+	/* Only CPU setting of HK_TYPE_KERNEL_NOISE is currently supported */
+	if (type != HK_TYPE_KERNEL_NOISE)
+		return;
+
+	if (static_branch_unlikely(&housekeeping_overridden) &&
+	    (housekeeping.flags & BIT(type)))
+		cpumask_set_cpu(cpu, housekeeping.cpumasks[type]);
+}
+
 void __init housekeeping_init(void)
 {
 	enum hk_type type;
diff --git a/kernel/time/tick-sched.c b/kernel/time/tick-sched.c
index ea0e7354930a4..04fde266218d6 100644
--- a/kernel/time/tick-sched.c
+++ b/kernel/time/tick-sched.c
@@ -22,6 +22,7 @@
 #include <linux/sched/stat.h>
 #include <linux/sched/nohz.h>
 #include <linux/sched/loadavg.h>
+#include <linux/sched/isolation.h>
 #include <linux/module.h>
 #include <linux/irq_work.h>
 #include <linux/posix-timers.h>
@@ -660,6 +661,11 @@ void __init tick_nohz_init(void)
 			pr_warn("NO_HZ: Clearing %d from nohz_full range "
 				"for timekeeping\n", cpu);
 			cpumask_clear_cpu(cpu, tick_nohz_full_mask);
+			housekeeping_set_cpu(cpu, HK_TYPE_KERNEL_NOISE);
+			if (cpumask_empty(tick_nohz_full_mask)) {
+				tick_nohz_full_running = false;
+				return;
+			}
 		}
 	}
 
-- 
2.53.0



