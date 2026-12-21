Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869031;
	b=RDsAv4kZg/CL5ktswnSEYmU3G5eonjY7b8O8vU7jQctwcLnjPN6eo8XKNV5WpJXhIZeK
	 sKr5CkMY8Ol1HXBmLHJpMOjgYcsDmFjuiBDn69vqcLnFSzxOxYWy60XCoFcvmzBAvXWW+
	 yCXHqwOwBVQD1wFAi8iRksk97Wq2uEMbxlqIDb6vCTgaU7BVSV1a12ZZMr31yHumptOiJ
	 7m1P5vKz74kIrvb7H1uHnJOaHdZKjBHim/ZNA7rSlGeAY1eRzKrQnrrkuoPsFyuwA1wM6
	 iDMsenigxYJ6LAWnolWnPehQgixW0Bb0Fh3xAUw6MKC1lBgtdInLDX8AZX48aKzOFfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869031;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ORR4IZemYl9tLTW90qflWlLHhcA2l0OZq6dysZTcic0=;
	b=Ym1lbUMaTBI1Yrxo3sWNUoPpx8dBsaNLGnRE8JIHemfZsT/9y5TcUSkFWE2pNbLuoY40
	 m6SVUWsZBeujlTvqOx565e3SXt/zZEZKQB1v9FPZmG0C4FDtN/hDH5V4h1SYLAawA8QZv
	 B19zvPZHp9JFpcucK05bNrK0aQEMSLPWySgqzotI8oTAH9zsbJnuOR4tTXo7EX/0h5957
	 bqWR3ZSMOghBQ15tNrq/M9m7nspd0bOnP1T675wUBr2SjS8gtsghUdbcRaW8Iwu4sKFAO
	 kGJumG1iyaMoxwI+FsnFYANi8WgQSTFqRI5b5Ac7CaULT0tbKH9wXlwId7q2N7V7o+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FrrjAawR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A5B606A31A;
	Mon, 21 Dec 2026 16:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FrrjAawR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C82BB1F000D9;
	Mon, 21 Dec 2026 16:03:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869031;
	bh=ORR4IZemYl9tLTW90qflWlLHhcA2l0OZq6dysZTcic0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FrrjAawRDSakABoYXKSReSGynFwtDhEnocJxVPdHZXPeMXCCP/3ieVUp4k2nsbuRH
	 V6FvAU8C3K0MiB+RMqtwAeVHyPEHjbbXv5fo6rLjvaNm5NNuuc9qy8DMR/OQQeJM4q
	 8nU+eGkN2AstqyLj0zX7J6V6rOIA6sjH5aeKA/A0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>
Subject: [PATCH 7.3 235/359] KVM: s390: Fix noinstr for sie64a()
Date: Mon, 21 Dec 2026 16:52:15 +0100
Message-ID: <20261221155111.517774995@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Claudio Imbrenda <imbrenda@linux.ibm.com>

commit 98fdfb5130f70a143a59f6f9c674e8901062c746 upstream.

The sie64a() wrapper for __sie64a() converts the virtual address of the
state description to a physical address using virt_to_phys(), and is
called by kvm_s390_enter_exit_sie(), which is marked noinstr.

But virt_to_phys() is not inline, is not marked noinstr, and calls
common code that is not marked noinstr.

Fix by passing the physical address to kvm_s390_enter_exit_sie() as
parameter, so it can be evaluated with instrumentation.

The wrapper is now useless and can be removed, since __sie64a() is now
called directly.

Fixes: 57d88f02eb44 ("KVM: s390: Rework guest entry logic")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Janosch Frank <frankja@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/include/asm/kvm_host_s390.h |    7 +------
 arch/s390/kvm/s390/s390.c             |    7 ++++---
 arch/s390/kvm/s390/vsie.c             |    3 ++-
 3 files changed, 7 insertions(+), 10 deletions(-)

--- a/arch/s390/include/asm/kvm_host_s390.h
+++ b/arch/s390/include/asm/kvm_host_s390.h
@@ -689,17 +689,12 @@ void kvm_arch_crypto_set_masks(struct kv
 int __sie64a(phys_addr_t sie_block_phys, struct kvm_s390_sie_block *sie_block, u64 *rsa,
 	     unsigned long gasce);
 
-static inline int sie64a(struct kvm_s390_sie_block *sie_block, u64 *rsa, unsigned long gasce)
-{
-	return __sie64a(virt_to_phys(sie_block), sie_block, rsa, gasce);
-}
-
 extern char sie_exit;
 
 bool kvm_s390_pv_is_protected(struct kvm *kvm);
 bool kvm_s390_pv_cpu_is_protected(struct kvm_vcpu *vcpu);
 
-extern int kvm_s390_enter_exit_sie(struct kvm_s390_sie_block *scb,
+extern int kvm_s390_enter_exit_sie(phys_addr_t sie_block_phys, struct kvm_s390_sie_block *scb,
 				   u64 *gprs, unsigned long gasce);
 
 extern int kvm_s390_gisc_register(struct kvm *kvm, u32 gisc);
--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -4742,7 +4742,7 @@ static int vcpu_post_run(struct kvm_vcpu
 	return vcpu_post_run_handle_fault(vcpu);
 }
 
-int noinstr kvm_s390_enter_exit_sie(struct kvm_s390_sie_block *scb,
+int noinstr kvm_s390_enter_exit_sie(phys_addr_t sie_block_phys, struct kvm_s390_sie_block *scb,
 				    u64 *gprs, unsigned long gasce)
 {
 	int ret;
@@ -4754,7 +4754,7 @@ int noinstr kvm_s390_enter_exit_sie(stru
 	 * tracing that entry to the guest will enable host IRQs, and exit from
 	 * the guest will disable host IRQs.
 	 */
-	ret = sie64a(scb, gprs, gasce);
+	ret = __sie64a(sie_block_phys, scb, gprs, gasce);
 
 	guest_state_exit_irqoff();
 
@@ -4804,7 +4804,8 @@ xfer_to_guest_mode_check:
 		guest_timing_enter_irqoff();
 		__disable_cpu_timer_accounting(vcpu);
 
-		sie_return = kvm_s390_enter_exit_sie(vcpu->arch.sie_block,
+		sie_return = kvm_s390_enter_exit_sie(virt_to_phys(vcpu->arch.sie_block),
+						     vcpu->arch.sie_block,
 						     vcpu->run->s.regs.gprs,
 						     vcpu->arch.gmap->asce.val);
 
--- a/arch/s390/kvm/s390/vsie.c
+++ b/arch/s390/kvm/s390/vsie.c
@@ -1246,7 +1246,8 @@ xfer_to_guest_mode_check:
 			goto xfer_to_guest_mode_check;
 		}
 		guest_timing_enter_irqoff();
-		sie_return = kvm_s390_enter_exit_sie(scb_s, vcpu->run->s.regs.gprs, sg->asce.val);
+		sie_return = kvm_s390_enter_exit_sie(virt_to_phys(scb_s), scb_s,
+						     vcpu->run->s.regs.gprs, sg->asce.val);
 		guest_timing_exit_irqoff();
 		local_irq_enable();
 	}


