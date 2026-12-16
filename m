Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433760;
	b=rrHCy8wLaMFPfxrE0aH/ip7lolEM6TkMg9EbWK57/WUm48XJpcApbAA5nQnLoj52Oif+
	 H4s2fC11efXzSLUoXUhzi1SciTwxpsZjunYkp3RImZXushPBY9eG7snSJxfQB6K3YfRWe
	 ESPK1FkZr2qB/PAv84kubWaSJXv7l6+SXg3klBkuaFBfnQuZ3HzgDV2/4Cgzjz7XhZeUS
	 mvd7K5C/YF+S0kkYAw6wcTk6HQ5lASf+qgooSuByJxwMsq3kIgIlQfE+lColvCltHs+AD
	 Q6GMOJp9iG9dSEABhM/ZgYaBeejg3kIDMNdGMU/CUJsecNLUs7oEHSYqQLBDLeAJWeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433760;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/KamnBIOCWn7P/g6EAdjP3tCTvEPOQYb1nOMlyT86y0=;
	b=UzRXgvM3L50CDr4+7rlMcus4bs4xBc/DBt9dZAQXsD/XFsP8eFlU3paZ04poqH4Zs11s
	 fNFnVsV2741V+6Gsu2b/yU7dbR8zEqzWpY5Ve7bzke8B1uB0puCfxazBTXykT7pd4AREN
	 sNl87HILhSIoTVlV8XQqBwR/cRBwBQ57TGfpgmhc8tiVC8PVyUa8i87/4WjR9Q7Z/CGtS
	 VFiNRCuJjFONV1uFnSRaAbLFsnAbaeKYmXA3OlX0ncxNhrACv/zzktRBH8uQObGg8SSLP
	 E/Jo5F0B9VOSRLl7JyippDW+3fNJc7CNuTe++vJMEkgbJkwtCa21KsVs8z0RVn3nayw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yJv4HI4z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4481C606A31D;
	Wed, 16 Dec 2026 15:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yJv4HI4z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96FCC1F00936;
	Wed, 16 Dec 2026 15:09:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433760;
	bh=/KamnBIOCWn7P/g6EAdjP3tCTvEPOQYb1nOMlyT86y0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yJv4HI4zlxhoqdOdgVpvuC/mH1ZRInuI6R7uRyxbXRLdIz6+6Lw3CgUPQtFM25g7Y
	 NvGsyZCcpMSplRFyrl6SQ3iaKJtyi5+UzOYvuJ35cVkH5gSzEjztuIuMv5h05zRQmo
	 uSh+Xt2bemwEUAEetmH0NOhhDrs1hHSWPfCQTcqg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Richard Cheng <icheng@nvidia.com>,
	Ben Cheatham <benjamin.cheatham@amd.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0318/1124] cxl/port: Fix endpoint RAS error unmasking
Date: Wed, 16 Dec 2026 15:40:59 +0100
Message-ID: <20261216145350.417225519@linuxfoundation.org>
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

From: Richard Cheng <icheng@nvidia.com>

[ Upstream commit a02576de05178f15ffe6fc7551496de7de8acfde ]

Moving endpoint RAS handling from cxl_pci to cxl_port left
cxl_ras_unmask() checking whether port->uport_dev is a PCI device.
Endpoint ports always use a cxl_memdev as uport_dev, so this check
returns early and leaves the CXL RAS error masks unchanged.

Resolve the PCI device directly through the memdev's parent. Rename
helper to cxl_endpoint_ras_unmask() and its param to endpoint to make
its endpoint-only scope explicit.

Fixes: dab7162d0ae7 ("cxl/port: Move endpoint component register management to cxl_port")
Signed-off-by: Richard Cheng <icheng@nvidia.com>
Reviewed-by: Ben Cheatham <benjamin.cheatham@amd.com>
Link: https://patch.msgid.link/20261103063409.18275-1-icheng@nvidia.com
Signed-off-by: Dave Jiang <dave.jiang@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/cxl/port.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/cxl/port.c b/drivers/cxl/port.c
index 99cf77b6b6990..c72dcf810c256 100644
--- a/drivers/cxl/port.c
+++ b/drivers/cxl/port.c
@@ -69,19 +69,21 @@ static int cxl_switch_port_probe(struct cxl_port *port)
 	return 0;
 }
 
-static int cxl_ras_unmask(struct cxl_port *port)
+static int cxl_endpoint_ras_unmask(struct cxl_port *endpoint)
 {
+	struct cxl_memdev *cxlmd = to_cxl_memdev(endpoint->uport_dev);
+	struct device *parent = cxlmd->dev.parent;
 	struct pci_dev *pdev;
 	void __iomem *addr;
 	u32 orig_val, val, mask;
 	u16 cap;
 	int rc;
 
-	if (!dev_is_pci(port->uport_dev))
+	if (!dev_is_pci(parent))
 		return 0;
-	pdev = to_pci_dev(port->uport_dev);
+	pdev = to_pci_dev(parent);
 
-	if (!port->regs.ras) {
+	if (!endpoint->regs.ras) {
 		pci_dbg(pdev, "No RAS registers.\n");
 		return 0;
 	}
@@ -95,7 +97,7 @@ static int cxl_ras_unmask(struct cxl_port *port)
 		return rc;
 
 	if (cap & PCI_EXP_DEVCTL_URRE) {
-		addr = port->regs.ras + CXL_RAS_UNCORRECTABLE_MASK_OFFSET;
+		addr = endpoint->regs.ras + CXL_RAS_UNCORRECTABLE_MASK_OFFSET;
 		orig_val = readl(addr);
 
 		mask = CXL_RAS_UNCORRECTABLE_MASK_MASK |
@@ -107,7 +109,7 @@ static int cxl_ras_unmask(struct cxl_port *port)
 	}
 
 	if (cap & PCI_EXP_DEVCTL_CERE) {
-		addr = port->regs.ras + CXL_RAS_CORRECTABLE_MASK_OFFSET;
+		addr = endpoint->regs.ras + CXL_RAS_CORRECTABLE_MASK_OFFSET;
 		orig_val = readl(addr);
 		val = orig_val & ~CXL_RAS_CORRECTABLE_MASK_MASK;
 		writel(val, addr);
@@ -149,7 +151,7 @@ static int cxl_endpoint_port_probe(struct cxl_port *port)
 		devm_cxl_dport_rch_ras_setup(dport);
 
 	devm_cxl_port_ras_setup(port);
-	if (cxl_ras_unmask(port))
+	if (cxl_endpoint_ras_unmask(port))
 		dev_dbg(&port->dev, "failed to unmask RAS interrupts\n");
 
 	/*
-- 
2.53.0



