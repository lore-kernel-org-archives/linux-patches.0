Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433376;
	b=UR3AieQGhljSdbJklDGqOPyQ/vymsZgzSZHWrGS1AP0kpOrZdAy3AnKvAeSzgFKVg/iK
	 Dk64Ovjo7fWzEE542jNgWlEqVfgzMBPHth4iRmn/xL1/cc9FY7FSWqtw19Qga64ki0Ldd
	 zEAWEErkC3DkFuhzFPChuU8qkDYzDCJKcdvwQObLR4x07NTyj6lzUMRvy/Ma/LLBcWEcj
	 Y97F/mdYTZ1th6SQ7RlwjxY6TbYshOi04e5/xggjXjhKGhqboX0WRioFODJkfh+Fz6weS
	 plFpXrAdYKg4PNknw/TQcTYqvEiKT1lDLWBVA0lYuxLUun+OPHb0t+F7bby9K73C45g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433376;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V7DbDHP4cYqA58XMou+2MxADLEkVcE8rw5JTfbqMbo0=;
	b=QK4nsgqaMhddpOV8lE0uOeQ3J5z0zQmiX3B0uU5aO6RrP9D2+xtG5pRM7fo4IALSo333
	 WmWHKLeD6Vz3zdJFd3CO1dRrh/8GKMA1Bza44h4Hvk+kSOLZPitu2JGTL3H8XqZggkI2Z
	 96LVtZTY0ZeuY/dg5e/yzBocRJut5RiuBGgeRuYdwPMP+Zl0t+urqVC9iFDM0++oUB7G8
	 bcgn7y21zlJ2qByLaWm2vF756bqv39ZiY364ghRWB4nnGcLO7rRNyWcLLPLAV13XpwrGw
	 sNHsIVE8UUrCSghp/+sBJWWv1lmT+qHSn3a7MePKkm/B9JtDHsW3dgFvoyS9Gk5qq7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g52bGC6Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F998606A31D;
	Wed, 16 Dec 2026 15:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g52bGC6Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9343E1F00936;
	Wed, 16 Dec 2026 15:02:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433376;
	bh=V7DbDHP4cYqA58XMou+2MxADLEkVcE8rw5JTfbqMbo0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g52bGC6Q3QkIirW097cHZPDhDOSWswJGxSJerPh+F2QCRl7BwKaFnfQLIoTYbJNGe
	 9zJ55hKQs0SpgVY62jeXlJ5MSAoqv84UJY4QOFNQKIufLOzQkG+fTk8ee2Q4sGv7JV
	 +0VWW/rscvfo+rewvq8lJZJe6ZAsPEOk/VclYDAY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sun Yuechi <sunyuechi@iscas.ac.cn>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0182/1124] PCI: Ignore Immediate Readiness on Samsung PM9D3a NVMe
Date: Wed, 16 Dec 2026 15:38:43 +0100
Message-ID: <20261216145347.113139314@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Sun Yuechi <sunyuechi@iscas.ac.cn>

[ Upstream commit 996a59519af2ef3d8f47479685616bb2278c6cfa ]

The Samsung PM9D3a [144d:a80e] (MZWL63T8HFLT-00B07, firmware LDD5702Q)
advertises Immediate Readiness, so pcie_flr() doesn't wait after FLR, but
the drive returns ~0 for up to 6 ms.  The config restore runs about 1 ms
after the FLR, so the BARs and Command register are lost and neither
vfio-pci nor a rebound nvme driver can reach the device:

  pci 0008:01:00.0: reset via flr
  pci 0008:01:00.0: restore config 0x10: 0xffffffff -> 0x10010004
  nvme 0008:01:00.0: error -ENODEV: probe failed

Ignore Immediate Readiness on this device too, so pcie_flr() waits.

Fixes: 10baa9b4df40 ("PCI: Drop unnecessary retries when restoring BARs")
Signed-off-by: Sun Yuechi <sunyuechi@iscas.ac.cn>
Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
Link: https://patch.msgid.link/20261022055814.2566044-1-sunyuechi@iscas.ac.cn
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pci/quirks.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 50fcb66753571..96552a5c9d7bb 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -5669,6 +5669,7 @@ static void quirk_no_imm_ready(struct pci_dev *dev)
 }
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_SAMSUNG, 0xa80c, quirk_no_imm_ready);
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_SAMSUNG, 0xa80d, quirk_no_imm_ready);
+DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_SAMSUNG, 0xa80e, quirk_no_imm_ready);
 
 static void quirk_no_ext_tags(struct pci_dev *pdev)
 {
-- 
2.53.0



