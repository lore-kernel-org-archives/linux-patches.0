Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910341;
	b=eRowYkcSktrqCFYbvdlQgAinrJRGKlrPF2bqmf+7gNKujRee4d2s+7OIcxXM7xll1cnH
	 2Lr7+vZ8i0xPU9B+YJ23nyHbDLY8ct2csGJOY8b/DE+x8imk1ZCMxb8qsfQ7cZNWDw4pg
	 BICtDN5t3ABkzpcpiyYT/rsBPPCK+fPvk/ZEnbKBoWihmmUdEb2vUwFV1S7dTyfNLY4n+
	 vrZe1MlRkESr3B7/GTUkCHgW5hPHAErZig/+BEdq97Eot2rHyWRrCMopjkLgMAHKAFCWR
	 uVxMj2xMDnTrBTvInuec2/CvggddbU5mGmzCfyTXzAxXTUjHDYHm+AHrhixFca3QDrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910341;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e4OKTJJPECAlr6vqgOHGuiEL6aSreLKc6k9BgeinYLw=;
	b=hIb/NShbcMRXRkxvgzTvJsGjFwzQL68l215RfdmlxOeAHyxeMLI3XIOqNxGPoBAM2JN0
	 6S7KW560a8ho3yMvV2hkhbsJ+25ZyeSx7SY8t3h5Awf2+QApA1tPvUuE/LaRpZmLT1r7D
	 E35O9FA3SqeIn0vDXeD+l3e4W4Ws3d7L9F2jDPnDVRpKDWCzG9fpljOdSrW4yr6aNrjBM
	 gJB3g1ftaX/KYw2Cz+4ng84hg7ngoCdWkw1PFBO4jT9I2Ydzuh+HCJSzXS+pfZZCDozbH
	 7w59C6rhiSd+f5YN/zBNywiWoDcSOG7Be05EMN2G0ojdzFT5b7+JUQZ2UxzrM8S2T4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="w3k/jGIP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723F4606A327;
	Thu, 10 Dec 2026 13:45:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w3k/jGIP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C500C1F0092B;
	Thu, 10 Dec 2026 13:45:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910341;
	bh=e4OKTJJPECAlr6vqgOHGuiEL6aSreLKc6k9BgeinYLw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=w3k/jGIPVYuUibL/p2NFEpqSusy/cETgrJGrvgxRG6tnVnDZGYpuKJOWce7+MJuxu
	 O40vtUpa3wCgdByQXiQDXGDhSyYgy/n6htD6/BaIVBX1IVNqM1aKy+NrcWY0pS5NtP
	 /Da9TdJoDCGmNdpsbqlTsLJdVTEkHlvGbxtFFS4Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 039/509] KVM: arm64: vgic-its: Stop the VM when handling MOVALL
Date: Thu, 10 Dec 2026 14:33:06 +0100
Message-ID: <20261210134024.313913876@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index 642dd6d0eb333..73d7aa700687d 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -1401,6 +1401,15 @@ static int vgic_its_cmd_handle_movall(struct kvm *kvm, struct vgic_its *its,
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
 		irq = vgic_get_irq(kvm, intid);
 		if (!irq)
@@ -1413,6 +1422,8 @@ static int vgic_its_cmd_handle_movall(struct kvm *kvm, struct vgic_its *its,
 
 	vgic_its_invalidate_cache(its);
 
+	kvm_arm_resume_guest(kvm);
+
 	return 0;
 }
 
-- 
2.53.0



