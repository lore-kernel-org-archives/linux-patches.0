Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444006;
	b=1/y1XwvzmyF6lDdxNrc7ITDACSaSm8e6Xqx0xlpHb7Wd/nQDdMeaxiNOGXqwJP0mTHkZ
	 +0jxtw/8rUleWlmZZoOemFOVn/xTQwObjKvFUAkjAqCW3T1yUInDi7cR/Pn2OngTMsld0
	 j7h6BolHh1xmdldxTNFNqbUFxNVXuaZQfa27z+x0UhRUx5rRQC+Shp8aM7Vxnbud9DUA0
	 KxoM8gWf5Qrhlcqipi8CZ4OAmepYuOSVknRXBKAZpRZjQ/zMQl2vC3RCoptW58W3e9+25
	 KQOlmofUgE1i+tV0ESm9n/CN/vDw3EYG2jYXT3qF+V1RgLP6vre0jj1/Oz0b5NHq5Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444006;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vJcGhEBF29hrWDbGAIcq5kDFwwewmuFL5p8gflHGJGI=;
	b=rlYz5eo7OEy7k7gf8r/wYdHWhKuYMOKZAgSw1RaRjl+P6QA6mo03TgAmf+wsY4i2ePrb
	 Eg9LN/QmzN72ECf8E6sR974PiSp9624dbvlzQEduqfw8VuNXe1/a8maN4h1aQuKpSQ9wF
	 rqzKQn2UFNaDaxD1V6pOWIW+8wWUQ4k0AlF0zQRVzNLK/ziTzYlBE6SwclwEGQGtXGobZ
	 ceVl4B5NIE0p18wf9uJo1rhYsTDqZ+tzBCBMHUyl6GzjtD+fuALJsIJi/iU0SuaqlKI8R
	 v/KbKy/Rj0Z5adQy3UAYg9xuH6hYpbaIG//YDiZzdcFRakke/56v76uIKYe/VU9/nLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dqoEyPJc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBC2606A32C;
	Wed, 16 Dec 2026 18:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dqoEyPJc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0328D1F01562;
	Wed, 16 Dec 2026 18:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444006;
	bh=vJcGhEBF29hrWDbGAIcq5kDFwwewmuFL5p8gflHGJGI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dqoEyPJcx4Z9ns/OHY0f6T5YLjNgiJp61QIdZyelOSszUoP/jyhUd+Pavc1V6NmmB
	 F66oc+e3ou7DsFQIag0IVL9ogA50kNdRqIoCFEDlxygD5Te+/5vtBlnugpN0rxOzPx
	 l2+BOGkpfS72t9DfwLCbSLZ1K/cgNwR63SpN+dTQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.6 588/631] parisc: Dont sleep with pdc_lock held when taking down a CPU
Date: Wed, 16 Dec 2026 15:52:44 +0100
Message-ID: <20261216145309.862243637@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
@@ -499,9 +499,8 @@ void arch_cpuhp_cleanup_dead_cpu(unsigne
 {
 	pr_info("CPU%u: is shutting down\n", cpu);
 
-	/* set task's state to interruptible sleep */
-	set_current_state(TASK_INTERRUPTIBLE);
-	schedule_timeout((IS_ENABLED(CONFIG_64BIT) ? 8:2) * HZ);
+	/* pdc_lock is held, so wait for the rendezvous without sleeping */
+	mdelay((IS_ENABLED(CONFIG_64BIT) ? 8 : 2) * MSEC_PER_SEC);
 
 	pdc_cpu_rendezvous_unlock();
 }


