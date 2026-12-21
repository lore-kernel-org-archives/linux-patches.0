Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868648;
	b=q8FWmini/lNEZ++8dzhDioPbpxJTqDuNdMbf6I2cHzS3vAN4vvvI2MUfKEsg5taDGxWH
	 AZnDyZv6Up6f4vgrcWggI9MihvPqVGLlFa55VxRH5tSei30BHIpUHqryZ32OYbfEXKDmC
	 uiTmg/DR/3GCbh0vE+FWMOEAQqOl8NJj+OVDF7H4lADsTHkIccqa+Li9n7OD9RNAve4RR
	 1/mgBLC9S/3KEpTLqiZY12T5MeoJMLey/o0wtUoPZTHrs3nfh0VnZP2ryLNpd+EQeq2tZ
	 G+nQtcrwNgvZ9DKKpioLxGexS+ou39LTQLkC7JXd+ifjRjUfekO6Ye9LBGmTftWwxhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868648;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3TdTivCSy6AfMov2cDooy3/DQp7adfHnqUiPZVl8RK4=;
	b=fQPqnGULF1xJADb3WW6QmCBkrmXBXzB1Tee1crkJwqDI6AbHCXBCrn4uK22spMNyA2MZ
	 wEdQAv+OQkweEqnlHNrPbFs5bkLDgUc5hUQnW6RxIJ2cyVPDHYe0A4BkxEk784ET8BKEt
	 ALjd8bETEmMlb0pReC7Ebcmi13Rfh/HVN6eaE6ESDGQYvWGBQ5YD4vR3Afjd+DG3Y+Hjb
	 sgGYVNyABZCJegCz6UslvUkUhHB39UB0mtE8rhW7J+bwCWrakCBbP6/c1YflZlQsc/X7V
	 PYLF9EUP2uKyACXV9CcPRqLHeGwV8eXvNp/x4sbNcWAV0np+/69aLk7UlJU8I0yfakg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=edLDAcge;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99E4606A31A;
	Mon, 21 Dec 2026 15:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=edLDAcge
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 370E11F000D9;
	Mon, 21 Dec 2026 15:57:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868648;
	bh=3TdTivCSy6AfMov2cDooy3/DQp7adfHnqUiPZVl8RK4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=edLDAcgeyFYkBNfx+KGRkkbj3WQ3rgVKXtWa7NxLS7+6XZ4S4x/KGpxJR50JPtLt/
	 Y+hiZb9+yvhlJn8ZP2Jaqupfz2N4bwdRHnOrH483nW2sBrncurLAhWC6JxNqtB5Uu9
	 xQjA+TYfxWdcWFCHiLNBLyiYShTlhcOiGHBXt/I8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Kelley <mhklinux@outlook.com>,
	Nam Cao <namcao@linutronix.de>,
	Naman Jain <namjain@linux.microsoft.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Wei Liu <wei.liu@kernel.org>
Subject: [PATCH 7.3 026/359] x86/hyperv: Set irq_retrigger for root partition PCI/MSI irqchip
Date: Mon, 21 Dec 2026 16:48:46 +0100
Message-ID: <20261221155106.618302016@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
@@ -316,6 +316,7 @@ static bool hv_init_dev_msi_info(struct
 		return false;
 
 	chip->flags |= IRQCHIP_SKIP_SET_WAKE | IRQCHIP_MOVE_DEFERRED;
+	chip->irq_retrigger = irq_chip_retrigger_hierarchy;
 
 	info->ops->msi_prepare = pci_msi_prepare;
 


