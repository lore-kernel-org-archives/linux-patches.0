Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910288;
	b=AZZh2GimYbfyKLGbSr/PiJXXGqMcB0v6rIt4ou24UIZrcNzenqvkL8OQLBsLotFLW0ZN
	 jurAO1Nm6690LTq8sVbbjlankqgBfMJqSS4K2tynrlAUI8rRVCCSdGPuuHtsc/yE5kouU
	 S8Vn0Kcr/3jTdAEsM1/vbEGSwXYK9bfB2FEbKR8DlcS8Q1IQytyb+ApvcZc4dFfvgmVH6
	 ijTdF0VLwPCugGSlMBGR/vTj2y1/4wz1xCPtnwOD+OHzlpXIt2Bykmhr5gMf/mhhWvdr6
	 2LJqIDRH/UbZvjkG8kbnHT1o3JNWro2hnjimorUGTTHXB2Aov4e5H0Gu2rpATeWawDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910288;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K5kuc16OkhI2pJjWORXxL5+nz57PeG/GFhctTbsuMw8=;
	b=2AL3tRBPdckVznIJ1K1EGJPfmOLVgxlmp0J5w8VJBtlY8iLNmiMzhv45q0+D2xu0d/TX
	 YgU80q5+FUvHkua+XVV72hsRDI0MzUiIyJVKaPsEKkyakc5qUnxgNQBUwL4bOVJIFSQ1w
	 w4U2I9u6VlTnplXLPxFKKGllEjiJZY7yX9haTUSfJtuVWtM+KXuNBdbCJZEjAL7FPW/bN
	 hWlMmtzQ1sxigQ+7wPNJD4s3YwADDD4kL1Bkyi/P+/l03sztXBmlQjVHpo5Ro6qXU617+
	 f+VioQ91nXZQyd1VhdU9rfDrlHvWptIsoiXjUoZQuT20h9mzPuXdU4PvM4jcnVbuwcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aSngiXeB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50772606A31A;
	Thu, 10 Dec 2026 13:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aSngiXeB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5087D1F00936;
	Thu, 10 Dec 2026 13:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910287;
	bh=K5kuc16OkhI2pJjWORXxL5+nz57PeG/GFhctTbsuMw8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aSngiXeB4vyAEl3bSjW2pK6kVtQdgZ1GeqQY1rfKU4Ekir2aPUy8Tz3SV/38lavPE
	 m6f6N0ADQUtaqqv8d9JTBMxQzm+dgmX+2/ijLlm0neI4CoDRsSM5C8duynfOpzOJ21
	 k0ndu7wnCQHqEqo9+siHnOhfop9IAdvXO+pk4JTM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Mario Limonciello <mario.limonciello@amd.com>
Subject: [PATCH 7.3 059/509] PCI: Cache bridge firmware secondary bus number
Date: Thu, 10 Dec 2026 14:33:26 +0100
Message-ID: <20261210134024.884456947@linuxfoundation.org>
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

From: Mario Limonciello <mario.limonciello@amd.com>

commit c5f687cb477cb7c541d2421592470392874c14be upstream.

Drivers such as amdgpu and radeon need the bus number firmware assigned
to a device to match it against firmware tables like VFCT. The PCI core
may renumber buses (e.g. with pci=realloc), after which the runtime
number no longer reflects what firmware programmed.

Record the bridge's secondary bus number in its struct pci_dev when
pci_read_bridge_windows() reads the bus number register. This happens
once, when the bridge is first enumerated and before any renumbering,
so the value is what firmware left at FW/OS handoff. Devices behind the
bridge can then retrieve their firmware bus number via their upstream
bridge.

Fixes: 11c141672045 ("drm/amdgpu: Fix VFCT bus number matching with soft filter")
Fixes: 4059e2f02c8a ("drm/radeon: Fix VFCT bus number matching with soft filter")
Acked-by: Alex Deucher <alexander.deucher@amd.com>
Acked-by: Bjorn Helgaas <bhelgaas@google.com>
Link: https://patch.msgid.link/20261119-vfct-regression-v8-v8-1-12463194e457@amd.com
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 03b711fae4ea6071baf96506f56f78c98fbc045d)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pci/probe.c |    1 +
 include/linux/pci.h |    2 ++
 2 files changed, 3 insertions(+)

--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -513,6 +513,7 @@ static void pci_read_bridge_windows(stru
 	res.flags = IORESOURCE_BUS;
 	res.start = FIELD_GET(PCI_SECONDARY_BUS_MASK, buses);
 	res.end = FIELD_GET(PCI_SUBORDINATE_BUS_MASK, buses);
+	bridge->fw_sec_busnr = res.start;
 	pci_info(bridge, "PCI bridge to %pR%s\n", &res,
 		 bridge->transparent ? " (subtractive decode)" : "");
 
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -363,6 +363,8 @@ struct pci_dev {
 	struct pci_slot	*slot;		/* Physical slot this device is in */
 
 	unsigned int	devfn;		/* Encoded device & function index */
+	/* Bridge secondary bus number at FW/OS handoff */
+	unsigned char	fw_sec_busnr;
 	unsigned short	vendor;
 	unsigned short	device;
 	unsigned short	subsystem_vendor;


