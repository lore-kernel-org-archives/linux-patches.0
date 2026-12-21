Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869014;
	b=4YDnp41Vqxj187lj7/vLrLSZ1v4uMUjcNOa5ZfhXHhgAEbTp/vJR6ySQGzaaLmEFHWYF
	 Ohn1Q4FJOIbVZ5oGpH1LJzqts/VbDKLQRglP1QKXMa238LSwyPJ6N+piae/Q0/VKQYGr1
	 9DYypseZZHOB7H88RirIiHkmGMMELZeRPDH+TTg/VhERfdeUPdx6pBT4vkPdn1laHhiTC
	 RYlBwyzaHdYlfNMiOAvGInOC9s1h+7BZxWeaaeQO8bjaGVi1rqwZxnyQxUy2kUifYVoKI
	 QlZZ+FU6Dy0w698nX5ucfyb5IszDdXgNQpSb2xDmBS5OHHPv5AiHh+siUInPefVBjcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869014;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BqwFFAM4+uzsEToioFmWYIXIScf6fhDaI/2gMhQmxUs=;
	b=qUoVvLs33wRsBjVDsJqatpEOFyF6msv7Jwev9tP7cIfxdybzTqFyWlnT1jA5oONBh3IX
	 ff4YWQ9HMNtPnKK6wdEfDp0cDXURbU6vxc6qmO50U4bwTH4vT/RaoxRWW8cy1naAd74cl
	 xRcfuUTwiN5qrKUrtQX3rF0619oYlUZPxeU19A6B8oth+N4MFlP2Huqi/frX80RhX6dVT
	 z513xAnxSuxeJ3uVfqQOPjA66WTzBYdaLueBekzGi89qCxZFebFZkwqbgmp1WxmKgyDSY
	 MV1twg5rsBLplomzOU07ADYiHtrxcrOhdFLbYvCmCMW3lQi0S385rYxSqfXCACNExyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bc6VGqv8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81E4606A31A;
	Mon, 21 Dec 2026 16:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bc6VGqv8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5629F1F000D9;
	Mon, 21 Dec 2026 16:03:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869013;
	bh=BqwFFAM4+uzsEToioFmWYIXIScf6fhDaI/2gMhQmxUs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bc6VGqv8S7BS9wcElZ/m8shhCzdrhFMj1/U54Fl+KfF+NPLAGw8rQLSNtv+wLXSPQ
	 D2fprv4uOp8B7hqymOAFjhAsGQm3HC8L+cQ2CCZKVuM8IzYzDr0JtxkSRvZvZXtzVL
	 shvgCUJ2O5z5nPDcSLSI+hjWfl6azIJk9LdkFBNs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dan Carpenter <dan@pereq.eu>,
	Marc Zyngier <maz@kernel.org>
Subject: [PATCH 7.3 228/359] KVM: arm64: nv: Update the shadow MMUs VMID for AT emulation
Date: Mon, 21 Dec 2026 16:52:08 +0100
Message-ID: <20261221155111.355363500@linuxfoundation.org>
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

From: Dan Carpenter <dan@pereq.eu>

commit 838cc55b3c647bec9f604ab72e770d44db26bf18 upstream.

There is a missing kvm_arm_vmid_update() before the __load_stage2()
in __kvm_at_s1e01_fast().  The bug affects nested virtualization on
arm64.

In KVM a "stage 2" refers to the VM's page table mappings. The
__kvm_at_s1e01_fast() function emulates the AT instruction, which
translates a virtual address the way the MMU would and returns the
result.

Each stage 2 has a VMID, which the hardware uses to tag TLB and
walk-cache entries, so that one VM never uses another's entries.  There
are only 2^8 or 2^16 VMIDs, which is quite limited, so vmid.c hands
them out by generation.  When they run out, a rollover starts a new
generation and flushes the TLBs: the VMIDs active on a CPU at that
moment are kept, and every other VMID can be given to another VM.

The kvm_arm_vmid_update() function checks the VMID's generation, takes
a new VMID if it is from an old generation, and marks it as active on
this CPU.  Without this, the shadow MMU's VMID could be an old one that
now belongs to another VM, or a rollover on another CPU could hand it
to another VM while we are using it.  Either way the AT fills TLB entries
tagged with another VM's VMID.

To fix this, call kvm_arm_vmid_update() to update the VMID before loading
the shadow stage 2.  That marks it as active on the CPU.  Then at the end
of the function, undo that.  Restore the original VMID as active while
checking for and handling rollover.

Fixes: 477e89cabb14 ("KVM: arm64: nv: Add basic emulation of AT S1E{0,1}{R,W}")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
Link: https://patch.msgid.link/20261202-nv-tcr2-v4_send-v4-3-6baf9cfdae8e@pereq.eu
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm64/kvm/at.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/arch/arm64/kvm/at.c
+++ b/arch/arm64/kvm/at.c
@@ -1484,6 +1484,7 @@ static u64 __kvm_at_s1e01_fast(struct kv
 		}
 	}
 	write_sysreg_el1(vcpu_read_sys_reg(vcpu, SCTLR_EL1),	SYS_SCTLR);
+	kvm_arm_vmid_update(&mmu->vmid);
 	__load_stage2(mmu);
 
 skip_mmu_switch:
@@ -1523,6 +1524,8 @@ skip_mmu_switch:
 	write_sysreg_hcr(HCR_HOST_VHE_FLAGS);
 
 	if (mmu_cs) {
+		kvm_arm_vmid_update(&vcpu->arch.hw_mmu->vmid);
+		config.vttbr = kvm_get_vttbr(vcpu->arch.hw_mmu);
 		__mmu_config_restore(&config);
 	} else {
 		if (tcr2_cs)


