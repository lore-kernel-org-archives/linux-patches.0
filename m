Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911602;
	b=NkOoxfX1qHBt2cHKEV+XsmTW6nC50rQalLOmkahEB/Jbt7CVM8WmePZkOJ5MggBrdh4x
	 k7X1TPllX/hoX1eY6U/UakSc6hENRKomfHjp7tw979QU6zMGQ0j2v/lvxkvqU0/gflSNL
	 5c6ea0VtTuVYaD8RCP1OVeAwRg+40Lq/Xy58qjeagJ5BWANO3A2M4RI9z3wwrN9qktZQN
	 8jkFDL5W9m6SvhfAL4MsLdUyq9zxw6jzO24moZPZ2n4/EzpW7zALIGRqs+klL4C4qGesO
	 YFwZaLMCZ3fpwbFU7XDmT+UGq6qi++BUaUur5R2w4ouTIPRj/e71TQjuKDCqEba2/JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911602;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9NWIHQ3ZkGapJSe/rxB3qNM0jOAepAKLUHAcnS0lB7Y=;
	b=aAntSZeRrOugb4S+vbK6y0wFJi5+7/uYlb3yO1b9k9dFaxBHN8RaRlSIqa1N0MVOtX5v
	 5FryvNdxuP/KViW4bgf77mu8za+cqDTAav1aZ9oge58vnhOijQULJ58r/p5kFcNhoee+Z
	 EGP/3ObVLL7qqjKOHQPt2POPbM6I4yAED0W38WCBa3Tr/GKUkhpBmcW2EhG/74Ob+2/k9
	 KTJAfuv61ttwT0yMJDaf3+ZLqAnL/Fbe7O2RfIstlFlbdhHbeZ6F1sO/31PpNlpPYbTnK
	 Bccba3/i9EAXGCF0gcNl2rAzjUeggdgdIaYvnJ9B3b9/5CcaDPpUpsIBhCGPFmbmjkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DvLe4Ezj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A88606A325;
	Thu, 10 Dec 2026 14:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DvLe4Ezj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57DC51F0092B;
	Thu, 10 Dec 2026 14:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911601;
	bh=9NWIHQ3ZkGapJSe/rxB3qNM0jOAepAKLUHAcnS0lB7Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DvLe4EzjS3Bgxa2cALuh2BxfpmSuUE5HBshY7GFv+ctItpoP5PT9+ZvT60CdR7orY
	 uvOTn9+f7TKCIVEpFxBNdjgeTf8z8v/sA+SDFvAZ/b6MCLUjJZXHlD31ZZ+t+7UZyK
	 Sor/draasGiRZzhYyOa8DNHdJ4ORlw7e07Yy9pkc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 008/588] KVM: x86/mmu: Propagate the return from kvm_zap_all_rmap_sptes() out of __rmap_add()
Date: Thu, 10 Dec 2026 14:31:20 +0100
Message-ID: <20261210134032.202649865@linuxfoundation.org>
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
index 66bec9ee99f63..8c9285779eac7 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -1688,10 +1688,9 @@ static bool __rmap_add(struct kvm *kvm,
 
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



