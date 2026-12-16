Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445588;
	b=Ot/Gl5O0ADVTFD5c8uBSdJT4OZogZStd+QOfXLaE11VarWDTb59iToKPVwFnOsVvXFaZ
	 fl0x6Nu3qUOmpcXRCg8yHXM6tUckS0RW9NzJPAQ+2gIa+yNFjc61rjFbN2ysLSFJnTdrL
	 wgQh3It38JJCaVGSSOnIwHfoArAhOugOo+Q5KirPtMbQn1Qii5UfW+KF2JImUJQNPBlYg
	 GtZYnjWV2GzWzSlTwvcF+n3RSagp2Qp4xrPa2b18H9ybfcMzLEVYAZTGFx9ZNYbKh0wEU
	 UeL57gNM8faoSZoHOBYCu5Rz6Nw1eBqUG4xuNFCz7neAu+jjU4ZuGFy/7yGWk7TmihA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445588;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/Gr+3WGcQ5SxCKKVXmKt78huiMgozrpxRsUgOeSXubE=;
	b=SHlK8ejASAP/LE6Qqh5ix0E7wh7UKoARAz6dUew6m3MYnwvZrNuRa7J+1UhcZodAOHb6
	 EsS+GnEZoG6LRykVzrPhn5hl0SaZ1cN68tOQ7cQhGZ3sIDcBZ67eGAJIzTH1VS5D4C7xG
	 Uv4bWrqspPm+v9ut9xTyp48N9G4FNvnJV+iO4Ohp0fsBBA8ko9HB/Rc/t646eHuw8r0gJ
	 pomc7+ne5tlgC+/TMNMJ0blHMUBDocabewwap66N83hZQWwcC6A4qtVGjTnMQ5lKkOl9y
	 VeuVYZ3LIBzvVjjFBEoWnywCXeGVqnly5Kz7MNkeLMFJqyICIBbi/28h5V769kQwGVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y5a0oogb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16379606A31D;
	Wed, 16 Dec 2026 18:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y5a0oogb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64AB21F00936;
	Wed, 16 Dec 2026 18:26:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445587;
	bh=/Gr+3WGcQ5SxCKKVXmKt78huiMgozrpxRsUgOeSXubE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y5a0oogb6YOVil1+Qz0JaRt3vv9i896wiA/4+sk5hkr2uYVSrpmQvk/rQVzOO65q9
	 flM7+3ZFcDICuO5sDAUJnyQoTKJqSwFrFrn28cjqlaf4k7Rj/GKrgKH1qTxkFq0sUb
	 KlrjLIKU9YCnu0jFrIJUPV3fGEmA0CxI15bRvSU0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.1 514/540] parisc: Dont sleep with pdc_lock held when taking down a CPU
Date: Wed, 16 Dec 2026 15:52:51 +0100
Message-ID: <20261216145300.403989467@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
@@ -503,9 +503,8 @@ void __cpu_die(unsigned int cpu)
 	}
 	pr_info("CPU%u: is shutting down\n", cpu);
 
-	/* set task's state to interruptible sleep */
-	set_current_state(TASK_INTERRUPTIBLE);
-	schedule_timeout((IS_ENABLED(CONFIG_64BIT) ? 8:2) * HZ);
+	/* pdc_lock is held, so wait for the rendezvous without sleeping */
+	mdelay((IS_ENABLED(CONFIG_64BIT) ? 8 : 2) * MSEC_PER_SEC);
 
 	pdc_cpu_rendezvous_unlock();
 }


