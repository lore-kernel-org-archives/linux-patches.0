Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916900;
	b=qte5oQOrcGGPlEslLE2AT2FsbBBKba6QNd9CpmbkbMdBIxMYlWpnTKMNX3FVjc1BreOj
	 aq/tzryfLCVK4EE3Bdw0Ed98Qk5zAE8fwEb4AULyQ6WpIf6wHn+5tAx5kxWrj/e9EYrCN
	 bSPty/2tMBMznGepyCyLdDYQZqxJioALLBPAqEGexBsi6LPd+2Cs8UQHhrl7X1Hnn0RCS
	 6ufZPr2XwC3T/+fckHo0HxqjWAVGCvUp4hgFLvET9YAYWP3jz0m4rBj8OCsX7dBmPW2lb
	 21Ys5r6IzMWeJhj1jTkJr+IMJu29g4kJA/a2vPcuWSBFixo6qOdF3KQlhYHgs3d3PzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916900;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s3SGIlb3sZiejVggkQ7+kNJOwwz6NFsk5aMtGs0gsz4=;
	b=ZLa9VLHj3gsWb2r7ObrtS6ugCdPzRuOF74fJi9grbYeFRhrzG5EYKntO87Y75nX+1B79
	 tb5ebF4rFJqp3byyPM0Sv2Gyb2jEV6s3VrkoEI2vCnMsKU5Ob55/VPUeYxYgeQ/LME0eT
	 sWLSeWOrwwvpl7ojetYgKiS7yFO4cpzNMSa8rakRhpJToDcCIHMFSFr2lg7Il/9ofqTZE
	 37SjYNrtx5+UHvfyO+IB64pjrRCc4ZOnf0wbxNXYVy0tmrL30taaBjM84n6X/e6smmlmK
	 twVXyls6JQPxhfHFq3E3hRLiZd10tzSAAJhsnJ29V5fPVSSIpZJVXyVSN1fE85EJ1hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qCTKwEk+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2733E606A68C;
	Thu, 10 Dec 2026 15:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qCTKwEk+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49A391F00A13;
	Thu, 10 Dec 2026 15:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916899;
	bh=s3SGIlb3sZiejVggkQ7+kNJOwwz6NFsk5aMtGs0gsz4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qCTKwEk+QKOyxVcM3MOIVxExAOheN1Qec0/x/y4i2EI/H8r7AfFuCLGAw0wzGLVHF
	 UtT9r3lvgjx4rCgeOBIYCxWp69k37bvH+rw8WGE8SY1mvS9N8DKRawn7e6ioeIF90y
	 9j73YDrmkz2qYolbpuBho4CxEgJCuT4vPSzOEjFs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Teodorescu <fane@google.com>,
	Raghavendra Rao Ananta <rananta@google.com>,
	Damiano Melotti <melotti@google.com>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 039/443] KVM: arm64: vgic-its: Add signal checks in scan_its_table()
Date: Thu, 10 Dec 2026 14:34:02 +0100
Message-ID: <20261210134020.857278594@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
index 3cefeb39debf5..cffcdb0e71972 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -2225,6 +2225,9 @@ static int scan_its_table(struct vgic_its *its, gpa_t base, int size, u32 esz,
 		int next_offset;
 		size_t byte_offset;
 
+		if (signal_pending(current))
+			return -EINTR;
+
 		ret = kvm_read_guest_lock(kvm, gpa, entry, esz);
 		if (ret)
 			return ret;
@@ -2240,6 +2243,8 @@ static int scan_its_table(struct vgic_its *its, gpa_t base, int size, u32 esz,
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



