Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916894;
	b=v3cDPQ9k1f2XXURGthWqytskdgMv5g4mh6C43TENWH08eqlxhP16JrxD2nf1wRGRxW9b
	 WodnNk6fWo8YZh8/Y96LqwUFW3vslvhCTxwOJCtPK+qS0YF+TdRAxiYtwA3rKc1bqmz5l
	 EkF90XaO1VrNz6AnO6ID///4WUYPtXbaahvBA8hGxGIsXzQK/hvjL0xR+GxPI4HP2Q6+U
	 EPB+XZ1jGXcAqQ9bF3DN7NFj4mytPZzJAblNDS5PoNQ1mMUARw8PERSzOEfKxep+pdvJ3
	 TQ1hbOLBk3ri2YdC9N6F+uL9j49KdS17UNlZR1mQiBVn2jWfTbzLTrWQJuK9C2koOKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916894;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Qp1qypGdQpYswAC/S1UxDpyVBlDiLWOGe7bH8cJDJI=;
	b=gb5VYgViJa+2CW2KxWSqbrwJReOxjiE4qJoQPOpEQvOj6NT4LaEZhfYSbghL1MT5Xtnr
	 /D7sO4Gu+/ORa+wToriWm1PGRYASkfZBxsFCXBCsuEdQ/W4D88E/ui/CL7MZmnlm74THZ
	 w8y1CjDt6ERQFK/ffyypY44RqyDalOhZoHXGqWBt0dDqIDLiLRADNoTjlbytuyoVIiwOv
	 CqvIvWuDmhSvK0hTbUXAA2gRBW51fSBqr72TmysKdMqdT8oKeMqINx6xMbCk++gmV4MiW
	 ysx3Ek+0G+Tc3USiUyXjrbLbjVFNfakJoeKRGGOYGFlGnmqxbHQg+X8sf7sBe673UPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1cfcPn4H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E12606A31A;
	Thu, 10 Dec 2026 15:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1cfcPn4H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC26A1F0092B;
	Thu, 10 Dec 2026 15:34:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916894;
	bh=5Qp1qypGdQpYswAC/S1UxDpyVBlDiLWOGe7bH8cJDJI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1cfcPn4HJ6t3CDxN7CREwXUgjicVPTCnmD91QptiMMrhRJOpbMiq8jHIXRacl4JmW
	 f73eT1q9nv5c19fRTe/VZckzWXxo8TgBR0eHjQGZjHk+z9nkJKCBrwFZ+TU3qXU1fx
	 eALTAV7+PGod5pxzfAxj8Mh8VQvjaNP+B/bqj4K0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Teodorescu <fane@google.com>,
	Raghavendra Rao Ananta <rananta@google.com>,
	Damiano Melotti <melotti@google.com>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 037/443] KVM: arm64: vgic-its: Bound PINTID during ITE table restore
Date: Thu, 10 Dec 2026 14:34:00 +0100
Message-ID: <20261210134020.805426873@linuxfoundation.org>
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

commit 1e9b13ae786d3846a3722e88907e4f3b371c343f upstream.

During ITS table restore (KVM_DEV_ARM_ITS_RESTORE_TABLES), vgic_its_restore_ite()
validates only that the restored interrupt ID satisfies `lpi_id >= VGIC_MIN_LPI`
(8192) and fails to validate the upper bound against max_lpis_propbaser(propbaser).

Since the ITE PINTID field is 32-bit (bits 47:16), a guest can plant an
out-of-range LPI INTID in its own in-memory ITS tables prior to restore.
When direct MSI forwarding attaches (via kvm_vgic_v4_set_forwarding()), this
unchecked intid causes two severe consequences:

1. Out-of-Bounds Memory Write:
   In its_vlpi_map(), lpi_write_config() calculates the configuration byte
   target address as `page_address(map->vm->vprop_page) + hwirq - 8192`.
   Since vprop_page is a 64KB page-granular host allocation and hwirq is
   unbounded, this causes a 1-byte read-modify-write up to 4GB past the
   allocation into neighboring memory, with both the offset and written value
   controlled by the guest.

2. Hardware Command Queue Wedge (Host MSI/IRQ DoS):
   Immediately following the write, its_vlpi_map() issues a physical VMAPTI
   command with `virt_id = map->vintid`. Because virt_id exceeds the hardware's
   architected ID limits, the physical GICv4.1 ITS command queue halts on the
   malformed descriptor. The hardware read pointer becomes stuck, causing all
   subsequent ITS commands to time out and permanently breaking host-wide MSI
   handling until reboot:

     ITS cmd its_build_discard_cmd failed
     ITS queue timeout (24768 24481)
     ITS cmd its_build_mapd_cmd failed
     ITS queue timeout (24800 24481)
     ITS cmd its_build_vmapp_cmd failed

Fix this by validating the upper bound of lpi_id against max_lpis_propbaser()
in vgic_its_restore_ite(), mirroring the check in vgic_its_cmd_handle_mapi().

Fixes: eff484e0298d ("KVM: arm64: vgic-its: ITT save and restore")
Reported-by: Stefan Teodorescu <fane@google.com>
Cc: stable@vger.kernel.org
Signed-off-by: Raghavendra Rao Ananta <rananta@google.com>
Signed-off-by: Damiano Melotti <melotti@google.com>
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/kvm/vgic/vgic-its.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-its.c
index 5622c7edd172c..3cefeb39debf5 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -2300,7 +2300,8 @@ static int vgic_its_restore_ite(struct vgic_its *its, u32 event_id,
 	if (!lpi_id)
 		return 1; /* invalid entry, no choice but to scan next entry */
 
-	if (lpi_id < VGIC_MIN_LPI)
+	if (lpi_id < VGIC_MIN_LPI ||
+	    lpi_id >= max_lpis_propbaser(kvm->arch.vgic.propbaser))
 		return -EINVAL;
 
 	offset = val >> KVM_ITS_ITE_NEXT_SHIFT;
-- 
2.53.0



