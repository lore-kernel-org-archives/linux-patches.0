Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915444;
	b=oNOuaFZWMaj0lPnLd+7ysn5NkewyrHFeBDvEWKJljtQ8CShflbct8gIGTvR4vFVP/CAU
	 ja0uvzisQRJiOeSUt9M6UBafRTIFd6VuOrXoT/n+6Wbyb73iyj1IJAShqqtaRlcObALhW
	 UnfhIok7nEogXyhLJo8oUZHP7WnYJwoWAC8MgTui2lXww9JG2cSgnLHea6bvWBK+JtPDf
	 uAJSRjOe9I932R3xW07AN4cE1CPX5Lc4o7wzeYsRNVksFgwhDuzP5sHElxQaqm7aMXYY3
	 eEZnWwQx1GcAajR1qjwLptRYMD3HcNStWULB62ccp9ZksL1rkHwGRyQBTUk2LwMqmjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915444;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mbK1BiDsL8B5BxN+OmmdGiqxHTEd2Int3ri4pUwxLJA=;
	b=PuKWsvrqjhFg6B9UfPE0e1T6LuCvdL6A2ZaoXRL6Z7Xh1hn6iwwuWphl4651nkibIam/
	 QyOtTZntneKIz5phGc9bE91u8XYH6Gwvpe1MBXW7US46BAYxeHi7xZYuPZ+c2AWPC/D0p
	 9y3deTBhhcbbZ5lecKCbLxxgdrK/GsaqULXb1pKTHhsY1zq1ZUVHHM5omittRHob6vv4I
	 BHzWyim05znMnG3FV+pnZAWlEsA3FarGmIbEx64mMbnxr/V30PZbYSZ653wRj7uoeEkao
	 JtxgZldXvXY3NqaXVENuxqXIK3LmxYeKLRClKTA4oZ0dwbuP3KEVNCOL3UDzgsqOmAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iWNS6IyR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2224D606A31A;
	Thu, 10 Dec 2026 15:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iWNS6IyR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 776B71F00936;
	Thu, 10 Dec 2026 15:10:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915444;
	bh=mbK1BiDsL8B5BxN+OmmdGiqxHTEd2Int3ri4pUwxLJA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iWNS6IyRcuK4gc7MCrJkPsAw71Q2IxZOj2VQYLCsexIJ6KdELQgySm6bVNCOfGbde
	 uRFEmrheC/tJvEcc/Er4W/1Pjyu/aCn2Tu2v9Dx1eb0HPPKta1ILq6THOyO9G8agWK
	 EtGIWRVgVTB0FTgX2iiDOHcZaW9xSzWsooLKh1+w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 018/502] KVM: x86/mmu: Propagate the return from kvm_zap_all_rmap_sptes() out of __rmap_add()
Date: Thu, 10 Dec 2026 14:32:46 +0100
Message-ID: <20261210134023.608117000@linuxfoundation.org>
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
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kvm/mmu/mmu.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index df613193ae4cf..b79f937dd59ed 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -1639,10 +1639,9 @@ static bool __rmap_add(struct kvm *kvm,
 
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



