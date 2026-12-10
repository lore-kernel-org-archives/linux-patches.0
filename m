Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911641;
	b=JD9RjBGQrH5Y/EOiqoOe34evVGPWt53Zb/zJg4uWis4uiUdJCDBjpMqd0BtNTdmhfBHB
	 JKOZlHhEJW5ymRpRJYf7laUjc/+FV2P6XYLm46VduDvyV9khVuGXv1YpXtitNz3rbLOXE
	 j3ecKdEef3+GcX80MbxBKEZoAVUKSqhOO/lHQhUkXpAPTwOlR/D3+W/O1wWZx8kCbxGkd
	 z4G75YOCiiSGN/zaONvdiS8YLuubLCj95vwPbyJYfsomCB+Bb9iJutZ6fTqZ7CpifXBoh
	 fwvVxL/f+KUB1KcCkrBQDTtQGq4FV39oYieBg5jocBKRiFTTFG3rZS6MPZMxjcpf0rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911641;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=78twuUAWv7e4rBini7vHahf2wewm6sG3l+3PKqUqtIQ=;
	b=YVQq1gKueYKdgoJOSZYAVe7oO0eAy512k2y3iVcKK7Z4bX4zF+uKguwUko//fGjeupZL
	 TykZKyM+HOnDQIor8+EbY7dyMYZgS4+da7uZIFkyto3PadvAndopoqsmmtyZolNa5kPnx
	 GQenUtl7cGgtm67EY79hMZSRXXFFLqCXPBgxr/Z1dw/0/Vh0n93oyMHvg5Shwnn6xSYWM
	 YJoVLX8a93vH5Fy7rsAiaKZir8URRPwdGwftIAqiK3rXJMTkkT3nJ09nVLWz3ImzXc0r0
	 E8Yvno0XD4GAcRniS7dCMBPkaRyMVKyotLynAjp9L2Br4bWsYEFxRK3JhtSc0Sw0zLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JzCHMqBH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 485A2606A31A;
	Thu, 10 Dec 2026 14:07:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JzCHMqBH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C2411F0092B;
	Thu, 10 Dec 2026 14:07:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911641;
	bh=78twuUAWv7e4rBini7vHahf2wewm6sG3l+3PKqUqtIQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JzCHMqBHyXiudJwZFKTj7i/oZCs6JBnbKgYHrwTL0/K0DFlyS7Edq2qN8Y5WzdblB
	 JBJTsp17VqJJ1HTTPsA6/tA/H4fNj3RSIRdbPkD8EK+4Akv3L9DnFZecaMJZ1hXxth
	 nDCoLKv64B7q++72AYnrJC3uhSMTcEiA4j/kgSXo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Teodorescu <fane@google.com>,
	Raghavendra Rao Ananta <rananta@google.com>,
	Damiano Melotti <melotti@google.com>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 032/588] KVM: arm64: vgic-its: Add signal checks in scan_its_table()
Date: Thu, 10 Dec 2026 14:31:44 +0100
Message-ID: <20261210134032.831378884@linuxfoundation.org>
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
index 451acdc0b356d..abf4568bff4e6 100644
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



