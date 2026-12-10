Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911680;
	b=v5MTaT8KBRlPxrxwwZhQDUQJVlE0mzNi+pr8yvUcIRkE4A/HCJzbaa3IEP8OOv2uHAgw
	 9J0h9sKd0rh7htv6MbabfjD5XOewr/uBj33tk/Vz3MrO+74E8gEdvk8HhKr/aNIuUGLKa
	 B/C12rSyHLBVW7m/oy9HqS5LpUNXa+3CRshcy45cZ8OM4fnmOXttM9VVrz6iCvImQPBr0
	 +WoIqRJmGVeFhYUCAVxpdnJX2TKnk3nsDFTC1EU7iMlGb6Pr1+Cqb4IsyaRJVBrX7blFP
	 MDIEwJykVxKAjd+uAk0IRYFLaXBzGS//EaVsitTFjCCfJJmUIDokxq/hozkKmr7NP0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911680;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y0DuPI+3o/moI9/1BDwuiaB07xG75G/ItbQ/D7xPA0g=;
	b=E7QrQxRa1al3RlfmaiDg+q6N8P6buu09L90mpf8OGILV+zpI4cioevUlzLgjN9RsUZCp
	 puSJQ0bq/Rmo3b0EK7NKycGg3PTavC3NMUiGdNZJz7gBS2hwTkaM6G+vrIeSZoBLT241o
	 sPyIqFREvHua2k4HG0hR8Yufp9RdLXPyDXyXaLwu6x4JBOg4gCVulfU+ZLzE56iDyGGdH
	 c/sEIi3MAOid27C+uECjy7k3kf/e/JxJm1uvkcrTRD+ShAl3K4M0azHU8IoOmfuwNg0cx
	 zDqF+wEne3MN4DivcXTHCZ+mL9VADi7CmjRfnlYh4dNQ+GjPZ3AheZIaW3Bu+aiOIDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PWTPdPPY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 970F7606A32D;
	Thu, 10 Dec 2026 14:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PWTPdPPY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E49021F0092B;
	Thu, 10 Dec 2026 14:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911680;
	bh=Y0DuPI+3o/moI9/1BDwuiaB07xG75G/ItbQ/D7xPA0g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PWTPdPPYDP4TwqtEvC2fl382x3e3w2quqWyUNxS7o/kP7NRcGJ9x63jE0zj3lH3VV
	 2Dfky+DhpVin/L6Rm2GZN0M7a10usS76q3350y3Cc2xL6j89+D6Ilvn4kGtuouhYcd
	 pcqK2uzEYV0GV3dJAGDqaQAJHV666Z9aNyIZ6RsM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>,
	Chris Mason <mason@kernel.org>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 018/588] KVM: Invalidate all GFN=>PFN caches when VM and/or its process is dying
Date: Thu, 10 Dec 2026 14:31:30 +0100
Message-ID: <20261210134032.471012414@linuxfoundation.org>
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

From: Sean Christopherson <seanjc@google.com>

[ Upstream commit c4424cbaaf04f3d3113d838ef836529a533b390a ]

Invalidate all GPCs in kvm_flush_shadow_all(), i.e. when a VM or its owning
process is dying, to ensure a GPC can't be used after the associated mm has
exited, e.g. via a timer callback.  Take care to invalidate the caches
before notifying arch code that memory has been reclaimed, as all in-flight
accesses must complete before KVM SEV performs cache maintenance on the
affected memory.

  BUG: KASAN: use-after-free in kvm_xen_set_evtchn_fast+0x3fe/0xfd0 [kvm]
  Write of size 8 at addr ffff88852702c800 by task swapper/4/0
  CPU: 4 UID: 0 PID: 0 Comm: swapper/4 Not tainted 7.3.0-rc3-master-g587858367581-dirty-kasan #1 PREEMPT(lazy)
  Hardware name: LENOVO 21HMCTO1WW/21HMCTO1WW, BIOS N3XET48W (1.23 ) 11/01/2023
  Call Trace:
   <IRQ>
   dump_stack_lvl+0x91/0xf0
   print_report+0xd1/0x630
   kasan_report+0xf3/0x130
   kasan_check_range+0x11c/0x200
   __kasan_check_write+0x14/0x30
   kvm_xen_set_evtchn_fast+0x3fe/0xfd0 [kvm]
   xen_timer_callback+0x1eb/0x2b0 [kvm]
   __hrtimer_run_queues+0x43e/0x8b0
   hrtimer_interrupt+0x3aa/0xa00
   __sysvec_apic_timer_interrupt+0xc1/0x3a0
   sysvec_apic_timer_interrupt+0x8d/0xd0
   </IRQ>
   <TASK>
   asm_sysvec_apic_timer_interrupt+0x1b/0x20
  The buggy address belongs to the physical page:
  page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x7965608db pfn:0x52702c
  flags: 0x17ffffc0000000(node=0|zone=2|lastcpupid=0x1fffff)
  raw: 0017ffffc0000000 ffffea0014864108 ffffea001c118e48 0000000000000000
  raw: 00000007965608db 0000000000000000 00000000ffffffff 0000000000000000
  page dumped because: kasan: bad access detected

