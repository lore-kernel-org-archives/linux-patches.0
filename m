Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445061;
	b=q3jILKdGg1az8FTqH+5SUsvmF7FTKFHSQP1IXtnlJ665dO0GFn/upQqzr0nZ8ohAD7Is
	 iU7hiO1Ty+b92CdkFK+xG4mqRaxnC7xt5N1lqTl8vPYK4tvFB+jWk3KADZk3BPWTF7Ste
	 +Z8VMCsn0fR9oxCAOc8bw9cdCWNbTIwq6tMbzoOFZ5Q8LxlzAAjwsqPPCaESRa1Za7om2
	 lWIkwd1avoYbmukwsIVKE6l83loDqZlnZ/k38QhU5pfcNc78TM51XYpkVOl1S3ZwZIPqn
	 7IYqIwMmn5t9MUlDLQ0y76QbGbLqRDjN9474CJD6arq51EPsWQ5Lo2GWJQ8KGeI2P7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445061;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WcyhTfi7/f9L0U187skw+qOgm8I2fKopsyHhJyNKbgo=;
	b=3aAlXtoxVO6yGpY0gaxEJ5lZy+wmk71IgBx7gQr3dat+bz24NgWky9W6jxEeAhGVwCJ2
	 gWUQXmiXJXePv1x05DtP1fWh5kY6SwVmRgU3iLEtO4nZQUob/qcXHoOhlNhQoHUXxC2rJ
	 K4l4rc39vgeYtiiAD+sh2gwRtAVu+DXJooRAAvdIx48DrqMcI35wInMNp1hCb1D4RxvyU
	 yVNcpZrcQyaFa7CSkZsV/OETkLJEgAA4KL6nQCp5RFYgz03fBc4ogW0RzxnnNGHhgYIL8
	 2DSmBF3L1veMaHWF1MFspTOXgKWl6/gQVpddM+Pnn+PGSBrNyhibf5+/5HzcV9MruJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kePcTmqx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69BED606A31D;
	Wed, 16 Dec 2026 18:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kePcTmqx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB2E91F00936;
	Wed, 16 Dec 2026 18:17:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445061;
	bh=WcyhTfi7/f9L0U187skw+qOgm8I2fKopsyHhJyNKbgo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kePcTmqxZj/3sBfQJBomIsbKuVMxA9rZ2kicX1hrSeoeaFVk++aiRE1tcQctHciyq
	 HaJNR84AygfS6ZOcAk6uM8pp9BOo5oJFHQqkQBWgxcmDYssAve2A/bDGAq0fSn98xX
	 f5sfsUlIX5rNazztSlQDxv9Bfqh5q/oksxXaIsnQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Fuad Tabba <tabba@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 327/540] KVM: WARN if there are dangling MMU invalidations at VM destruction
Date: Wed, 16 Dec 2026 15:49:44 +0100
Message-ID: <20261216145255.343141157@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
Stable-dep-of: fd00a80aa395 ("KVM: WARN if there are in-flight memslot updates when a VM's process exits")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 virt/kvm/kvm_main.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 6af9ba5dcad17..0e786482403fa 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -1322,9 +1322,16 @@ static void kvm_destroy_vm(struct kvm *kvm)
 	 * No threads can be waiting in install_new_memslots as the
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



