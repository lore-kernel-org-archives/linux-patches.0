Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913852;
	b=wCvig+j77J8i+EGe58I1LCWob5g70BTFYOwl6muF00z5LUdNMwPyMpPjocLpYVJBlzUJ
	 rhCJjj8QR30JAp4Jyt/kmjPHDSAJzVNiwLjbnlQ15x12SBWTjuD2rS+yRYiykuiokZE/J
	 ISBwbTWEscxQPVbYTscKj44VoB7RXSBUnoyJyvyiqs86K2NLRAHLuAYyC0wQL96Z6UL/a
	 Y7lqrN5ZN3JPa/rM4LfGVR8LQ5e5Q54c1+fzIcb4LJ+uz+aMI2r+H07mmCvmPg5+RM2jL
	 ZMbjqHc+owUUnH5NubJ8M3kUSfQYzoLS4Y+KU9isEdvktfqEF9Gq4TFDKOGOJanaMTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913852;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5NXuveSYul+TPaP8Paa2gWnFXaJ+eJ874Cmn7ZEoAE0=;
	b=iQWR6cwfpmKzXg9NGbvrL/EjiTyjD5XBfccBoS0giYyGMZIdSbNkvD87ejWNXIrCk6iL
	 QjuPeV1fyJB47T7HnHLGx2S2fb/fRxauvwbs4ZeO+4nVMg6VcSdM/JYEILqezlYFtcqp+
	 At7Yt9nB7ni92eDaEORP3ftb1pq5jro2a6vFWY08z0m15ifZVxePEwpbt8AsGaXJxF1CV
	 xPOloY7Jvwsa3jw/xVP3i/5QA92U2pBVteqRuxuVSjTQIIW9cp86iNnvrZGyp5ah1bE4N
	 es+x7KSecQQe4Y/je7wIVx7q5iZcrTRB0G71i92SsOKQEwrpNsLcXlOV7rGLwKLmIPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1uEuxjsa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5529606A31A;
	Thu, 10 Dec 2026 14:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1uEuxjsa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26F5F1F0092B;
	Thu, 10 Dec 2026 14:44:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913852;
	bh=5NXuveSYul+TPaP8Paa2gWnFXaJ+eJ874Cmn7ZEoAE0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1uEuxjsa6NsiaMb7O5mHzt7sR4rRSDkwy2MRvkd5fe2wdbhGg7++YG2SHLUc7Tftv
	 RvpfeThAlkRUgwwwCTqk0ok7hmoMHO9452rFKzTHSjhQM3tT7xqN8pDD5lJx+ZGW+U
	 NLn+WxSzs05vh/ll5Knm7moZg8Ym/uVGZe/Q9Xi4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 020/592] KVM: x86/mmu: Propagate the return from kvm_zap_all_rmap_sptes() out of __rmap_add()
Date: Thu, 10 Dec 2026 14:31:31 +0100
Message-ID: <20261210134032.810926802@linuxfoundation.org>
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
index 0c2bbb9bd3013..bf72fd6781753 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -1591,10 +1591,9 @@ static bool __rmap_add(struct kvm *kvm,
 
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



