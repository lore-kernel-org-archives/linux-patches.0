Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869054;
	b=EyRGJZq0LQ3PiP5qKKI5QlvW2g25qKissTuoAC7bo5aQNdQW5MHH2aR6AtURG2iMrUWX
	 DowVZHmMlRmitKm69xtl8KNISHnN6KI/5atfJmWFiiGUvpO6vtPIM60B9QI8uyUZeWXoV
	 BI92x5VIDlLBP3kyAj7KMCuPst9xHf8AM0R21eDr74AUCHPm1ByoblGqO7C01Y9t53QuC
	 jKxDxM+wHBF1yJWjMSS0ucylMz0XKU6QCptEyapPLJNrYOKUi1W80LTcDvaLfGr83762V
	 l9dH2fotmkO7Q9g86eg9/qmQ+d6If+Cpea3qBPqoxFAJMECE4biKQXrb29uS4hTj1mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869054;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TDAD5+IIZbucONypk4c1a3lFS0xppHWWH4Gg1RUVjIo=;
	b=cW6YP8E0Mi5pJIL+m0F1FbFXkLPhYV9U70FhM1w/bhEdkfMTERduFjamZazcLRB/vLqf
	 N14Xrhdczy7kSpwkRUdtkur1BfXvFbRPp6HFyaKKSi5d1C9a+HEPtc8fz6iB/EVfnnT1D
	 6fqUVpgRth+bcoSFbXqSl/q6jwd4b/ZgFVkW3j5wF/mCLi+PWxXMfZiQ9TsDMg2UXQzgY
	 874RlEUnlHmb2TXhTC+CFdQ+C+KKxnP0j6GPlAt2yOdsIMWIy/pzRtI4dkkxkg9GJmuaw
	 JGSAoSgeF+wf7TOg0f/l7hU+Sgj9fN5hYiP+HNuV5nVHnzQDz0pRvgqexKiZb7dObMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yzBn6iBh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AFD606A6A8;
	Mon, 21 Dec 2026 16:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yzBn6iBh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 721E31F000D9;
	Mon, 21 Dec 2026 16:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869053;
	bh=TDAD5+IIZbucONypk4c1a3lFS0xppHWWH4Gg1RUVjIo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yzBn6iBhHBcBD1FNP5a2CpXuTdHDtEPWyZElPyBFi5vqpbFJ11FIr71gNmgVtEDsP
	 Qxa2DLIuoUjqSrxc9hbVjoZeUIKMcbTIi2Al9ctT7R8pElPJYJr7+7PFIYtcA/Tbs6
	 85E5Ks7fwcILf6vXnpj3W6xTdzgrJyrBujej2WMM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: [PATCH 7.3 243/359] KVM: s390: Small miscellaneous CMMA fixes
Date: Mon, 21 Dec 2026 16:52:23 +0100
Message-ID: <20261221155111.706510041@linuxfoundation.org>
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

commit ec927b35e910403ca3239a1ce62918df38da0f18 upstream.

Set the CMMA flag also when the first ESSA instruction was performed in
migration mode.

Set the CMMA flag in kvm_s390_set_cmma_bits() before starting to set
the CMMA values, instead of afterwards.

Fix the stale comments in handle_essa().

Fence UCONTROL VMs from using the KVM_S390_SET_CMMA_BITS ioctl,
returning -EINVAL.

Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/kvm/s390/priv.c |   14 ++++++--------
 arch/s390/kvm/s390/s390.c |    8 ++++++--
 2 files changed, 12 insertions(+), 10 deletions(-)

--- a/arch/s390/kvm/s390/priv.c
+++ b/arch/s390/kvm/s390/priv.c
@@ -1240,19 +1240,15 @@ static int handle_essa(struct kvm_vcpu *
 	if (!READ_ONCE(vcpu->kvm->arch.migration_mode)) {
 		/*
 		 * CMMA is enabled in the KVM settings, but is disabled in
-		 * the SIE block and in the mm_context, and we are not doing
-		 * a migration. Enable CMMA in the mm_context.
-		 * Since we need to take a write lock to write to the context
-		 * to avoid races with storage keys handling, we check if the
-		 * value really needs to be written to; if the value is
-		 * already correct, we do nothing and avoid the lock.
+		 * the SIE block and in the gmap, and we are not doing a
+		 * migration. Enable CMMA in the gmap.
 		 */
 		set_bit(GMAP_FLAG_USES_CMM, &vcpu->arch.gmap->flags);
 		/*
 		 * If we are here, we are supposed to have CMMA enabled in
 		 * the SIE block. Enabling CMMA works on a per-CPU basis,
-		 * while the context use_cmma flag is per process.
-		 * It's possible that the context flag is enabled and the
+		 * while the GMAP_FLAG_USES_CMM flag is per gmap.
+		 * It's possible that the gmap flag is enabled and the
 		 * SIE flag is not, so we set the flag always; if it was
 		 * already set, nothing changes, otherwise we enable it
 		 * on this CPU too.
@@ -1261,6 +1257,8 @@ static int handle_essa(struct kvm_vcpu *
 		/* Retry the ESSA instruction */
 		kvm_s390_retry_instr(vcpu);
 	} else {
+		set_bit(GMAP_FLAG_USES_CMM, &vcpu->arch.gmap->flags);
+
 		scoped_guard(mutex, &vcpu->kvm->slots_arch_lock)
 			scoped_guard(read_lock, &vcpu->kvm->mmu_lock)
 				i = __do_essa(vcpu, orc);
--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -2349,6 +2349,8 @@ static int kvm_s390_set_cmma_bits(struct
 	if (r)
 		return -EFAULT;
 
+	set_bit(GMAP_FLAG_USES_CMM, &kvm->arch.gmap->flags);
+
 	do {
 		r = kvm_s390_mmu_cache_topup(mc);
 		if (r)
@@ -2359,8 +2361,6 @@ static int kvm_s390_set_cmma_bits(struct
 		}
 	} while (r == -ENOMEM);
 
-	set_bit(GMAP_FLAG_USES_CMM, &kvm->arch.gmap->flags);
-
 	return r <= 0 ? r : -EFAULT;
 }
 
@@ -2991,6 +2991,10 @@ int kvm_arch_vm_ioctl(struct file *filp,
 		r = -EFAULT;
 		if (copy_from_user(&args, argp, sizeof(args)))
 			break;
+		if (kvm_is_ucontrol(kvm)) {
+			r = -EINVAL;
+			break;
+		}
 		mutex_lock(&kvm->slots_arch_lock);
 		r = kvm_s390_set_cmma_bits(kvm, &args);
 		mutex_unlock(&kvm->slots_arch_lock);


