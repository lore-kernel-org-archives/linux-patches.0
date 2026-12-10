Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913971;
	b=O8gxJbxnKKRLFyIDDYgTl+q4T+2Jiq0z5xO41oStmWO/WrY6rDM0GnucIIM4hsIfePk+
	 k1/hZqKgqM2hwMD9OMIe5PH12Y0An5INoPumtZLBs6lMMAR+RsCmiWkmVhmkJlo6rfT9o
	 U8Ug43aYJO7Ay+HJSQnA2kUfgLWNyO04NzKzHcFp5ZVp1v+GWyUqCPOsxYxPNML/T2HQU
	 0ekSeOdBsMN6acW0fr23O36AqvG+AJz7R+51JQ2pc5TfXjsHD9Batk7QyqlYayBiJTjXv
	 /qPhUuZmDvvstfxtxMehQcIX2ky09JFfaXAswSxP80s94KvbtTDhHXS69DjOSOKgXSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913971;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tLiFvnTTEX/j1ksrVCzuBjC3E9IZMJzZatZFrpSdDLA=;
	b=mqtTeM2pPYB0KnkoKQhBzPmBCxnrlEBnrckJ9NeMdhXXGgEwBalzBT6pIDAH+E/Xt0hz
	 jNO+YZykDwemAxXv7kuUls5HEaOFEX4BxKTIaLnVZ24Wo/uXBxsThZepPZwu7eX5dpqEt
	 QT938MSk9crKYLdp9Hfq6M1rKC1bQY2Dd2ZWXqA0FBpZlGehcuv/jkmny0opnToP6rk0U
	 4z6GFw59lhOqO2JMT2te/Zue77PLeNcersm7ViUmgw441qIBJySMOdq0E905HnpE9yJP0
	 NAVj+JWgAkcsH9oGMMh+Z87nsgVK1aTCBFTvSmW3Ai/8H970wtu9EGB+7Rojdgc7k1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uahxG5zO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 660FF606A335;
	Thu, 10 Dec 2026 14:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uahxG5zO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DF9F1F0092B;
	Thu, 10 Dec 2026 14:46:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913971;
	bh=tLiFvnTTEX/j1ksrVCzuBjC3E9IZMJzZatZFrpSdDLA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uahxG5zOBqSJfr/nvRW5kvjI85EFCaiVuppXW0l+nIJPI3xMO2hKStZJ5V6ppC7yJ
	 xibZlLTHE6b7vIq6n7SiwaPi94l2LTl3TYSywmq0QYftMsUIqd4kkPFL+AJAWkH9HB
	 PU561X5UfLsFh58ZRQYpxBW+sez01DxG82tLdF5g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Teodorescu <fane@google.com>,
	Raghavendra Rao Ananta <rananta@google.com>,
	Damiano Melotti <melotti@google.com>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 063/592] KVM: arm64: vgic-its: Bound PINTID during ITE table restore
Date: Thu, 10 Dec 2026 14:32:14 +0100
Message-ID: <20261210134033.977939408@linuxfoundation.org>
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
index b4bf9dc811e2f..3a4487d3da32f 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -2232,7 +2232,8 @@ static int vgic_its_restore_ite(struct vgic_its *its, u32 event_id,
 	if (!lpi_id)
 		return 1; /* invalid entry, no choice but to scan next entry */
 
-	if (lpi_id < VGIC_MIN_LPI)
+	if (lpi_id < VGIC_MIN_LPI ||
+	    lpi_id >= max_lpis_propbaser(kvm->arch.vgic.propbaser))
 		return -EINVAL;
 
 	offset = val >> KVM_ITS_ITE_NEXT_SHIFT;
-- 
2.53.0



