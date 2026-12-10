Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910237;
	b=LsZrQJY+jso4CmHPGGcVbT3sK8Oj/rj8AYHwW6W3rRP3hYaKD9ji9S5xiucXt5WtPCVU
	 eA/4KhdsP1ET3RKyw5OdUYkv006xW6Cl9OQRW+E7W7cMdbdKE3WY5+t+ihJ45zVecKks/
	 CXMsmdlltcrrnd3bPYijh7EVCdexQgkWdsymFjfd25wMNez/LB4NPTzL+Zvob7N6SRE/X
	 GMQildbxGFZYeoFsdf3PsxpgXyQmj6E5n25jWf9NlC85DNHYVlhajJL+R2ZEMAqehf9Kn
	 sk5N9cf4Y3Mnnxx3UA93RLHHGWCdXnRtjwvlk+4ZH21MFyQVecb7bsyas+k5vSGxi8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910237;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hho/X+uZvDl/HRIJ4b3GgTngvvQPIaCTGYk3K7+Zg0c=;
	b=VEqm3Jf0quhYE6Eh7x7n8USsGurGn+IB41+p+O4b03qdv1XWAFmLZM35UB6Qom7aEQ+1
	 8he83jsZzPyCYIHWpFnqnR3Izqjk74t3MSWABy+7hqlwSp5UsnxjkF0kKv+mt8Lze46Ez
	 nM5RLwbs/3CTSo8qoLxrPqtvAWaY3K9bTbJk2N9EIX96uhoiYxIH0SqLmzkAGQNg0uzjn
	 /FOocHcDYKb3i1+nN1t52ShdTiPrT7fcbeLRZmOJ2uSw4+KpYChtr/+5VVpQvJ5wJjGbO
	 YIrB57WA1wOOl+Aw2StndAH8DsEynEoLzUWraHN4Jl9MJfmK7oW5YwlLQpOFXZEnjgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Cw7tXsSt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2FE606A31A;
	Thu, 10 Dec 2026 13:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Cw7tXsSt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFAE01F00936;
	Thu, 10 Dec 2026 13:43:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910237;
	bh=Hho/X+uZvDl/HRIJ4b3GgTngvvQPIaCTGYk3K7+Zg0c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cw7tXsStI1bqTPiSMkO7SAhvlAmDxpgOgEy9//wNcm7DmGvXMdZ32SUEf0HNkjVQI
	 ZhDSLgbk9XvaJO10LSgahhrLqvNWZRp6y6S0XYpwqgr9TQ2yLnVFWGse1iXPjE7sw5
	 OtGjM2EXx4hpuewvEst5tt2fLjPYwCJqhsmgpV14=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Teodorescu <fane@google.com>,
	Raghavendra Rao Ananta <rananta@google.com>,
	Damiano Melotti <melotti@google.com>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 042/509] KVM: arm64: vgic-its: Add signal checks in scan_its_table()
Date: Thu, 10 Dec 2026 14:33:09 +0100
Message-ID: <20261210134024.397568945@linuxfoundation.org>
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
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/kvm/vgic/vgic-its.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-its.c
index a88b924a8541a..547235b91b144 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -2135,6 +2135,9 @@ static int scan_its_table(struct vgic_its *its, gpa_t base, int size, u32 esz,
 		int next_offset;
 		size_t byte_offset;
 
+		if (signal_pending(current))
+			return -EINTR;
+
 		ret = kvm_read_guest_lock(kvm, gpa, entry, esz);
 		if (ret)
 			return ret;
-- 
2.53.0



