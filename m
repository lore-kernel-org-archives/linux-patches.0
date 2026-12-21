Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869400;
	b=go3rSSnzVBo3bHdBZud0x9zzfWz/TZg3RtFXGnAD2PhWsVxrITJp0mrLFnMFFoar5Tcg
	 G33cnBjW2qSER4JOox/GCqN1WIh2rB4w8egYk3xoRm1LxfHVHQgCAFhX9m/PosGKhtl+x
	 gpMLr9cHVGLqO5W4yxNjzDoqvE+ABMZvCwxCT/Sc26gHO5pu8bVCpIKW3HsOIlQFqTVjO
	 waslh9goVK+jIZY9m97ZqQQpddR5PYG/uCQhy4g/65LeBWVwlJu6HUfoQQRLV3k9c4ovZ
	 ux0FoL3wXPJYqcWAz+mkFpRNgciHpakZi2utl5fAC1xWHqchvZ6iQrHOUe0QmfVcl4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869400;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iKTJUD4ZuO4Eux4qqbWkTMIbBeyU94dm6/cXHXKjmZA=;
	b=NdFKhmaKX612ZE3isRKcl1EH9QO6URCJ/JgoC9F3GtceW001rsrjjDK+u0shn/qQNBcT
	 7sfM+yHtcx+M0jSWAP7qY533WyIhxKsf/aoLqDSp4fwPt7rq3AryR2sjrm98xzrp5vRgE
	 c/G3Gy97BCMfSpSIvbdV30QdYwJyXw9eLL66eFoOjS4xtYHs9kncfitLvxkJUMvgAzy9m
	 qBcAGjn1HcF79qoez8EoamUP9TZGyZNTytsfFF2y1aUK/NGL2nJjCdsQHJ9zUOzpfSvuJ
	 COTalN/3GHvO9h2VzWad7lyaxnVhnZAxZEZtdKwC5kUMyhuQGPrs6MbE7qAGBR74PFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mvBrh6ll;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA56606A333;
	Mon, 21 Dec 2026 16:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mvBrh6ll
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C561A1F000D9;
	Mon, 21 Dec 2026 16:09:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869400;
	bh=iKTJUD4ZuO4Eux4qqbWkTMIbBeyU94dm6/cXHXKjmZA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mvBrh6llXRNcgE4Rtu+MxqscZz45HKwX4amkgiIuZ+udu+9HakTJ+NfOwtJ01hM47
	 BsA0y07DT8k9mvEpxxJkT+L8LMBEeQ0sFqlLG+hhQdsiepefREQuE5oc8ZxKXbPPqc
	 yYi3clWTkEmhMowZyuNnc/Up4jjFWfoKniE/OP6Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Kelley <mhklinux@outlook.com>,
	Nam Cao <namcao@linutronix.de>,
	Naman Jain <namjain@linux.microsoft.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Wei Liu <wei.liu@kernel.org>
Subject: [PATCH 6.18 021/336] x86/hyperv: Set irq_retrigger for root partition PCI/MSI irqchip
Date: Mon, 21 Dec 2026 16:49:22 +0100
Message-ID: <20261221155103.813907516@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Naman Jain <namjain@linux.microsoft.com>

commit a2288c27550f4e163ac34ea55c95709d97cb6f5f upstream.

The Hyper-V root partition vPCI MSI irqchip lost its irq_retrigger()
callback when it was converted to msi_create_parent_irq_domain(). The
callback was present on the original irqchip and was dropped during that
conversion.

On CPU hot-unplug fixup_irqs() migrates the interrupts which are affine to
the outgoing CPU to a new target. If an interrupt still has its pending bit
set in the outgoing CPU's IRR at that point, fixup_irqs() resends it on the
new target through the irqchip's irq_retrigger() callback. As the root
partition PCI/MSI chip no longer provides that callback, the pending
interrupt is silently dropped, which can result in lost interrupts, stalls
and "No irq handler for vector" messages during CPU hotplug.

Restore irq_chip_retrigger_hierarchy() as the irq_retrigger() callback for
the root partition PCI/MSI irqchip, so that a pending interrupt is resent
on its new target CPU via the parent x86 vector domain.

Fixes: 4691db0704ac ("x86/hyperv: Switch to msi_create_parent_irq_domain()")
Cc: stable@vger.kernel.org
Reviewed-by: Michael Kelley <mhklinux@outlook.com>
Reviewed-by: Nam Cao <namcao@linutronix.de>
Signed-off-by: Naman Jain <namjain@linux.microsoft.com>
Reviewed-by: Thomas Gleixner <tglx@kernel.org>
Signed-off-by: Wei Liu <wei.liu@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/x86/hyperv/irqdomain.c |    1 +
 1 file changed, 1 insertion(+)

--- a/arch/x86/hyperv/irqdomain.c
+++ b/arch/x86/hyperv/irqdomain.c
@@ -310,6 +310,7 @@ static bool hv_init_dev_msi_info(struct
 		return false;
 
 	chip->flags |= IRQCHIP_SKIP_SET_WAKE | IRQCHIP_MOVE_DEFERRED;
+	chip->irq_retrigger = irq_chip_retrigger_hierarchy;
 
 	info->ops->msi_prepare = pci_msi_prepare;
 


