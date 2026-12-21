Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869390;
	b=sMdwDhaFHdIcAjaNlLQwr98GCIT8NksoK8ei0mBq7s7630qv4zyL3XTcCcwS1er1NVV6
	 yKk/HelAX3Sb0JlVlI6HVkadIy32Vv/LJQm+O7AbXQ7iOlywx94e1tUa3lBXVY7yP/OOD
	 SkupDJYEHDsypHSvMwWjEALT8p+LRJ6sEJHr9tVy1jobj+FhCWpB5skY/Vrxrh/XJbgBT
	 nADCOSEW4KLpO72EQxyy279sctjf4S/4zGNwjTFef76rvZBLnCkQH+jDo+tRG398UMRUC
	 +NLI3eS/i+q9IbLKcTNvJ6XlRTmTAYfIKZuWZSSb9vad7j0SJAkfpcuF5g2yZOP5AYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869390;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pAstMwa5aIlPaQTBjxWH0nDOeH7BERpYEFaHlnrUtO4=;
	b=AWRGFzdKIhQikXTq1EQMjtjxVhGl6KV+FdL79vmZfA56OOtrhJFS9b1bk3yJEapuh5Pt
	 KvcBX2Z7nZJNton42G9xh7DbiJI699aO2fDPSqWqL1x0orLxG5J0Px0b6ViTNV+P3mF+O
	 mEMWDh/EOZuMgGiOykDtO+mLu7bGy8yJq8YTFG4mSKXXR+nND6UDvPQPxNHy9pY5+29im
	 5MXWJViBc2OMu1plIypMNPXk4iwztFQhJbKp3K4cu7eD4447oXJ4CFItt+wrs15Js+bkK
	 QRsdrpXlMU0XuUMYsR4ZTqsV2MThGT2Pg6xcI8gGANk6k2ZRMwPveAL+f4CoKF8p3LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YdYIn8EK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D999606A333;
	Mon, 21 Dec 2026 16:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YdYIn8EK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FDCB1F000D9;
	Mon, 21 Dec 2026 16:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869390;
	bh=pAstMwa5aIlPaQTBjxWH0nDOeH7BERpYEFaHlnrUtO4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YdYIn8EKn1H+oNAOeaL2OCEC6Onwrg+5mb4r7uUk5wCseaeSHsYLTqzx6Kjpce1rP
	 48vZ31SnyXuS9J/waDM8KEPV3+so4j48heHpkcl4lJ6ZYKGINnEt5NPvouaNY88AYW
	 7gXmpWONh7EJNmsHgUSYM+eR4xTLW92OP8fjgRhE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Asher Kariv <askariv@microsoft.com>,
	Mukesh R <mrathor@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Wei Liu <wei.liu@kernel.org>
Subject: [PATCH 6.18 018/336] PCI: hv: Hardwire PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN to 0
Date: Mon, 21 Dec 2026 16:49:19 +0100
Message-ID: <20261221155103.742976671@linuxfoundation.org>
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
@@ -1198,8 +1198,7 @@ static void _hv_pcifront_read_config(str
 		   PCI_CAPABILITY_LIST) {
 		/* ROM BARs are unimplemented */
 		*val = 0;
-	} else if ((where >= PCI_INTERRUPT_LINE && where + size <= PCI_INTERRUPT_PIN) ||
-		   (where >= PCI_INTERRUPT_PIN && where + size <= PCI_MIN_GNT)) {
+	} else if (where >= PCI_INTERRUPT_LINE && where + size <= PCI_MIN_GNT) {
 		/*
 		 * Interrupt Line and Interrupt PIN are hard-wired to zero
 		 * because this front-end only supports message-signaled
@@ -1241,6 +1240,14 @@ static void _hv_pcifront_read_config(str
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


