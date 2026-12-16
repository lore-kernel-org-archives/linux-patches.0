Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441513;
	b=dmYdhPaDU0y20PXK5Lx4HsFmmiio82+sBEN9lxx05REoyiNQ3QyiXm9uLWjWAdIxFt6R
	 aKtH8fSBDb55W6+TwhPcIR+torXVfl5WPOuth5ktCvCNX2zDG+EB2MOaKAyVE+fBlgHPR
	 cAs2Wm8KkKBM5nNlur9YLz29kEdVOi4n25rRMdGYABvPw5WMAKItVb/LekLNpm1hBinLb
	 x2+25EdnNEh4WZqCFqcdUg4vOZ+p6Bxq8AN0wCYmf78Q/Jxb8SH4/mvUHg+yuH3lwVM4y
	 VgXp8NZuovU0Pz5Bd5NIjYXAmCvT8vIT4Csf+09B4+n9fcSrVkdJ03p0ocsVYy4HoYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l4h4kfqPZ7pz75dqpPz5vjBKCRz95kzIRPRMI8atEGY=;
	b=LnF8RPpg7SIebYEgMAU1W5DkEZORj5n0gMHgf8FHHD1BQtouVX7TZV0n4qUQopvXK66W
	 C7RWsaEd3eywzIUMbJZcDYwYiWM5vz7omqutY6VgNth2DLlOp2ROmyN1l8BPK25CP7lim
	 RsuxjgsHva2mfktkRUD63GFCepKn1JbKVPa2fbywLBdAvflg/tub/1fsSefn7ixsDIzr7
	 EnVKgK5t5yP39lzUig2JzknyuXC74HXV5Zjd8iGBN8+onqMGDfteL9nMuR3zhN2GRAN1p
	 piBzBFz2gxoK1Wn3zlQ5DfMOeVJ9OsYAj1lqZp5eLkOUnDY8Wkef7v6sH5hCiItTw9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BgUfTup8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85938606A31D;
	Wed, 16 Dec 2026 17:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BgUfTup8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D80761F00936;
	Wed, 16 Dec 2026 17:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441513;
	bh=l4h4kfqPZ7pz75dqpPz5vjBKCRz95kzIRPRMI8atEGY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BgUfTup8K8eiXNwSBlGvb/e2gt48fUAAo6rn/ohWRyjAp5pIq8vWFaeCW1CKKn6zf
	 +BYWVMfZcljK2WAs20Vn8ioB2dIWQTLdtccfRHawoe5pGVIwo3gY30MrEQ+JiyuImO
	 +qy4F1LZi2ItFSMTkBJXnzsp0eDRtI7QIlm8vd0w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 451/747] PCI: Cache bridge firmware secondary bus number
Date: Wed, 16 Dec 2026 15:48:41 +0100
Message-ID: <20261216145318.287925898@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index df346b7663316..047d45d3b8c99 100644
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
index 63c24b5bdce56..ee7d893d1c2fd 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -355,6 +355,8 @@ struct pci_dev {
 	struct pci_slot	*slot;		/* Physical slot this device is in */
 
 	unsigned int	devfn;		/* Encoded device & function index */
+	/* Bridge secondary bus number at FW/OS handoff */
+	unsigned char	fw_sec_busnr;
 	unsigned short	vendor;
 	unsigned short	device;
 	unsigned short	subsystem_vendor;
-- 
2.53.0



