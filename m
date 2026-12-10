Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913968;
	b=rRCC2ghWn85QRl5w0HfGq21IfIsXjkT/gvfwYxJv02sv2yFCwDOX9QKfz0SdxD0Y/cZq
	 TE9shOe2OuC3kvuLa1PL6Q/TbHwbEdt62NPtFgzZVi/A5LvUX71B7fe97XAl7HubP9dkc
	 JrbPZwZwruWh+PyPBZo/ekycCO31ypWf88O42VUfiIeXaRUk9qlmzs2B+LqkuWJlPNrWn
	 abXI6MZV+b5Dg12wrheeaAS9suG5DH+IenN0kzlp5Y+u3DfVOhCZI8R76Tb1vOvksPb4G
	 OdXB2Dl53d5dyS4qvbClCn8R7A0nfwzoWjthP3Gdgu1g7gSTdxJvOUYSyyDrl3r5F6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913968;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=44fsQSZgjR1pTeroWoScbvLnmM65vDOQStiUETssXa4=;
	b=Oi2WsXRAc5uqLv+0DvFKLrPWicVTm2z3Xpkq1UFn55Km6QyqDhJTvpqLqyNwHFQDkGdv
	 PtcL1UUAFCKvJM0LNyvpsTsF0LTqrC5p19CzCRXA7Q4yD60WYAgAd0rhFpk9M/VUKlG7E
	 9RwG4tt9omf/obfhqOukRqkel0hWjfuPX9mAhuhY7R76uD/ebzN5hzrsQ9U8RycE1faj2
	 mPiGqy6pqjnpiNYY8BlkPmmdWZEPuMhPLiHeYiVZ2uusueWLKtN02lSDZt6rUuwy1Ue0j
	 HPnsl646ZO08lFx8+zQImkTv/iumEdQ/PL2v5LtSKDeWiv7XlaHFBwRuK8gT3uKonJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DmfpjiOG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 979D5606A31A;
	Thu, 10 Dec 2026 14:46:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DmfpjiOG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C09EA1F0092B;
	Thu, 10 Dec 2026 14:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913968;
	bh=44fsQSZgjR1pTeroWoScbvLnmM65vDOQStiUETssXa4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DmfpjiOGsKemaCexHmQjxpiEJkBb+a20fxvA6NlkGAG5L86MnCdTu4CCrBoojDG/7
	 Ez9umy1XwZiEFkDFUBX0KYvcXooAwGhXsrhOrWlEyU0oHDb3PB63UIiBX/S/VXpoI3
	 nYBa0zYoH4c0EFNgP/XzPv4vPufPB2CEOEj0xkLo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 062/592] KVM: arm64: vgic-its: Stop the VM when handling MOVALL
Date: Thu, 10 Dec 2026 14:32:13 +0100
Message-ID: <20261210134033.947832458@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/kvm/vgic/vgic-its.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-its.c
index cff18e79a3ac5..b4bf9dc811e2f 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -1421,6 +1421,15 @@ static int vgic_its_cmd_handle_movall(struct kvm *kvm, struct vgic_its *its,
 	if (vcpu1 == vcpu2)
 		return 0;
 
+	/*
+	 * Bulk operations such as MOVALL are a pain, as they can clash
+	 * badly locking-wise with other vcpus entering and exiting the
+	 * guest, should they be affected by it. Stopping the guest is a
+	 * safer bet to ensure uncontended access and ultimately forward
+	 * progress. Yeah...
+	 */
+	kvm_arm_halt_guest(kvm);
+
 	xa_for_each(&dist->lpi_xa, intid, irq) {
 		irq = vgic_get_irq(kvm, NULL, intid);
 		if (!irq)
@@ -1433,6 +1442,8 @@ static int vgic_its_cmd_handle_movall(struct kvm *kvm, struct vgic_its *its,
 
 	vgic_its_invalidate_cache(its);
 
+	kvm_arm_resume_guest(kvm);
+
 	return 0;
 }
 
-- 
2.53.0



