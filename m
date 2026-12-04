Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387618;
	b=eYJtWGnR81bo9RjjMzC8TW1JinaP7aiT1O1T2iCqY93koWbdnVPEm0P54tnZ2tJxTmd3
	 YuHaKErRSRyty8cVksV1/AjjjozJWMSn7qD6PFqPI+SrAKyH6XDq9MuD9+HY2G8yXbzsu
	 BKYqxaJR1FpliE4orI9ZcnafPKijdR8PEbRUIz2SgZdYNxTZXaSeg+8zvVmyfYjCToNXk
	 boe+zjfsAqOU1e/ioyBxZuLrzD/To5BxeMmUa9GzKcX4EzIyOwOKuanPiHlNupTpzPiVc
	 tiynu3vtS/dgCQ4qE+lGMD3WOw0dJZKzK2cqjVKf1bH1NvG9AJ/u+GhGUhgfbaLmVTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387618;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Szx5kP/w+C+nZSZzIV9Bkx0mQG+krzH+9fF+XAIfB3c=;
	b=fnTTs53cLaA0Q4QfNZAxQi+UeRtccT/Fm9dh0KA75Oqa22fXwKfvsrMsb5VO7BtCttxX
	 BilLaw+PsZwZrYsHNdZ5onN4W99m4x5VeyajDCPCYvOoF/PRqccNq9iccdKliCleW/42R
	 uAe3dJgoqjRxb9dfjB0tCmJPVKQvzmN1UHIZr+Tnmb26dmZEfcRzEFHhItnzNkYyJ8DrV
	 NyDzkyGLnBLqB2GB9i9tvZTKjxbb3FMeJC7p/fk4Ab6AHjeoDBwoatBkC+6srJAMXPhoC
	 l/BqFS27ZI4BaYGlYIJFt9T3/dE7iTE5Oduiz5XkPVN/MdLJzRcqegTMT1SM7ykP2bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wrSb1dxT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D498606A322;
	Fri,  4 Dec 2026 12:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wrSb1dxT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D03AA1F00897;
	Fri,  4 Dec 2026 12:33:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387618;
	bh=Szx5kP/w+C+nZSZzIV9Bkx0mQG+krzH+9fF+XAIfB3c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wrSb1dxTN9VAt/Hi+az05DRT5W41KtryuWIuNVbuA4v+pr5tYFl7m9R+GHbQ+kn9T
	 GcV70wFSVNZFUsK/VbhAzaowX3VXZ1wftnF5SfGcjwcHE+W6Sp0avSRXeRpD93iZCw
	 4JT0A97CHq2Pb/hRUu+BwSIDPP4xvD0MBTRA4h2E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Li Ming <ming.li@zohomail.com>,
	Richard Cheng <icheng@nvidia.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0280/1059] cxl/hdm: Restore commit_end when decoder enumeration fails
Date: Fri,  4 Dec 2026 18:56:51 +0900
Message-ID: <20261204100651.525380563@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Alison Schofield <alison.schofield@intel.com>

[ Upstream commit 7dae18c39e99813461db6ef3fc13f077452109ce ]

commit_end tracks the highest committed decoder on a port. It gets
advanced before decoder enumeration is complete, so a later failure
leaves it pointing at a decoder that was never added. The next probe
then rejects decoder0 as out of order and enumeration fails.

Reset commit_end to the uncommitted baseline once the decoders are
torn down, so a subsequent probe rebuilds it from scratch. Register
the reset before the decoders are added so that on unwind it runs
after every decoder has been unregistered. This prevents commit_end
from dropping below the highest committed decoder still registered and
exposing an inconsistent value to a concurrent reader.

Protect the commit_end advance in the DVSEC emulation path against
concurrent readers, matching the register-programmed path.

Fixes: 176baefb2eb5 ("cxl/hdm: Commit decoder state to hardware")
Fixes: b777e9bec960 ("cxl/hdm: Emulate HDM decoder from DVSEC range registers")
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Dave Jiang <dave.jiang@intel.com>
Reviewed-by: Li Ming <ming.li@zohomail.com>
Reviewed-by: Richard Cheng <icheng@nvidia.com>
Signed-off-by: Alison Schofield <alison.schofield@intel.com>
Link: https://patch.msgid.link/4802c5abc906b858a4754bfc4fa3e4c2c455d0c3.1786143520.git.alison.schofield@intel.com
Signed-off-by: Dave Jiang <dave.jiang@intel.com>
[ sashal: Dropped the DVSEC-emulation hunk and the write lock (neither exists here), so commit_end is reset with a plain port->commit_end = -1 in the devm callback. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/cxl/core/hdm.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/cxl/core/hdm.c b/drivers/cxl/core/hdm.c
index c70a438d200e1..6c359d32d0ff9 100644
--- a/drivers/cxl/core/hdm.c
+++ b/drivers/cxl/core/hdm.c
@@ -834,6 +834,13 @@ static int init_hdm_decoder(struct cxl_port *port, struct cxl_decoder *cxld,
 	return 0;
 }
 
+static void cxl_reset_commit_end(void *data)
+{
+	struct cxl_port *port = data;
+
+	port->commit_end = -1;
+}
+
 /**
  * devm_cxl_enumerate_decoders - add decoder objects per HDM register set
  * @cxlhdm: Structure to populate with HDM capabilities
@@ -842,7 +849,7 @@ int devm_cxl_enumerate_decoders(struct cxl_hdm *cxlhdm)
 {
 	void __iomem *hdm = cxlhdm->regs.hdm_decoder;
 	struct cxl_port *port = cxlhdm->port;
-	int i, committed;
+	int i, committed, rc;
 	u64 dpa_base = 0;
 	u32 ctrl;
 
@@ -875,9 +882,17 @@ int devm_cxl_enumerate_decoders(struct cxl_hdm *cxlhdm)
 		return -ENXIO;
 	}
 
+	/*
+	 * Reset commit_end after all decoders have been torn down so a
+	 * subsequent probe rebuilds it from scratch.
+	 */
+	rc = devm_add_action(&port->dev, cxl_reset_commit_end, port);
+	if (rc)
+		return rc;
+
 	for (i = 0; i < cxlhdm->decoder_count; i++) {
 		int target_map[CXL_DECODER_MAX_INTERLEAVE] = { 0 };
-		int rc, target_count = cxlhdm->target_count;
+		int target_count = cxlhdm->target_count;
 		struct cxl_decoder *cxld;
 
 		if (is_cxl_endpoint(port)) {
-- 
2.53.0



