Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915489;
	b=V7IkzuJAT1yyzSL+TTqgLZb+IqGSmfus6xKu5Ywhi5aEsl6bZfOrTtgG9owbq0vhQQoR
	 oUavku58IcuhOCFyu4NwJKXd35Q0cy40FgSfHRPDguSdlBVmRsev4vLB690WiqjogAq0P
	 rxcPZ8JkNgOJ4yukDjlOIRy15ifewHULt1UXV3aG8nPe/RiqzYe01bLUS/x/xENVou/D4
	 UnTeA/rSlVRw7IYRKfSKBCpg9nkiGSdwnlaffTd0bZMGFFFwrPQB1MuTqsZBkXK9SRP/u
	 1+KjNe4LziZhmhGf5tz8CLuC5S9+EC3FChIVSOBUahPC30uqOCUsT8R6OROhOXyPRjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915489;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SmmQ+bpIaqlCUneHb3U58WNrz+GWPXJZj5P392DXX5s=;
	b=Q+/V55yXmc4oCecwE7+Hxq6SHmgqo4N7iZaSzVth6CK3Nb08pY94LvWUw0ozpfcFvJgR
	 +cE9imB9U4S6gKRlAF9DWDPVdyZQ67z4lMNa/z2FAvZ5ZU7PU2Lhi8jvOfIBRaWby698g
	 Kgv2Gi95ylMpN9j//jNuOaQgMQIkYDJu499AOIkN+EWti6f/mKjc3usKZOw4qyqY4X0xw
	 R8y4aCuZL7A1KxjQs3PmWgDdFP3/YNbll6iV+cP6/MTlvpyp+om4uwWPL8CYSHnNg9p2t
	 8SlC3HT7VEZFkBJlm35U2uluQkQQlatbIzadOhe7X/Um+JWAAMfNmiKMGd+WIASB/9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QCRoahuS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9001606A31D;
	Thu, 10 Dec 2026 15:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QCRoahuS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 491841F00936;
	Thu, 10 Dec 2026 15:11:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915488;
	bh=SmmQ+bpIaqlCUneHb3U58WNrz+GWPXJZj5P392DXX5s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QCRoahuStbaFp3H4t+jvkQg+2eipgai8/mPep3WW+cklaa7Za21rDg8+aVqffk+oP
	 pHU0ua03N5IL6VRfEMMNdiUfDMOUruToTunvX0WSJOZlmDnbMXL1tVm587m8C2SQ4g
	 7B6P5rUaJTMZyQHBpTLVBJ7vk5x1H/SPSQLrYO84=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Marc Zyngier <maz@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 050/502] KVM: arm64: vgic-its: Stop the VM when handling MOVALL
Date: Thu, 10 Dec 2026 14:33:18 +0100
Message-ID: <20261210134024.482171235@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
index 2b393e2082c84..6334c41dbadaa 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -1494,6 +1494,15 @@ static int vgic_its_cmd_handle_movall(struct kvm *kvm, struct vgic_its *its,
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
@@ -1506,6 +1515,8 @@ static int vgic_its_cmd_handle_movall(struct kvm *kvm, struct vgic_its *its,
 
 	vgic_its_invalidate_cache(kvm);
 
+	kvm_arm_resume_guest(kvm);
+
 	kfree(intids);
 	return 0;
 }
-- 
2.53.0



