Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915497;
	b=cgje5NIqGvQtFbm2aIDXqDDHQU3iDAsQsHIIXmk7Yyu7/QYbX1sJil1wgf9NO89u302S
	 sW3sic5Yh/Xa/QygRpvx2wgVraiObGyldfUakB4CmrsPpcysLGbnbjdEoGIx9T3ELRPpt
	 HfBQN+cEK2xmkYjMAd9Za9g6DzgTCUrIkrYq75r3qK7qlUvPP0StscU+Els7w1UlpRZD9
	 ekAoGFNHHjcs1q14YGerboXjzKzmlAMpr28FnErkl8xCJuPtZDOb0jSK9BodL8tUH55UG
	 3GdPbSlxhGF++zHK+K6jalUQvKXtqHvSADtW874pf/FG1zyVbEHInmMIErvrKaxZX0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915497;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gqtwztn9HBkZD03zRqxYqHWEXCQHlI24PXXunIfB4ac=;
	b=lbGapRDAJnFJ8MDs5QJKyacJ+xrr5h9JawnhZT/jpBaTUiwkSVrvDfgZEuzfMAo4BH1Y
	 34IDx19/C3PtXey/FC55NundDYNdQ/gjIAmOGFphu2s1vSq0xnSx/q6X11/JgjEoKd75z
	 OXDLzkKPDUjPi5TU+/CDfsp6+O08clhWSgrOIr20TEX2+Y8BHFgQHEvOz4ywFH4psR7l0
	 iEZ0npLRVZ7K8DQWNebZJN21t1bgpGhTBH2kXlhmZISRM8IJQtNWqP+mheojcGqmd2C0l
	 7t18jvq8IcV6xELHv7/hMkErfuCMw39eQHRySNHkeIaHMhimjKFCht//r9wkS53up7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vsah+l2E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F11F606A31A;
	Thu, 10 Dec 2026 15:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vsah+l2E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD3421F0092B;
	Thu, 10 Dec 2026 15:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915497;
	bh=gqtwztn9HBkZD03zRqxYqHWEXCQHlI24PXXunIfB4ac=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vsah+l2E6AqM/VkCDiUKDDeLJSp5MdEGww0KJCO0wyHN1so8G1CqJLURjnnXAVKxs
	 mc/vtHJwQa7xHytej21g/kHpn5WgJJvyJbEh/xGX7dNyZNCEePK358ZsHPFxiL96BZ
	 3ufeFB9IkD0/ChcAhDIOVdQCwSqRR8Y28R9boUL8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Teodorescu <fane@google.com>,
	Raghavendra Rao Ananta <rananta@google.com>,
	Damiano Melotti <melotti@google.com>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 053/502] KVM: arm64: vgic-its: Add signal checks in scan_its_table()
Date: Thu, 10 Dec 2026 14:33:21 +0100
Message-ID: <20261210134024.562637190@linuxfoundation.org>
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

From: Raghavendra Rao Ananta <rananta@google.com>

commit 0403edd7fc1c8d1263e179e85d0e987dcc838193 upstream.

During ITS table restore (KVM_DEV_ARM_ITS_RESTORE_TABLES), scan_its_table()
walks guest RAM to restore Device Table Entries (DTEs) and Interrupt
Translation Tables (ITTs) while holding kvm->lock, all vCPU mutexes,
kvm->arch.config_lock, and its->its_lock.

Because a guest can plant valid DTEs with num_eventid_bits = 16 (size = 15,
or 65,536 EventIDs per device) pointing to zeroed/sparse ITT memory
(!lpi_id), vgic_its_restore_ite() returns +1 for each unmapped entry. This
forces scan_its_table() to scan up to 65,536 entries per device (up to
4.30B reads for a 1-level flat table or 21.48B reads for a 2-level indirect
table).

Because scan_its_table() lacks signal checks, executing
KVM_DEV_ARM_ITS_RESTORE_TABLES monopolizes the host CPU in kernel
space for tens to hundreds of seconds.

Fix this by checking signal_pending(current) at the start of the
scan_its_table() loop to allow immediate cancellation (-EINTR) if a VMM
timeout or termination signal arrives.

Fixes: 920a7a8fa92a ("KVM: arm64: vgic-its: Add infrastructure for table lookup")
Reported-by: Stefan Teodorescu <fane@google.com>
Cc: stable@vger.kernel.org
Signed-off-by: Raghavendra Rao Ananta <rananta@google.com>
Signed-off-by: Damiano Melotti <melotti@google.com>
[maz: added cond_resched() for non PREEMPT_LAZY capable versions]
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/kvm/vgic/vgic-its.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-its.c
index 122e0da104a1c..62e2e33d87443 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -2263,6 +2263,9 @@ static int scan_its_table(struct vgic_its *its, gpa_t base, int size, u32 esz,
 		int next_offset;
 		size_t byte_offset;
 
+		if (signal_pending(current))
+			return -EINTR;
+
 		ret = kvm_read_guest_lock(kvm, gpa, entry, esz);
 		if (ret)
 			return ret;
@@ -2278,6 +2281,8 @@ static int scan_its_table(struct vgic_its *its, gpa_t base, int size, u32 esz,
 		id += next_offset;
 		gpa += byte_offset;
 		len -= byte_offset;
+
+		cond_resched();
 	}
 	return 1;
 }
-- 
2.53.0



