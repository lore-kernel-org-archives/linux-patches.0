Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384875;
	b=ulRCnMDVpZN6+y9D0X/03Do1jaPja3DYNh3UbL5Z9VPhfQ/XEl0DKboX375OJWi2XQ5A
	 KsIE14DBEzo8uBZfqkrVNBrjQC4IGi2wtKcreL1vqIbBeK8zyodOi5DP25BIGtwyi/SG+
	 EZXKT6JeAaH5UFiDAjy5LVunwW6DhltPKeUAA2yesrAogaTzk3YPGRvYlPNmCIW8/G4ev
	 UUXHzI+wD2xBX5/p5Nt4dJWJWgs6Y1L1J19OVxrkISpEJO/xBt/K+adxOyyNFeHQhlBCX
	 B6YORPJoekazgVZkZ9toFN3Rzk323xmKUt9dYTEpikecmvBRf6j7EdLpEqaif+VO55w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384875;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ige0D1QEeB/y33zq5e4Ef6ZotHQjmNCY7P4OSd/SKQc=;
	b=3OO2FCI9LEPxLDpl5SbOXy/7ELK4v7WQI00OEM4hMBXCuHwXKsg/eDjx7nAk5FDg7l/c
	 zQSpGgrJhHPZ3xr4KoKwt51cfbI5eCzCPNdYLZ3ZcD6rs21l5PA+0NzhEjutIo/CjC+Hu
	 JgV5aOVOB2pibVCgSRztr3ieqAFzdv32IQgKzyk9YK1MdoCzMgduprToDE+LKUAFkRAdE
	 9JVAvri4ba1uKVe6UroHcIE5YRjG135rg/RxccxPVPqPkYD46WJhj5zVZONygJRFU089L
	 zET3UxE5PahGF8uCPIX1H16fdL/lUiQnsw5aY+fNtd6uQX7E2EA94pufktNS79y6vAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VwQR1c4Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A770606A322;
	Fri,  4 Dec 2026 11:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VwQR1c4Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38A821F00897;
	Fri,  4 Dec 2026 11:47:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384874;
	bh=Ige0D1QEeB/y33zq5e4Ef6ZotHQjmNCY7P4OSd/SKQc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VwQR1c4Q/JesPmnQLWUDzq9tePWPQAGtz4oZYC1j7Bj1BB10gneOlYBSdU9d2ydt6
	 eu1EvtHIBp2C21NgAxhJh1WLOe1A5wSuhN5Q7BmW4L0I0/k5nAHpiXtALGfucdQf/M
	 BKcanVDF94qiGdN+aYa0gfW2rAwmKmDieIpI17qs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	sashiko-bot@kernel.org,
	David Woodhouse <dwmw@amazon.co.uk>,
	Paul Durrant <paul@xen.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0279/1167] KVM: x86/xen: Enforce 4-byte alignment of vcpu_info registration
Date: Fri,  4 Dec 2026 18:55:06 +0900
Message-ID: <20261204100709.318361129@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: David Woodhouse <dwmw@amazon.co.uk>

[ Upstream commit eacdb76c5f04956035c5d7f7e1973028f30684a2 ]

Xen's map_guest_area() enforces that vcpu_info is aligned to
sizeof(xen_ulong_t). KVM has no such check, allowing a guest to
register vcpu_info at an arbitrary byte alignment.

Enforce unconditional 4-byte alignment regardless of the current
shinfo mode. This is sufficient because subsequent commits ensure
that all locked atomic operations on vcpu_info fields use at most
32-bit accesses. Return -ENXIO on failure, matching Xen's
map_guest_area() behaviour for unaligned requests.

Originally observed in review of an unrelated patch:
https://lore.kernel.org/all/20260604193554.1BA311F00893@smtp.kernel.org/

Cc: stable@vger.kernel.org
Fixes: 73e69a86347a ("KVM: x86/xen: register vcpu info")
Reported-by: sashiko-bot@kernel.org
Closes: https://lore.kernel.org/all/20260604193554.1BA311F00893@smtp.kernel.org
Assisted-by: Kiro:claude-opus-4.6-1m
Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
Reviewed-by: Paul Durrant <paul@xen.org>
Link: https://patch.msgid.link/20260831213632.81023-7-dwmw2@infradead.org
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
[ sashal: Dropped the HVA-variant hunk, which depends on a skipped pfncache feature, and applied the alignment check only to the GPA path, one indent level shallower since the if/else is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kvm/xen.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/x86/kvm/xen.c b/arch/x86/kvm/xen.c
index 335e046c68365..9dad266350609 100644
--- a/arch/x86/kvm/xen.c
+++ b/arch/x86/kvm/xen.c
@@ -742,6 +742,10 @@ int kvm_xen_vcpu_set_attr(struct kvm_vcpu *vcpu, struct kvm_xen_vcpu_attr *data)
 			break;
 		}
 
+		r = -ENXIO;
+		if (!IS_ALIGNED(data->u.gpa, sizeof(u32)))
+			break;
+
 		r = kvm_gpc_activate(&vcpu->arch.xen.vcpu_info_cache,
 				     data->u.gpa, sizeof(struct vcpu_info));
 		if (!r)
-- 
2.53.0



