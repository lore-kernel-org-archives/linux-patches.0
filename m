Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915525;
	b=47r0KHgK0Wn6Kj4WmDkiNPz53+5a6k4P+xVh/NhV0zxkHdcLHq3Uq6yIB7S9R2UAIJDH
	 GrkYtdJhejAhLnIv/5YhqPanp8cn4D0EdeAGmxYruSFyFFIgN1aSP8tAARP7o14kpp+uj
	 BoKVXwWlj5re+fGkv9LZD8xJu8OyYnd66zM0TpQ4TWlnh/AP3QU/e3r18p7AuwESLewD9
	 Tr3z1X8t5/FLB4POlhyb9arVqGx9aJ/WTGvqZJ26fU69fE3mJkRdN6p/Nt5dluQz2N9lQ
	 W4elrHZIKx0+sAu/yUu2DHuSKDblMnJo34pzkW9u6bOW8JCgSLEVFgmvvcyklAQYjpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915525;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0DwywLeIQLbG2X0ggO9RyO6hHmhTeUR5eSNRCZcjbA0=;
	b=Jh2U/mTbG7oHNKXDhDZNrP2MvmoOt9KM9BCiqqJ9tkZEN/gGtMyFhGeIpKr3C1FebLkB
	 KaW5MGBHHDB7RLhYuC+K8APGqULKAIT/tLMVCx29CwJoLdy1pTFgnBKNdJaS3ibiTiu07
	 bsmyY9rV76S79j2l2oyB/qDCFcMCWDnqq/5UnTqlYLUjaXrcbhQAgck7Wj2PDGT20LpqK
	 Yq0Yelhdo+ViuLhrQyA6NR7ctOST/ybqxALycxK8XIOwE6rRHtnogfdQ5bJcxEcu9iBRq
	 xZlMHhk2k633NTwgymj3zkd8CEiKxJD15xwRGw6020X4KeL/zYe97GHRflqWfVPhrYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b2W9n7FW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C04606A327;
	Thu, 10 Dec 2026 15:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b2W9n7FW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B94331F0092B;
	Thu, 10 Dec 2026 15:12:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915525;
	bh=0DwywLeIQLbG2X0ggO9RyO6hHmhTeUR5eSNRCZcjbA0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b2W9n7FWbanRc9r9tYf1fPOcwWN/3jZrGZlqyhpZD3c2ZVk8aWEX/QMkxBgXLdxEa
	 MUTfiZrfs5z9bOkWe9NaF7GiKuM0N9OWA2yUb3F0zxWmep192NA65nUz0mvVpSctf9
	 x6ZDFNrZbDfNr2iUPkA6lN5CDGP94PLNy1U8b70s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Fuad Tabba <tabba@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 025/502] KVM: WARN if there are dangling MMU invalidations at VM destruction
Date: Thu, 10 Dec 2026 14:32:53 +0100
Message-ID: <20261210134023.799663043@linuxfoundation.org>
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

[ Upstream commit d497a0fab8b8457214fcc9b1a39530920ea7e95e ]

Add an assertion that there are no in-progress MMU invalidations when a
VM is being destroyed, with the exception of the scenario where KVM
unregisters its MMU notifier between an .invalidate_range_start() call and
the corresponding .invalidate_range_end().

KVM can't detect unpaired calls from the mmu_notifier due to the above
exception waiver, but the assertion can detect KVM bugs, e.g. such as the
bug that *almost* escaped initial guest_memfd development.

Link: https://lore.kernel.org/all/e397d30c-c6af-e68f-d18e-b4e3739c5389@linux.intel.com
Signed-off-by: Sean Christopherson <seanjc@google.com>
Reviewed-by: Paolo Bonzini <pbonzini@redhat.com>
Reviewed-by: Fuad Tabba <tabba@google.com>
Tested-by: Fuad Tabba <tabba@google.com>
Message-Id: <20231027182217.3615211-5-seanjc@google.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 virt/kvm/kvm_main.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 748b119b34155..afbee2c66d3ce 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -1333,9 +1333,16 @@ static void kvm_destroy_vm(struct kvm *kvm)
 	 * No threads can be waiting in kvm_swap_active_memslots() as the
 	 * last reference on KVM has been dropped, but freeing
 	 * memslots would deadlock without this manual intervention.
+	 *
+	 * If the count isn't unbalanced, i.e. KVM did NOT unregister its MMU
+	 * notifier between a start() and end(), then there shouldn't be any
+	 * in-progress invalidations.
 	 */
 	WARN_ON(rcuwait_active(&kvm->mn_memslots_update_rcuwait));
-	kvm->mn_active_invalidate_count = 0;
+	if (kvm->mn_active_invalidate_count)
+		kvm->mn_active_invalidate_count = 0;
+	else
+		WARN_ON(kvm->mmu_invalidate_in_progress);
 #else
 	kvm_flush_shadow_all(kvm);
 #endif
-- 
2.53.0



