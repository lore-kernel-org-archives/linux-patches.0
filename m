Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916888;
	b=H1qZZZdfJnrXGJzhgMKrywxGeG7kl/CMDJaLeB0knMUz16rASF93ymQbM/Z6lO/aJLph
	 497M/hmWUrKlfzm1IzSolTA9cgN2S3GWAonVpGGaiUy6JYONpKZAv3OUY1oe1VS1UDZ2r
	 eYvbfmbivI0AianIdKfU/o4ik6WOIpZZr6dSECAhRDbiPJiLMEQg3oHiOVosNnBMiUAYI
	 8a4wqeehHDMiRBog51Lc+mKpTEIHb2FmVh2LWRtYCv2n6yILhLU3zP+/l/DnAz4VeSYKF
	 MPlf0R+79g4EowmTcOxRNF0tInCssv97qf6XhPBZluaNP/7a13/RHGyOOj5ofQkXL2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916888;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I3H7U1Ba4DS+mMeYOUa4OWgnsNzWymKdjfEv+ogGe5c=;
	b=TApuFF3nH1iY7B33U+IxuKMGlgo2bzujKR6r0I95PdHv4eV1QKjar8KbpppMJXo5Aa52
	 yRl+jApg9DtIN9UM+ba4ofxfsud2joxQDjzxseW+CMqP37WJ5cYpkYzLsNXBJjXkHGzCQ
	 st7tGA0zV9uK+OEwShcGCf4g8jZTqdkwMwCLxQ4PveAFTsOLnG0IC1CHDIuXsvJTKzF4q
	 wT1+6pPQ5hpn5hyWLUdzuu6kA5Fd0NWERTuowSe7KL9oy2ZVVEYELRWWwIKjd3iyDYLty
	 BX9BDxGdYLSC2oKJBOpT729MRrXS9iOuXAJM7ZdN2woQJn3JAtBfIiBp6am7Kusb3pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gqd80wNL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E9D606A325;
	Thu, 10 Dec 2026 15:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gqd80wNL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A1431F00A11;
	Thu, 10 Dec 2026 15:34:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916888;
	bh=I3H7U1Ba4DS+mMeYOUa4OWgnsNzWymKdjfEv+ogGe5c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gqd80wNLtpqwlYs7esIz3sjf14LXZLIPCIuFfjoKrPpUFrnMIB1MwezV60EBEePRD
	 YF+B28GQmq7C3BsSHoakPwKeR+IDvxUt4NgPpMUVcK3TW8Cz68pzFY9JgkIa3JbNPt
	 vQi8jouvidPHw+riypJh2MLxwXmeEu6yucSOjsZ4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Marc Zyngier <maz@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 036/443] KVM: arm64: vgic-its: Stop the VM when handling MOVALL
Date: Thu, 10 Dec 2026 14:33:59 +0100
Message-ID: <20261210134020.780114756@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Marc Zyngier <maz@kernel.org>

commit b31bce255a009b17c26bcada1f23c15ebc3fbff1 upstream.

MOVALL is a royal pain, as it requires us to iterate over all the LPIs
and move them around if they are on the correct source vcpu, and
requiring locking for each of them.

This locking can result in contention for vcpus that enter and exit
the guest, and hinders forward progress. In order to make sure such
process is not contended, just stop the VM altogether.

Nobody in their right mind uses MOVALL anyway, as this is a rather
braindead aspect of the GICv3 architecture.

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Link: https://patch.msgid.link/20261015100539.1011760-8-maz@kernel.org
Signed-off-by: Marc Zyngier <maz@kernel.org>
[catalin.marinas@arm.com: adjust to the vgic_copy_lpi_list() based loop]
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/kvm/vgic/vgic-its.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-its.c
index b290ccd644e7e..5622c7edd172c 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -1460,6 +1460,15 @@ static int vgic_its_cmd_handle_movall(struct kvm *kvm, struct vgic_its *its,
 	if (irq_count < 0)
 		return irq_count;
 
+	/*
+	 * Bulk operations such as MOVALL are a pain, as they can clash
+	 * badly locking-wise with other vcpus entering and exiting the
+	 * guest, should they be affected by it. Stopping the guest is a
+	 * safer bet to ensure uncontended access and ultimately forward
+	 * progress. Yeah...
+	 */
+	kvm_arm_halt_guest(kvm);
+
 	for (i = 0; i < irq_count; i++) {
 		irq = vgic_get_irq(kvm, NULL, intids[i]);
 		if (!irq)
@@ -1472,6 +1481,8 @@ static int vgic_its_cmd_handle_movall(struct kvm *kvm, struct vgic_its *its,
 
 	vgic_its_invalidate_cache(kvm);
 
+	kvm_arm_resume_guest(kvm);
+
 	kfree(intids);
 	return 0;
 }
-- 
2.53.0



