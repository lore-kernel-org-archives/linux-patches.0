Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436243;
	b=bR93k+P1SCEsZLz8KRi9eNCnqdFo0Be6H+1fxZ0GjKIsBHj3jmDm0rxQU0sQ1QuoyItn
	 qCQRxUeZiN9sJAGd8W0dJr6VESifGUh++fBwJECFY8CyOgr/FqThEJhVkHjbvv4x7oY8K
	 eyKlmugyIcVCCsWmSj9sysI4nGRKWExg6y2/iHiMXzfTA9pduAmjLNv8nrAvuZoc4u0hB
	 VbgaSlT5E5pm0F9A1Z1kqie5DI8r2lkEGpVPYzT9miUw1AhYs2e6ei6AiBNV2IH6+N8Td
	 0o3F30qehGbVNni3BSAvcyJ0gHoYAXcmbQZfJ7Jn7BQ45pEQwqre3wL3KN2K57z8m6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436243;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E4fPwwo91nhfhwKA5gsSdYNhfZ/HelBYCKnvi5GE6ao=;
	b=yViFcN5EydS9vQ2msWjsp1+hLYPF78yNpxE/Yn/TxdmGPzUunBvXjdPoNzSSPOZXBj+N
	 aCaaD1lEMUzO6wmVdiAQJaqVuC8Le4GRMACK1UyFDsD9Y8xr+nktKXyYSg8WTTtYvUiu9
	 Nr3TMLpe/EUkl2NDV14UqoyanYnKIHqrOrcabxnpwjmcOuIZg4RZ6a9UsB5YjhZ8L3CH8
	 zhPZYgqc59f5BJzAmtPVhdPB8AiQhJxOn55lDo9aiE56EUcaGgsldk9POk9UUpylWYTrw
	 Qleia7cdAY7mJmVEht+P2rIJoJDFI6fehbCU3RX9nQjkhb0u7cEB2bn0PK5dRNMPZeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=evILUoOj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A57B60A2639;
	Wed, 16 Dec 2026 15:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=evILUoOj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6D0A1F01579;
	Wed, 16 Dec 2026 15:50:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436243;
	bh=E4fPwwo91nhfhwKA5gsSdYNhfZ/HelBYCKnvi5GE6ao=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=evILUoOjMMsecNfV+Rnn5G1caaBRXvGzA7XIJSLSJEvQy57qbcpryHejfgqC3rSZr
	 m0LkOSaVtmxVXLDK4ByBNcVyqqlp9qQWJu/7ehwBoW55nAZBgUZsS7hBcNtO/LKIN+
	 PCd0zSqYv6Go6OitCsJVNvhekXpn8wPPOhlX6jKc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 7.3 0948/1124] parisc: Dont sleep with pdc_lock held when taking down a CPU
Date: Wed, 16 Dec 2026 15:51:29 +0100
Message-ID: <20261216145406.552971257@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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


