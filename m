Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442191;
	b=KdTqRPg6suUsNcPY6qUZBNkHuCk+BWhBu2hOjYat3IQ+5dQPfJP+c4btRVVi9LZYJ3dv
	 SmXXzrjrEfSK1DwkdOm9bjKYQQQp2tUicHD+b/oGhkb2K9i0cqS/T9uZ8zxWz7gcEj1Al
	 HKRHeH5BAPaSsYoTKkANNpNUHZ5f2PRFQweN8vqmnYs1VobEjOmoM7UuhuToR+zThblT/
	 xTTbuW3gIK05bY9wHpsQ80Nj+xdWgKHYdphfF/tcJ6/caq14ndcoPIxEDiD9FM3XfeQf7
	 VDDMZoGatpc4sjGoUWKX/bykIfeYL6EYtvXP0F2YKxL8ywfQmFwieo6Kq3yDRsWmMeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442191;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KJsHF68xz9I6ttvVtDAWjBqNea0ongPzirx+r3QtB3E=;
	b=Km+QSMk4xnvBJ+7ZjQCpyHA/ksmA8N3hWPyypEI0q+PWRWLa6FvG06T2N0v/aRmbU1Rg
	 SXcLjl16Qaehl6Ja1s7/olje0lXvkAm2EQ1amuTIlgX5oabRmyg+o9Qum/dKegl09v0yR
	 VVY7rItSZiu+Cf1aLW7MT3KEJ167Xi1o0wEDfRCumvVpk3Ik851n/r4MYmKo4oknjMHLB
	 Chc5nGvHTTOO2xnHgcqp4rAXmwraMjp/Qr4DJh8IZIOFcHBfupH4Sjkkt9dcHrDQl9hjF
	 azhRz5A2OjxAEGyoGtLWHxPJMLy2jhH6f0D+jAqWiMkO65vP2ZykdwNcLGrvVZefy3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GpxCTdsm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E7BB606A326;
	Wed, 16 Dec 2026 17:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GpxCTdsm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A21B11F00936;
	Wed, 16 Dec 2026 17:29:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442191;
	bh=KJsHF68xz9I6ttvVtDAWjBqNea0ongPzirx+r3QtB3E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GpxCTdsmRoGj46sMZFMhyEXWy7aAxdxwcC2KWTmdM0fBtCOE9WGBJi5Hy4xi7N0sN
	 hXXWM8Pt0MMQ3wlPr9OVsESv/NIBlOQr3tMgCJnVwHisr1Po3w+vsFrzy6Cwpw5lwi
	 7H+FVxOxJ4hzLD3T89T/uWQBt3kFOEY9QbZYBy6o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.12 693/747] parisc: Dont sleep with pdc_lock held when taking down a CPU
Date: Wed, 16 Dec 2026 15:52:43 +0100
Message-ID: <20261216145323.983906967@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Matt Turner <mattst88@gmail.com>

commit 5b354368e9b4a0219a4c7585387048974e3627e1 upstream.

The firmware may need up to 8 seconds to move a CPU into the
rendezvous state, and no other PDC calls may be made meanwhile. So
__cpu_die() takes pdc_lock and arch_cpuhp_cleanup_dead_cpu() releases
it after waiting with schedule_timeout(). pdc_lock is a spinlock, so
this sleeps in atomic context, and when the task migrates while asleep
the lock is released on a different CPU than the one whose preempt
count it raised:

  BUG: scheduling while atomic: cr16-hp.sh/1660/0x00000002
  ...
  Preemption disabled at:
  pdc_cpu_rendezvous_lock+0x38/0x4c
  ...
  Backtrace:
   ...
   schedule_timeout+0xd8/0x240
   arch_cpuhp_cleanup_dead_cpu+0xc0/0xf4
   takedown_cpu+0x2a4/0x3f0
   cpuhp_invoke_callback+0x208/0x3d8
   __cpuhp_invoke_callback_range+0xbc/0x19c
   _cpu_down.constprop.0+0x368/0x5dc
   cpu_device_down+0x90/0xe8
   cpu_subsys_offline+0x30/0x44
   device_offline+0x1a8/0x334
   online_store+0xb4/0x274
   ...

  DEBUG_LOCKS_WARN_ON(pc - uval > pc)
  WARNING: kernel/sched/core.c:6092 at preempt_count_sub+0xd0/0x15c, CPU#0: cr16-hp.sh/1660
  ...
  Backtrace:
   _raw_spin_unlock+0x94/0xec
   pdc_cpu_rendezvous_unlock+0x38/0x4c
   arch_cpuhp_cleanup_dead_cpu+0xe0/0xf4
   takedown_cpu+0x2a4/0x3f0
   ...

The second warning turns lockdep off. On a C8000 that ran CPU hotplug
in a loop, the machine later hung in smp_call_function_many_cond().

Busy-wait with mdelay() instead. It keeps one CPU busy for the 8
seconds (2 on 32-bit) given to the firmware, but any other CPU
wanting PDC already has to spin on pdc_lock for that long.

Fixes: 88b3aac6228b ("parisc: Implement __cpu_die() and __cpu_disable() for CPU hotplugging")
Cc: stable@vger.kernel.org # v5.18+
Signed-off-by: Matt Turner <mattst88@gmail.com>
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/parisc/kernel/smp.c |    5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

--- a/arch/parisc/kernel/smp.c
+++ b/arch/parisc/kernel/smp.c
@@ -493,9 +493,8 @@ void arch_cpuhp_cleanup_dead_cpu(unsigne
 {
 	pr_info("CPU%u: is shutting down\n", cpu);
 
-	/* set task's state to interruptible sleep */
-	set_current_state(TASK_INTERRUPTIBLE);
-	schedule_timeout((IS_ENABLED(CONFIG_64BIT) ? 8:2) * HZ);
+	/* pdc_lock is held, so wait for the rendezvous without sleeping */
+	mdelay((IS_ENABLED(CONFIG_64BIT) ? 8 : 2) * MSEC_PER_SEC);
 
 	pdc_cpu_rendezvous_unlock();
 }