Alternatively, invalidate_all() could reuse invalidate_start(), but that'd
require tweaking invalidate_start() to special case "all", as simply
in 0=>ULONG_MAX is subtly misleading/wrong.  Because invalidate_start()
takes an exclusive @end, using ULONG_MAX wouldn't strictly guarantee that
all GPCs are invalidated.  That's somewhat of a moot point since GPCs only
ever deal with user addresses and CONFIG_HAVE_KVM_PFNCACHE is only selected
by x86, which guarantees ULONG_MAX is a kernel address.  But getting the
logic "right" the first time is easy enough.

Reusing invalidate_start() would also be suboptimal, as it requires taking
the per-GPC lock twice.  That's extremely unlikely to matter in practice,
but again, open coding invalidate_all() isn't complex, and avoids making
invalidate_start() itself (slightly) more complex.

Fixes: 982ed0de4753 ("KVM: Reinstate gfn_to_pfn_cache with invalidation support")
Cc: stable@vger.kernel.org
Reported-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
Closes: https://lore.kernel.org/all/20261017193911.40182-1-amirmohammad.eftekhar@cispa.de
Suggested-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
Reported-by: Chris Mason <mason@kernel.org>
Suggested-by: Chris Mason <mason@kernel.org>
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261120195742.55768-6-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 virt/kvm/kvm_main.c |  1 +
 virt/kvm/kvm_mm.h   |  2 ++
 virt/kvm/pfncache.c | 12 ++++++++++++
 3 files changed, 15 insertions(+)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 99020bf848959..15f03a5d5e6f3 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -902,6 +902,7 @@ static void kvm_mmu_notifier_release(struct mmu_notifier *mn,
 
 	idx = srcu_read_lock(&kvm->srcu);
 	kvm_arch_flush_shadow_all(kvm);
+	gfn_to_pfn_cache_invalidate_all(kvm);
 	kvm_arch_guest_memory_reclaimed(kvm);
 	srcu_read_unlock(&kvm->srcu, idx);
 }
diff --git a/virt/kvm/kvm_mm.h b/virt/kvm/kvm_mm.h
index 9db0a64d9d541..23bbf785afd7a 100644
--- a/virt/kvm/kvm_mm.h
+++ b/virt/kvm/kvm_mm.h
@@ -62,12 +62,14 @@ kvm_pfn_t hva_to_pfn(struct kvm_follow_pfn *kfp);
 void gfn_to_pfn_cache_invalidate_start(struct kvm *kvm,
 				       unsigned long start,
 				       unsigned long end);
+void gfn_to_pfn_cache_invalidate_all(struct kvm *kvm);
 #else
 static inline void gfn_to_pfn_cache_invalidate_start(struct kvm *kvm,
 						     unsigned long start,
 						     unsigned long end)
 {
 }
+static inline void gfn_to_pfn_cache_invalidate_all(struct kvm *kvm) { }
 #endif /* HAVE_KVM_PFNCACHE */
 
 #ifdef CONFIG_KVM_GUEST_MEMFD
diff --git a/virt/kvm/pfncache.c b/virt/kvm/pfncache.c
index 728d2c1b488a8..57f53fe6f5839 100644
--- a/virt/kvm/pfncache.c
+++ b/virt/kvm/pfncache.c
@@ -19,6 +19,18 @@
 
 #include "kvm_mm.h"
 
+void gfn_to_pfn_cache_invalidate_all(struct kvm *kvm)
+{
+	struct gfn_to_pfn_cache *gpc;
+
+	guard(spinlock)(&kvm->gpc_lock);
+
+	list_for_each_entry(gpc, &kvm->gpc_list, list) {
+		guard(write_lock_irq)(&gpc->lock);
+		gpc->valid = false;
+	}
+}
+
 /*
  * MMU notifier 'invalidate_range_start' hook.
  */
-- 
2.53.0



