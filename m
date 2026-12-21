Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869069;
	b=jOFKXJIhJjWfuv37hXvV22cXnsC2m/01mB/XQaN36fgHjdLRexWiVRRedQOmx0P63TgL
	 djCBOQyB5lyiLg3vo3SPZpWUdwoilkXwIMVhAoR8dl3dT+zd7bjIuo7WQugJEBXaNs/rX
	 VCxS4IPHJuAS8pZOh9JZC1fH8qoaHepLx//sB2ILWrMkoLxFBjJr/RwJQ3xnjD+YnXZsd
	 8C9Ilum0/lf/Ac2DN0d+BRu6DkmYV/HNwNdhphC0GFntb/vLzXOwtcwDxmLUqBzlnZN/Q
	 nvaPjDpyEuGHMYZ/cOPiuQum4V4UWEdVprkpleyhCRU3p7mNtByNJo0wPIdlszdTldA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869069;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zhb1OUdhApYk4/booWQTXlFs/w255U6Eb7xir2rxN4o=;
	b=tAKOdyP19jyAZjcYlM7eKB58fqV7h6wPvQVcPKizkuZWlx2S0FRu8b58/lZYE1hfpUP5
	 r4VO9/MXgoUObZtH1yaR5HdtSQlvO9KPazvy5sP7SZSIak5DVK8nUS/cyR0LppnKGhjno
	 5vlD/bX8smW6vB42Sc/P9ZmBqldf9QmOShX2wgusJLcqdyX7/zGWIjdPoOggvr8QVF5Ax
	 D65LfB8V6jgeLY28EMztTbgz2CnJtr62so4Ir4Th8lbFUHsJggQb8pnZS0LSlxG7yiXER
	 7Y7SOJRIDV7/Cw9j8xtroCxsvbEE38dknaWe7GH/5y+n2ZuBaandY55AtIHcBHm+w+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WZowMGY6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301D0606A31A;
	Mon, 21 Dec 2026 16:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WZowMGY6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79A7F1F000DA;
	Mon, 21 Dec 2026 16:04:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869069;
	bh=zhb1OUdhApYk4/booWQTXlFs/w255U6Eb7xir2rxN4o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WZowMGY6mt/FjSfw1Bqqo95B7o0cubUrho84651j06D70wNyuCst2x1Lzv8VDEh5x
	 fgE7QP12dbPXQOs26AyinVErcDwm3sGfetGOC4pqFQV94Dj8rexmibw4TAXaO20jtS
	 b+lecp307tk4TG0WSH0pWi1PQ1ARReAjliMtwnLs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: [PATCH 7.3 248/359] KVM: s390: Fix race in handle_essa()
Date: Mon, 21 Dec 2026 16:52:28 +0100
Message-ID: <20261221155111.817856591@linuxfoundation.org>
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

commit c93dbecd50bfa84686196bae687bcc780aae7a68 upstream.

The check for migration mode was performed without locks. This can
obviously lead to races.

Fix the races by checking for migration mode again after taking the
appropriate lock.

Fixes: 6cfd47f91f6a ("KVM: s390: Fix cmma dirty tracking")
Cc: stable@vger.kernel.org # depends on "KVM: s390: Small miscellaneous CMMA fixes"
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
[borntraeger@linux.ibm.com: remove unnecessary if]
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/kvm/s390/priv.c |   30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

--- a/arch/s390/kvm/s390/priv.c
+++ b/arch/s390/kvm/s390/priv.c
@@ -1237,31 +1237,31 @@ static int handle_essa(struct kvm_vcpu *
 						: ESSA_SET_STABLE_IF_RESIDENT))
 		return kvm_s390_inject_program_int(vcpu, PGM_SPECIFICATION);
 
+	if (!uses_cmm(vcpu->arch.gmap))
+		set_bit(GMAP_FLAG_USES_CMM, &vcpu->arch.gmap->flags);
+
+	/* Racy best-effort check, needs to be checked again properly with the lock */
 	if (!READ_ONCE(vcpu->kvm->arch.migration_mode)) {
 		/*
 		 * CMMA is enabled in the KVM settings, but is disabled in
-		 * the SIE block and in the gmap, and we are not doing a
-		 * migration. Enable CMMA in the gmap.
-		 */
-		set_bit(GMAP_FLAG_USES_CMM, &vcpu->arch.gmap->flags);
-		/*
-		 * If we are here, we are supposed to have CMMA enabled in
-		 * the SIE block. Enabling CMMA works on a per-CPU basis,
-		 * while the GMAP_FLAG_USES_CMM flag is per gmap.
-		 * It's possible that the gmap flag is enabled and the
-		 * SIE flag is not, so we set the flag always; if it was
-		 * already set, nothing changes, otherwise we enable it
-		 * on this CPU too.
+		 * the SIE block. Enable CMMA in the SIE block if not in
+		 * migration mode. In case of races, the ECB2_CMMA bit will
+		 * be cleared again when KVM_REQ_START_MIGRATION is
+		 * processed, before entering SIE again.
 		 */
 		vcpu->arch.sie_block->ecb2 |= ECB2_CMMA;
 		/* Retry the ESSA instruction */
 		kvm_s390_retry_instr(vcpu);
 	} else {
-		set_bit(GMAP_FLAG_USES_CMM, &vcpu->arch.gmap->flags);
-
-		scoped_guard(mutex, &vcpu->kvm->slots_arch_lock)
+		scoped_guard(mutex, &vcpu->kvm->slots_arch_lock) {
+			if (!vcpu->kvm->arch.migration_mode) {
+				/* Retry the ESSA instruction */
+				kvm_s390_retry_instr(vcpu);
+				return 0;
+			}
 			scoped_guard(read_lock, &vcpu->kvm->mmu_lock)
 				i = __do_essa(vcpu, orc);
+		}
 		if (i < 0)
 			return i;
 		/* Account for the possible extra cbrl entry */


