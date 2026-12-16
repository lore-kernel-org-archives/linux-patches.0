Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443369;
	b=vZPdT6yuWQw+UJqg+e60vZZFK7r9TCJw5nvuOqeA1lqBGPS/ByINDIBZ1P5UlWYQXJ5z
	 Dity9Y6Gt7CVSqM7ighYKaBCqW4uWpPa0oRQt+8lyYkLd0XVM3k0xyDkZ8r8Mr+bq6PrA
	 dJanpwWBeyUuVVViRGDgqUD1jHbdo8ZNJAtNzzk+gu7hV9vRrX8BHf+82ZzcWI+6mS8iU
	 GNRoVOkh0x9T2L/ff4hlqr1yj+Y8Rnbvro9Z1CgIudBA59VPFxraR0BCbMwhmgEF1hF+P
	 JIYmhfGI1fsw9dqRHerX1ya+MRnLXhG81n5yxmkNvP1SPSG/UHpkh2XZutf7PtCet/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443369;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y1y1UYNlJQb93XKOebNCAPWeNEkKaLpc7Qx33mvTzXM=;
	b=eXXnL+R4L/FbKmJSzddxKQBfSf89rFUd/Anq1Kr2A1uz5CMn+l2aMMPQOCIw60yfJW3h
	 ZYo3zQdLY5MLb+7ri9ixS9PM5VxxAGkPxIXYBEV1pbfHXmXEvBY7PgC4G4ssTs4V5UtYB
	 TU+tLZDxMToiIokeIj5b/Q4WrW2FPbjTxmkNnzHun6q3UYX7sMpD8qiMnORB9TOucDzxG
	 4gRs9eV2F4Ybx9LfatXliK1MNwq9EeYi0NiwqpyzKZDr49rYd6+nJP0d/xxX7iT9ihjJi
	 tbwNc6xXL/eyKDwCarYVQi6zBfNscue5/3cbyj00gXZLX2uy+H2HpSfOM6Bt0C+V/mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ULB/wE4w";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DFF606A324;
	Wed, 16 Dec 2026 17:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ULB/wE4w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C46E21F00936;
	Wed, 16 Dec 2026 17:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443369;
	bh=Y1y1UYNlJQb93XKOebNCAPWeNEkKaLpc7Qx33mvTzXM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ULB/wE4wI/T3CbP7zbnGEG20UvkonygF5zC+HPe60jMqEfca4prI5vbA99J8X9s8M
	 MmEJQP+nlL4/cDn7yibCivgW3UVsxInA913clg+OIr4zzdAKXdmxqs10HPVjEQhAM7
	 t+ugkOUGl4TfqOENx2haMlIx5HaDppThXr5TWw7s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 359/631] PCI: Cache bridge firmware secondary bus number
Date: Wed, 16 Dec 2026 15:48:55 +0100
Message-ID: <20261216145303.626523701@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index b8e1f9455d490..4b912a95bf151 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -465,6 +465,7 @@ static void pci_read_bridge_windows(struct pci_dev *bridge)
 	res.flags = IORESOURCE_BUS;
 	res.start = FIELD_GET(PCI_SECONDARY_BUS_MASK, buses);
 	res.end = FIELD_GET(PCI_SUBORDINATE_BUS_MASK, buses);
+	bridge->fw_sec_busnr = res.start;
 	pci_info(bridge, "PCI bridge to %pR%s\n", &res,
 		 bridge->transparent ? " (subtractive decode)" : "");
 
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 5c8f0a8e02ea4..6588c2b50e2da 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -350,6 +350,8 @@ struct pci_dev {
 	struct pci_slot	*slot;		/* Physical slot this device is in */
 
 	unsigned int	devfn;		/* Encoded device & function index */
+	/* Bridge secondary bus number at FW/OS handoff */
+	unsigned char	fw_sec_busnr;
 	unsigned short	vendor;
 	unsigned short	device;
 	unsigned short	subsystem_vendor;
-- 
2.53.0



