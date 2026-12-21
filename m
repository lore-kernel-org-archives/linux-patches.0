Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868496;
	b=G1+Nz20us8NQKf71OWz4ixf3bcc41fZa2RqpZOW+0Nsrm3bhZ7FtFtvyrUl4YsPwzWW2
	 nuq7u7AAHntzIyfKd1ZJnS/VoPQP3HoLLWN0KHI/ZQac+ovXkD/3tvuoHiPHX0s16JiZ4
	 jqCKeXlBzBlZxB7e4FjYAMgLfLJFqfvWivXerDCOlts1gHNrRixCGJDj8b6VTg2VYk64d
	 tT4jvjlUL+omy03hV3LsdOr0IXD/koruueIa9theo4JEaRkthK8mmCcaqQwEg/7Yr6HNZ
	 CtT8wm2qppSLLr+cy0lTGk0UqEZVV/pgV3+3zsfGxE2FpTTg75ACiJ9lOE4bmYRQ2IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8k1inzWeS017VeNBu3nDhnccW64t/wTO30dEKbV/hp8=;
	b=0MDADSpMn02WZwrfcABrjYQyJ6A1knoh7G8uGqZbt7Z1uuG1EGMgYBaIN3AugBpi9D8U
	 n36gMrpMz3WBx26KZuqdepwFbj9DP/t32sn7f6+fVeF2cqdEIz3CXvzT1l/HGPDQRNnXI
	 B4HLebTacDvnizj86XMTRPUZmK0uap7v1CmD0O89vXIQJnan6ft+tGFSFOBe0Vu4Ypp/Q
	 EZZXzaZGw22mtuEEWhfNHJDiT2zhQTYoielO7qM4fkZ3DIjM4if5t/gFJQsBd9vc0Jtng
	 nqpw+rpBP0Lt+7NdqZcRx1cI/p5la5Wt4XUcknQF6Hyqg+SMM7Bx8nwUqO/39jup3Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EmGH+e+j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F06606A31A;
	Mon, 21 Dec 2026 15:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EmGH+e+j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84A4B1F000D9;
	Mon, 21 Dec 2026 15:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868496;
	bh=8k1inzWeS017VeNBu3nDhnccW64t/wTO30dEKbV/hp8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EmGH+e+j0GwI1E6T2UaFE77uM91Hb3nt8VNI1ET+XJGRhj/rsqKC9xCRES6BWbrni
	 N6020FBS2ZJV7Pr+g55q95NdWJDm/4E3w4HoEpfiy9+AZgGKx0oCQldECN301nUUYR
	 E3o+QF2KOjLrG4vusVv9oNHybb7NiSSc6pnRoTNI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Asher Kariv <askariv@microsoft.com>,
	Mukesh R <mrathor@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Wei Liu <wei.liu@kernel.org>
Subject: [PATCH 7.3 020/359] PCI: hv: Hardwire PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN to 0
Date: Mon, 21 Dec 2026 16:48:40 +0100
Message-ID: <20261221155106.477618674@linuxfoundation.org>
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

From: Hamza Mahfooz <hamza@kernel.org>

commit 93a045ac0282ae8ad66f6d8c17858cc489bea762 upstream.

Hyper-V Discrete Device Assignment (DDA) does not support legacy (INTx)
interrupts.

The current code recognizes PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN
reads and forces a zero value, but only for 8 bit reads. If a 16 or 32
bit read overlaps these fields, they may be returned as a non-zero
value. Fix this by recognizing such overlap, and forcing the
PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN bytes to zero while retaining
the adjacent bytes returned by the host/HW.

Cc: stable@vger.kernel.org
Fixes: 4daace0d8ce8 ("PCI: hv: Add paravirtual PCI front-end for Microsoft Hyper-V VMs")
Co-developed-by: Asher Kariv <askariv@microsoft.com>
Signed-off-by: Asher Kariv <askariv@microsoft.com>
Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
Signed-off-by: Hamza Mahfooz <hamza@kernel.org>
Signed-off-by: Wei Liu <wei.liu@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pci/controller/pci-hyperv.c |   11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

--- a/drivers/pci/controller/pci-hyperv.c
+++ b/drivers/pci/controller/pci-hyperv.c
@@ -1216,8 +1216,7 @@ static void _hv_pcifront_read_config(str
 		   PCI_CAPABILITY_LIST) {
 		/* ROM BARs are unimplemented */
 		*val = 0;
-	} else if ((where >= PCI_INTERRUPT_LINE && where + size <= PCI_INTERRUPT_PIN) ||
-		   (where >= PCI_INTERRUPT_PIN && where + size <= PCI_MIN_GNT)) {
+	} else if (where >= PCI_INTERRUPT_LINE && where + size <= PCI_MIN_GNT) {
 		/*
 		 * Interrupt Line and Interrupt PIN are hard-wired to zero
 		 * because this front-end only supports message-signaled
@@ -1259,6 +1258,14 @@ static void _hv_pcifront_read_config(str
 			mb();
 		}
 		spin_unlock_irqrestore(&hbus->config_lock, flags);
+
+		/*
+		 * Make sure PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN are
+		 * hard-wired to 0, since they may be included in a 32 bit
+		 * read, which is skipped by the above emulation.
+		 */
+		if (where == PCI_INTERRUPT_LINE)
+			*val &= ~0xffff;
 	} else {
 		dev_err(dev, "Attempt to read beyond a function's config space.\n");
 	}


