Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911632;
	b=J4UEM2UkR1f64IdCA8qfmwTCckHehE0vOUeF4A/a3MK8H4qInSnODdr32+MYhxy+KRw7
	 cAlhfQRIaiaTucrVtkVzo/T5umwWYkxqZhkrEwOq63ViDU5lgFIOlAdulTfZw69KVzI+0
	 aJV8Fuvt8gw/ck4E6/WCIn75Cb9CuBEzXIEiiF1dWqM+RNNqXg3zOuaWo2OIYVV2wekyk
	 3jRGbo0ud5mCmVfnEIGrmZOCh5S3PzEg0mLZTbb5EUL9D/igVjnPG0x+4+9/VNQWAF6iH
	 DIzQtIUtqgMeP9oV93rKFidmJIqP9Yqgc6fCP+dazrxObNcFaAGoyFzVoyLbq+3dt5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911632;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BZcGeEAWXB+2GCCFMGqV6zaGRwpRwIE5Ztk1mjgfUXY=;
	b=rUHdwa7qYP9/sYUwgK33ervCei6fULkzPgXU/fkr2x/7n+h7tZfHA/R2xPG/Fxu3RENx
	 y22ckwSIqUWv/szGtnpAamIqGweovGGBK8S43dmkliDLy/cfX/6gUZUQcMLPQVdVZO0G/
	 pUR1ve0ZrhYLgbbt4PffCmYkvRhtyhrqFuStTmYNQw+MflSRm+ZMO1b4r4b/LZ/kCwhY9
	 RkjbEtXw3qDyPnK7pQkYzs/FnBZG+mHPfxJAn8yq+C/yRhADrPpCTFDcqxHYJYwZt23vx
	 7kX+n6HkmO807iVExJgf01yVrc3pj5xqmrPqod14DuO/Aw6aBT5Hs1bpdA7lzqVPquw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="xZoMZA/w";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D19B1606A31D;
	Thu, 10 Dec 2026 14:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xZoMZA/w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3127C1F0092B;
	Thu, 10 Dec 2026 14:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911632;
	bh=BZcGeEAWXB+2GCCFMGqV6zaGRwpRwIE5Ztk1mjgfUXY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xZoMZA/wgXbUc6rFRjlvHXncI/z6EMy1JgsY7Ds1ZZy95G+PIwtAqDTkl8HkMEGgc
	 0BbXbdnvS5G0+P/OQdYw9dvQvi2d5WtrgLuR1dhPTUhiXsTu1aHHHbukT1MEnR6l0v
	 ppUAamSQaFMK6RQDIUYOIkEdn+8jAoU+18oIYG5k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 029/588] KVM: arm64: vgic-its: Stop the VM when handling MOVALL
Date: Thu, 10 Dec 2026 14:31:41 +0100
Message-ID: <20261210134032.753978371@linuxfoundation.org>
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
index 0f77c755b16f9..397c882609314 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -1399,6 +1399,15 @@ static int vgic_its_cmd_handle_movall(struct kvm *kvm, struct vgic_its *its,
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
@@ -1411,6 +1420,8 @@ static int vgic_its_cmd_handle_movall(struct kvm *kvm, struct vgic_its *its,
 
 	vgic_its_invalidate_cache(its);
 
+	kvm_arm_resume_guest(kvm);
+
 	return 0;
 }
 
-- 
2.53.0



