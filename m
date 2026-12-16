Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445104;
	b=OPKld0pbfQagmlt6xBILYisff6E5kqGDRU9L+2GPCjlssQQ2Vfjzb9M/J5OdMPQbJ0/y
	 V28aa++H+IRkVZ1CRtzrqCHWRue+CtfGbjcbfxfTZ6USfU/qn0GvNbI3F/X6o+RTb6k5O
	 rYWHsBvUgHGnCHYvdiD8YjTmpGah6xAf0Da40zSikW9dNqOUf3eictM4ptjVE5lhnQlZJ
	 4Amo5RxRkuYQvypOhVwNZ+osgLnsd6mH52FrOvCnO45aUlQdlcSTF03VeBK2dynoNDbkc
	 VbLH9TVO4D766C6isvrpFT6aCUawZarJz4NcNF5W9r99ZHMskG1zNnU9wcu/kvB3SPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445104;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/QfX2HMgbjmJa/86L8/AAlyzkWQoLoxgQ7iW73arqoY=;
	b=ngu0umn7bmi4Hm8U02cGezsggIrrNqPTka8SIM8d4Q2YPDG/zW4lApW4tz8lEiTUac4a
	 kkMGEP9wfijXxyzL4TUqpYOZKrtCtuh/utQnLmiiZTaPIdFv6W9RVp/jRtwLNrxfVXVek
	 8DLhmXVqWN69xba6QCvgQesbexsddHPZRgBJps4PVGg/+sGM8KKc4huVTITIrOvNkZPeo
	 8XyqY02zne+STwCoekgOMgT4eujdJ/YhXdNKRWK8mbi8esuK6IP46kd4qGW6m+hPzYFKz
	 ZIbhy1V866FBZdZGKNSEOIaplqN/51HVKy3X/G7lJfVQAy2xOE3ITG8xlqeH92uRFtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lW0k+42S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26628606A31D;
	Wed, 16 Dec 2026 18:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lW0k+42S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65B231F00936;
	Wed, 16 Dec 2026 18:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445103;
	bh=/QfX2HMgbjmJa/86L8/AAlyzkWQoLoxgQ7iW73arqoY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lW0k+42SgEidnq7DxkShF8P3x2In3tBBQ82GE5x7hf1atWoZg5qlNIkWeovEksDgZ
	 85ZlY3GlsA48S92cxM32DVl4+54KOm5Rbli02Urw5g/3qr48WnHNKs6qUVRPaM+xQT
	 Ss8G7in1CRCeIlu7ob1JWdjIDiK2WSImhG9MYDe8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 340/540] PCI: Cache bridge firmware secondary bus number
Date: Wed, 16 Dec 2026 15:49:57 +0100
Message-ID: <20261216145255.727746071@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Mario Limonciello <mario.limonciello@amd.com>

[ Upstream commit c5f687cb477cb7c541d2421592470392874c14be ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pci/probe.c | 1 +
 include/linux/pci.h | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index b669af204b49b..260fde3bfda67 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -466,6 +466,7 @@ static void pci_read_bridge_windows(struct pci_dev *bridge)
 	res.flags = IORESOURCE_BUS;
 	res.start = FIELD_GET(PCI_SECONDARY_BUS_MASK, buses);
 	res.end = FIELD_GET(PCI_SUBORDINATE_BUS_MASK, buses);
+	bridge->fw_sec_busnr = res.start;
 	pci_info(bridge, "PCI bridge to %pR%s\n", &res,
 		 bridge->transparent ? " (subtractive decode)" : "");
 
diff --git a/include/linux/pci.h b/include/linux/pci.h
index e7f4a2d4cefa0..ed70bae924f2c 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -341,6 +341,8 @@ struct pci_dev {
 	struct pci_slot	*slot;		/* Physical slot this device is in */
 
 	unsigned int	devfn;		/* Encoded device & function index */
+	/* Bridge secondary bus number at FW/OS handoff */
+	unsigned char	fw_sec_busnr;
 	unsigned short	vendor;
 	unsigned short	device;
 	unsigned short	subsystem_vendor;
-- 
2.53.0



