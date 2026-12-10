Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912605;
	b=TLf0RRbtsaH+ctDElbENJsxCD3D1NccF7hCot/UgmiHqzTEkTtzBat6x7egndGpJJM+I
	 pHsA7HCN9aIIZ5hpHs/ONib6eYv06uUhoGqLd4NH1bzE0fh8zPM1z1iky4k+Z95zipeIu
	 ojvfAvIHYLFOtN4PciNktKapnVhM4pMtAoapnDuhpCnsdEw57NKWcLPVezCkxOSJVnPrU
	 msT0NkCPQFarCd5sqnUfVcivSOpWiVAQRmKEH/mbfxflaQ61HzIHvBZA3XG9C8r7hKqXl
	 nAQlP4XVTq31g8FW6g0UlEuFv2DEz4uD0DwC2ZlV+w6Zx1mf3wlsPZvmNzDC2p8ngTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912605;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a8IqcD1dcmxJARjThgKD41TWZpbi+zUSA+ipgv/cH6k=;
	b=f5BHQbDhhpAyDbPky8aD5d1OhJ2J0rKdsJh/zzYegb8TyxtRpEy4cor4i2TWiJNEGvDo
	 JqiMHkklhTLh14WwS3xrD0apMTQJEtHsrCn3M9+fS8PFnhk67Y89MajfitzzH/MOofcJA
	 2xaPsmzfufupWSfFcJAyB4sYdFZMNFI0jKSvooKyPTfj15Z6kxAoNdKgTHW83OxZtDQEa
	 416XvfXLdy682n3XyAFaMrTs0jZXdpwFVWMjBfQFj2u6WCWznr2fs8bv4Kqp0/G/Z3mnK
	 VjTp4cJJlzUqtawKM7M0PsKO3cpBEcmc0ZLx6DsT3JRjP9HJxVVZk5QqfvSggo9X/Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GZQWhW1G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C478D606A31A;
	Thu, 10 Dec 2026 14:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GZQWhW1G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2536A1F0092B;
	Thu, 10 Dec 2026 14:23:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912605;
	bh=a8IqcD1dcmxJARjThgKD41TWZpbi+zUSA+ipgv/cH6k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GZQWhW1GkP8LXS1xYJ/CJxYcscvbUc137Sl9YAZ6XZybMiWkX6G3EWdw6xgY4UaQN
	 OeCavq+1PrxcvKPHX/ENzEUDnoMypYRnrfpkzZZenG0Gfvv3lvQv+dJRJCSjoXKzyU
	 zYAHMuycZpM2eXUiao6hzjKPmXnb4sk6/ZIJqaF0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bibo Mao <maobibo@loongson.cn>,
	Tao Cui <cuitao@kylinos.cn>,
	Huacai Chen <chenhuacai@loongson.cn>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 374/588] LoongArch: KVM: Clear device pointer in irqchip destroy callbacks
Date: Thu, 10 Dec 2026 14:37:26 +0100
Message-ID: <20261210134041.540195461@linuxfoundation.org>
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

From: Tao Cui <cuitao@kylinos.cn>

[ Upstream commit a9ce1a00afb0402668877d37c04ffd0e53d48832 ]

The destroy callbacks of the four irqchip devices free the device
structure without clearing kvm->arch.{ipi,eiointc,pch_pic,dmsintc},
leaving a dangling pointer. ops->destroy() is not only called at VM
teardown but also when KVM_CREATE_DEVICE succeeds and the following
anon_inode_getfd() fails (e.g. under RLIMIT_NOFILE); the VM stays
alive, kvm_arch_irqchip_in_kernel() still reports true, and interrupt
injection dereferences the freed device.

Clear the pointer when destroying.

Cc: stable@vger.kernel.org
Fixes: c532de5a67a7 ("LoongArch: KVM: Add IPI device support")
Fixes: 2e8b9df82631 ("LoongArch: KVM: Add EIOINTC device support")
Fixes: e785dfacf7e7 ("LoongArch: KVM: Add PCHPIC device support")
Fixes: 229132c309d6 ("LoongArch: KVM: Add DMSINTC device support")
Reviewed-by: Bibo Mao <maobibo@loongson.cn>
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>
[ sashal: dropped the dmsintc hunk because that device does not exist in this tree; the eiointc, ipi and pch_pic hunks match upstream apart from context offsets. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/loongarch/kvm/intc/eiointc.c | 1 +
 arch/loongarch/kvm/intc/ipi.c     | 1 +
 arch/loongarch/kvm/intc/pch_pic.c | 1 +
 3 files changed, 3 insertions(+)

diff --git a/arch/loongarch/kvm/intc/eiointc.c b/arch/loongarch/kvm/intc/eiointc.c
index 771d63f8cfa42..f6c69c7ee4009 100644
--- a/arch/loongarch/kvm/intc/eiointc.c
+++ b/arch/loongarch/kvm/intc/eiointc.c
@@ -680,6 +680,7 @@ static void kvm_eiointc_destroy(struct kvm_device *dev)
 
 	kvm = dev->kvm;
 	eiointc = kvm->arch.eiointc;
+	kvm->arch.eiointc = NULL;
 	mutex_lock(&kvm->slots_lock);
 	kvm_io_bus_unregister_dev(kvm, KVM_IOCSR_BUS, &eiointc->device);
 	kvm_io_bus_unregister_dev(kvm, KVM_IOCSR_BUS, &eiointc->device_vext);
diff --git a/arch/loongarch/kvm/intc/ipi.c b/arch/loongarch/kvm/intc/ipi.c
index 0dd1e2c857a33..a9d146d420e03 100644
--- a/arch/loongarch/kvm/intc/ipi.c
+++ b/arch/loongarch/kvm/intc/ipi.c
@@ -457,6 +457,7 @@ static void kvm_ipi_destroy(struct kvm_device *dev)
 
 	kvm = dev->kvm;
 	ipi = kvm->arch.ipi;
+	kvm->arch.ipi = NULL;
 	mutex_lock(&kvm->slots_lock);
 	kvm_io_bus_unregister_dev(kvm, KVM_IOCSR_BUS, &ipi->device);
 	mutex_unlock(&kvm->slots_lock);
diff --git a/arch/loongarch/kvm/intc/pch_pic.c b/arch/loongarch/kvm/intc/pch_pic.c
index f61f79e85383f..36a0bcaa81b8e 100644
--- a/arch/loongarch/kvm/intc/pch_pic.c
+++ b/arch/loongarch/kvm/intc/pch_pic.c
@@ -484,6 +484,7 @@ static void kvm_pch_pic_destroy(struct kvm_device *dev)
 
 	kvm = dev->kvm;
 	s = kvm->arch.pch_pic;
+	kvm->arch.pch_pic = NULL;
 	/* unregister pch pic device and free it's memory */
 	mutex_lock(&kvm->slots_lock);
 	kvm_io_bus_unregister_dev(kvm, KVM_MMIO_BUS, &s->device);
-- 
2.53.0



