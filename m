Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910209;
	b=iG3srdBy6xrkoLvhCbH+4v0YKEFYrnVTpa/N+5EyHbv4NudXzzpUhd1G8dT5f+v72nNC
	 9exTTCMhXKUOsnjErV8/UCbPxBt5Ra8hbqk3juVFSlnneb3F1pRwGUeIf1WDKhUFxzWTa
	 On+eAth2RKwbNTpozdYx9aptRhtqNscYKv0yb+KE8rGYQoS/UV523KO26NiSXxCTHaCsy
	 z0NuA5HrWEMN4Yb9lvRcDij/dXzw+k6TFplOIEjSpMi7K5T4fJAouDvWhE/RP2OnqwJjM
	 NGKV7E5lh2AdvjexU2xWOK8NO0fkedD1dKl09CDw8vsluOOgvGxkN2mCTgOU5nvwd2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910209;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/7rIMvTeZfY7PCt/ItqJURbG+v009rLEDEmuyWT9ruw=;
	b=4hi8ipCAzTIw/rIVk/YOoa/JiULm4ETCinaZY9zzgXu0XesZlGEBfUyPVL5H07lc7Zpn
	 H1B1Y1IFOq3NkwxqyBRUhI1Tr2CPVinqLBCa2pUZ0FhiPd2yD9SKqctl2tAekiKXhOnge
	 gwtmqn6ARHnyzRexP4tsI9fNqcHK37z0a1CzYCOSXIG4Khj4vQDrChNJmdpHF9SpESfQv
	 N5FuRrWfU866LWH9NpEsZeGdS54CbD9AiAvGfTdaKXv0Cl1vWs3C7+9LljIPhD4qK/mpC
	 g9tF3+3doNHB8Kiu1+j0+Pgbsos9O0lXEXaVMhwphn/l4/yecuh986vPnT/3KUB7Vsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iIaPMWMz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB96606A31A;
	Thu, 10 Dec 2026 13:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iIaPMWMz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFB4F1F00A04;
	Thu, 10 Dec 2026 13:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910209;
	bh=/7rIMvTeZfY7PCt/ItqJURbG+v009rLEDEmuyWT9ruw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iIaPMWMzVPb1jUBvC6BuQ4keAsf4aIp978TDflzUV5A1tutfN5JWCLqVfIfpx5qF4
	 wSefePlHOm4ZV/8hh0Sv4vsZ53I791Zif4GOiEOxc18QX6Xxw0SBLcAJoQXBm7YWsi
	 ncFkvMABZnh/b+wpkRdyx1oQJEWWwRUBehtIdHtY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 006/509] KVM: x86/mmu: Propagate the return from kvm_zap_all_rmap_sptes() out of __rmap_add()
Date: Thu, 10 Dec 2026 14:32:33 +0100
Message-ID: <20261210134023.411598641@linuxfoundation.org>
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

From: Sean Christopherson <seanjc@google.com>

[ Upstream commit 4e29a0c758a9ef3668f7e52305a6727796ff516b ]

When recycling all rmaps, propagate the result of kvm_zap_all_rmap_sptes()
out of __rmap_add() instead of unconditionally returning "true", to make it
more obvious why a TLB flush is required.  Barring a KVM bug elsewhere that
corrupts the rmaps (mmu_lock is held for write), it's impossible for
kvm_zap_all_rmap_sptes() to return "false".  And if rmaps are corrupted,
KVM has far bigger problems then potentially leaving behind stale TLB
entries.

Assuming there are no egregious, fatals bug elsewhere in KVM, no functional
change intended.

Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261113155010.442816-3-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kvm/mmu/mmu.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index bf5e69499c0a7..8b10417433467 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -1718,10 +1718,9 @@ static bool __rmap_add(struct kvm *kvm,
 
 	if (rmap_count > kvm->stat.max_mmu_rmap_size)
 		kvm->stat.max_mmu_rmap_size = rmap_count;
-	if (rmap_count > RMAP_RECYCLE_THRESHOLD) {
-		kvm_zap_all_rmap_sptes(kvm, rmap_head);
-		return true;
-	}
+	if (rmap_count > RMAP_RECYCLE_THRESHOLD)
+		return kvm_zap_all_rmap_sptes(kvm, rmap_head);
+
 	return false;
 }
 
-- 
2.53.0



