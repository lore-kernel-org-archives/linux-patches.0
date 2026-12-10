Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913866;
	b=Zg7wdN6iNl6VKelycD+H5BlNPqPSF489Ck8ehTrrhclpQOsbB87hl8vsMUE12q1bEWuy
	 T5PC1zRZd0KY6RRyJ1miqbY7MnIs9WfS4efj0rpeYJku13QaMFLBva8+V/rwN35FjH1Up
	 Np3Kw6PXyrUs6MytAbVdlWXz+tT+nzGgw8KVe6xj1lpeTiKdzmNCm9dB97AjcqScmjlcn
	 RN7ZpFcl7T+gqtkjvzTqb5DJEFuqs7GvKM34+nfbKysVZkDhVBnOoA0veTEgIwE9zU90h
	 gVJ4htI+lYLZJwxSXB5Sag1IlD9lvRVZsaAPdaGKploI/2qs+B4fPgsUCcmCBDbV+6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913866;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HJfhUwVU5QoW08D9WfW6eS7hevTVAmP+igRazXx5QqM=;
	b=YAbVrLu7BDcDDdufbzWSVzvh1l5FP89MZtiJLdmlA2nWaW8Wbi7NcbGBkXQSdOUvted2
	 xrYQXGZG6RGUMyyI/XxgdtMYlBkLXLsPzzbY9e4JA5ODEAfAJrOVVo0xjl2zqlL7mHCVE
	 w0yg0jad9WVxENzp6k3aIw1eVud86Es5errknI2C06CJVxixg9s5erHIkUHo2mEr2M0Hq
	 p2qdaKGyQ/BR7CBesiamZCtoQzCkrdErodNw3mQD2xCLsxVH6Kr6JqLJKzHpQz0De0mPY
	 7KKLOdTu954hqkJjapUtzzQK6IuHsh8fBiBUJJykgMBV/c6S+gjMYYNXqr7OrPu06IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="w6hgO/Ae";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E83606A31A;
	Thu, 10 Dec 2026 14:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w6hgO/Ae
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E93501F0092B;
	Thu, 10 Dec 2026 14:44:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913866;
	bh=HJfhUwVU5QoW08D9WfW6eS7hevTVAmP+igRazXx5QqM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=w6hgO/Ae0TTIabmTQSFxxh0BXA9K9N8XJLfT8RfsvCLBl+zDGF5+jnbWw2mEfko3r
	 sIX3kaM6HUFGoUtMI255KHO2ZAHLNgUbhHImifMjZcko0EKIZ5XUisRm41avwu6a3S
	 3xXuPqkU7zd2KWRLzt7XrsHpiUDjCgcX9RhklM1c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Teodorescu <fane@google.com>,
	Raghavendra Rao Ananta <rananta@google.com>,
	Damiano Melotti <melotti@google.com>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 065/592] KVM: arm64: vgic-its: Add signal checks in scan_its_table()
Date: Thu, 10 Dec 2026 14:32:16 +0100
Message-ID: <20261210134034.036557367@linuxfoundation.org>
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
index 3a4487d3da32f..00eb391c34729 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -2155,6 +2155,9 @@ static int scan_its_table(struct vgic_its *its, gpa_t base, int size, u32 esz,
 		int next_offset;
 		size_t byte_offset;
 
+		if (signal_pending(current))
+			return -EINTR;
+
 		ret = kvm_read_guest_lock(kvm, gpa, entry, esz);
 		if (ret)
 			return ret;
@@ -2170,6 +2173,8 @@ static int scan_its_table(struct vgic_its *its, gpa_t base, int size, u32 esz,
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



