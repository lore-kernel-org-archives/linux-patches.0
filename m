Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438997;
	b=B2dKj9njv80buDxiNL3ZyQJ/uLwQtXJV13HrNUc8ZpEXQ2n/Mnv67YNP+I+ypO23pgSr
	 Ag6u3UjMWVtBSqB0YKrIwBU8EDk3Lz/KV1ZdjUtUUBVFdR5HVozNSir1xY3sQzV81YX3V
	 nC5KMXEDUKye3vWvVmPfdrXk/vNJ7RWaRboAh8sA8I5n97QbEeip/FJVdrskbbxqnK/ct
	 2E3dLAATGYJdfHWRLJBB2BymLq29nt/kYiD1vqljUDCT9DXOxD2XGQ2Fnwo7Ni/xYZaFK
	 eMe6fU8ehirfgaVALpc8d5uKfDuCPTT+AYDzUK0cG/rxA1eGRk88lbPgoSiTEbe/Oag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1dNpKkc4K677QPCm1de5kNE6fO1rti86Tnpr7nF9kic=;
	b=MqXFzWEdo8w3vI2iD5I7x1bXIEQTnJCfBLHVKYWXdWDQWX6YutTqFxV5m/e+IzEcqYZ4
	 bTNeOFiRwUpDamUMf899s24SCagENVEudv6mb+Sb7buZpG87Iq8OaXv3xMgHFtbBAaUXM
	 8ekvB5wefglc2GRD9b3EJfq+0UZhStEAPTfVNBbtDKdzfHY5AO6w/GJ+IV3iigg/q5zYY
	 CIJO0MAWMi290KrxFIKzGHFWdnjwp7D3OG0hdVbFjSQUtn0wlcDcFuhCSg8aQk1UP0PNd
	 4EXsvlqmc4PQzELj0hEA2n4oq3xmUcqNCz7h7VZ+ym+VW2VBnKEkWrGYpZGSmY9aqWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EGk9kb6L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C66E606A320;
	Wed, 16 Dec 2026 16:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EGk9kb6L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF48A1F00936;
	Wed, 16 Dec 2026 16:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438997;
	bh=1dNpKkc4K677QPCm1de5kNE6fO1rti86Tnpr7nF9kic=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EGk9kb6LUaHZVwHHtWzdbzcnMsadg+Zie1ldiXmLvlFPwBo5RdJi+AK4UxntrIKq3
	 WJWK8t94oSOjnmKip+nWkRUgNzZSMPB46eQp+XTFh1Sf/sSsWZ8UDW6zU/9u6YA172
	 OT+T4Oc41i8MVlpwaF3pslGPgNWlpzuR4HDlzs94=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 514/986] PCI: Cache bridge firmware secondary bus number
Date: Wed, 16 Dec 2026 15:46:13 +0100
Message-ID: <20261216145341.308518122@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index 4fdf03dbe6427..6785f35462993 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -525,6 +525,7 @@ static void pci_read_bridge_windows(struct pci_dev *bridge)
 	res.flags = IORESOURCE_BUS;
 	res.start = FIELD_GET(PCI_SECONDARY_BUS_MASK, buses);
 	res.end = FIELD_GET(PCI_SUBORDINATE_BUS_MASK, buses);
+	bridge->fw_sec_busnr = res.start;
 	pci_info(bridge, "PCI bridge to %pR%s\n", &res,
 		 bridge->transparent ? " (subtractive decode)" : "");
 
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 72d1ca12aaa8c..9b2d0816ee497 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -357,6 +357,8 @@ struct pci_dev {
 	struct pci_slot	*slot;		/* Physical slot this device is in */
 
 	unsigned int	devfn;		/* Encoded device & function index */
+	/* Bridge secondary bus number at FW/OS handoff */
+	unsigned char	fw_sec_busnr;
 	unsigned short	vendor;
 	unsigned short	device;
 	unsigned short	subsystem_vendor;
-- 
2.53.0



