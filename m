Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411737;
	b=0LAHx/4I3ZnjLYYsxjLcEUC6nWKlrJs7CMh9mwve24d1w1Yg9QtDiEqFbAX+EEAucpaR
	 Ho/kBpL+ebGOkVhEVVn/x8YgTwLhyDOeQIcdko6P3sG8zKvSm1b7Y6rckhrnQkxypU2mJ
	 VPtUkiKNwmwJ7TU6D7mgX5R6iiU+xJVyuY+WA0CMIluqE/nQbmyFXKALb5ahFHWXdGXw1
	 3xagILwBviHqAiIS1rpTjSROv27SV7q7T2XBTsSBP29cVgHbckMfS4FvvmFMXZjPoloLx
	 qkrASbQNaLIxHBtB+OyaA7Um1v8J6DzhpdAmc6U7LdLiBt8PgB8n/E0VtosEmdGg9wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411737;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YT3z3Ba2NX9DYf2HLhZjVgLUQblowgGaefz//8dsh8w=;
	b=X2gvAJaYi6aVcTgH2zRHI/Z+DC3yw0HFx6LOgKv+iEILXVHM+BEYKkrrUiqlA4L6CNRz
	 Xmw+cPiN3oEdbo9xdV6PDmVq5H9Ptf8eFmckFGA94xvjh+WFSsINBzB4RDuJ2N2zCao4A
	 K5ofHXb7G9VMtOsDtMJxB0V2f44g8m1kcMVpKnV5D/ymnk7i64MEFhbxcOgCig140Pklm
	 yttbW4O3ltckkNlwQyCBNVNqxNaEspYuD1e5m7x5WMDq0IqOaR65W1VD68hzF9bsoq9CJ
	 xTa6X7Ca/7dc3P8pcZljBB50BayM5lraSPdk0oBjOqsM0GMqkEymDHV8IgPmIDey2fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CL4tL6sT;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15FB3606A33F
	for <patches@lists.linux.dev>; Fri,  4 Dec 2026 19:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15FB3606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CL4tL6sT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796411737; x=1827947737;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=YT3z3Ba2NX9DYf2HLhZjVgLUQblowgGaefz//8dsh8w=;
  b=CL4tL6sT6rpOFi3Idf1HOkmzsv+46AtR8/BXmRA7RytkEYbh1r1VboPN
   vHvNbkPZ6h8qFl5Wl2XxuEo6lAa6jYy75ax0yVphvA+adSCyJ6ipPoqjC
   Lvrd3hBWkpXqKd5Dr9scl7Ao0vXBnC8IGuaB3EVl//KXeZbYzw+U6rc3Q
   LF6aaV5TQp6XmXU6GdzjypWbn0iLOpkYgNJVqk3pYdDP+9Nvhf+wK4ZWT
   hsH9L2+EbwpckueTec4j1wv+tpE8TjEu/s7ZjQG+i66RlYF/AExwW1Jm/
   tUa1ZzNgTGXvUiVDZdjKcI4h2voZ/h1TUjG8k8I3bVHGURSRfZSuAFFYY
   A==;
X-CSE-ConnectionGUID: WjBXGRdWSqqCYyGH8mI7Ow==
X-CSE-MsgGUID: kim+zqCvQYiHK1lTF6SmTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5410901"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5410901"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:15:36 -0800
X-CSE-ConnectionGUID: C/AtTMA+TwCr5FEQ5u2/yQ==
X-CSE-MsgGUID: 4SHBtxpSRJWx0MA6U8xWIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15793150"
Received: from rchatre-desk1.jf.intel.com ([10.165.154.99])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:15:36 -0800
From: Reinette Chatre <reinette.chatre@intel.com>
To: kees@kernel.org,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	david@kernel.org,
	ljs@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	surenb@google.com,
	mhocko@suse.com,
	tony.luck@intel.com,
	ben.horgan@arm.com,
	bp@alien8.de,
	tglx@linutronix.de,
	dave.hansen@linux.intel.com,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	jedrzej.wasiukiewicz@intel.com
Cc: fenghuay@nvidia.com,
	peternewman@google.com,
	yu.c.chen@intel.com,
	x86@kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	patches@lists.linux.dev,
	reinette.chatre@intel.com
Subject: [PATCH v2 3/4] arm,x86/resctrl: Assert tasklist_lock is held when setting CLOSID and RMID
Date: Fri,  4 Dec 2026 11:15:15 -0800
Message-ID: <b0b5078b1511c0cc0ffbb3ed70bc7341e9090a53.1796411500.git.reinette.chatre@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796411500.git.reinette.chatre@intel.com>
References: <cover.1796411500.git.reinette.chatre@intel.com>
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

resctrl_arch_set_closid_rmid() assigns a task's CLOSID and RMID. All of
its callers hold tasklist_lock for read, which is what lets
resctrl_copy_process() read both values as intended.

Each architecture declares resctrl_arch_set_closid_rmid() itself, so
there is no shared declaration in which to record that requirement.
Record it in the implementations instead.

Signed-off-by: Reinette Chatre <reinette.chatre@intel.com>
---
 arch/x86/include/asm/resctrl.h | 4 ++++
 drivers/resctrl/mpam_resctrl.c | 2 ++
 2 files changed, 6 insertions(+)

diff --git a/arch/x86/include/asm/resctrl.h b/arch/x86/include/asm/resctrl.h
index 199ca9af0089..48bf22fb6b47 100644
--- a/arch/x86/include/asm/resctrl.h
+++ b/arch/x86/include/asm/resctrl.h
@@ -5,9 +5,11 @@
 #ifdef CONFIG_X86_CPU_RESCTRL
 
 #include <linux/jump_label.h>
+#include <linux/lockdep.h>
 #include <linux/percpu.h>
 #include <linux/resctrl_types.h>
 #include <linux/sched.h>
+#include <linux/sched/task.h>
 
 #include <asm/msr.h>
 
@@ -149,6 +151,8 @@ static inline void resctrl_arch_set_cpu_default_closid_rmid(int cpu, u32 closid,
 static inline void resctrl_arch_set_closid_rmid(struct task_struct *tsk,
 						u32 closid, u32 rmid)
 {
+	lockdep_assert_held(&tasklist_lock);
+
 	WRITE_ONCE(tsk->closid, closid);
 	WRITE_ONCE(tsk->rmid, rmid);
 }
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 5468367776e2..a5f66bf761c2 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -332,6 +332,8 @@ void resctrl_arch_sync_cpu_closid_rmid(void *info)
 
 void resctrl_arch_set_closid_rmid(struct task_struct *tsk, u32 closid, u32 rmid)
 {
+	lockdep_assert_held(&tasklist_lock);
+
 	WARN_ON_ONCE(closid > U16_MAX);
 	WARN_ON_ONCE(rmid > U8_MAX);
 
-- 
2.56.0

