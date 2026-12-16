Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433757;
	b=pEMw9IErsgdU6d7nbuLvkioJwJq2zCEDSSZuNQN6+pOBltu0xk8fp9EYKbDyeIO3ftvB
	 WM6nFROfiFlLAT5P8q83fR8FY+menF0TNPtjyjB6lSEERVbSux4X/XCW5a3TJaBBVpTvH
	 F5Jc7FIAv48wVpcD5DN2wb6g0VLCgttUDdTpdf6KK/9ACfNRgth9rfJVdFAXbWH9j96zY
	 y2SEh8RzQ6NYp+Lh1M52h+KDYYjPZ2kVNeKb6l/PpLSN6sgnwkpu3ew38JlSSa2f4bn2m
	 zoZDSMFqKCFfCLiumew+R8SbnOZjqu8mhpY8FTovSH2tlLwU0bOAcEbb8yN7gtPVvcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433757;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1my58PFj546rcXcPpFWNa2bvw8yXY/1T99TMfo5K46Q=;
	b=NmTTm9rr0w1fbj3FiexM3VYlLvreB+Q59QXyWafnR9IKApV51K73leHNct8VsLTn391z
	 DrzWHT892NdXV5NBetItyEP/xrJ7AMIpcYaAR+jXXJAg+k/tEmoIlgIF7QFfjchewmh7c
	 MyLuqx+ZbU2HNJ72T9rBtdvcFL4jbf+LR3SOm6/4FBD415QFpjgBo10q4cwFxTObBSyZ8
	 Iy3mGGWICZ9dSQm6CyWzyeAoKgC1YZwd0Nl+nIfZPa7S4RrK/k7HrtAu/PEnNJHCsxlQa
	 ixpP6rwBIk9f2PyAB3EFP1K7sh6M0PLmDQDJYZcVYmfb9w1UrRIz8xCFOcQvi4PzA0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DrvjOF43;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DFDF606A31D;
	Wed, 16 Dec 2026 15:09:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DrvjOF43
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1A6F1F01562;
	Wed, 16 Dec 2026 15:09:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433757;
	bh=1my58PFj546rcXcPpFWNa2bvw8yXY/1T99TMfo5K46Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DrvjOF439XNhglz/2urXim4KFuwI9qn75RccQsmPd1oRX54QYsL828P4NOOaR6fG6
	 r7CNciOI237D7JC7YeXw62Sqnv5JSaqpcrYskqqYz4NCcga5iqmmYgLnY9Tb5mT7HI
	 CmWm8DXPdqQT7vNklW8U71u2OcdjWumt3m6Cb1z4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alison Schofield <alison.schofield@intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0317/1124] cxl/test: Free the decoder registry when cxl_test_init() fails
Date: Wed, 16 Dec 2026 15:40:58 +0100
Message-ID: <20261216145350.392881460@linuxfoundation.org>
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

From: Alison Schofield <alison.schofield@intel.com>

[ Upstream commit 7c585e2f72633f5577b872baca6367f735ff1eec ]

Decoder registry entries persist across mock device removal to support
topology replay. Sashiko review found that if cxl_test_init() fails after
decoders are enumerated, the entries leak because cxl_test_exit() is never
called.

Free the registry entries and destroy the xarray during error unwind.

Fixes: f3b1d2260703 ("tools/testing/cxl: Enable replay of user regions as auto regions")
Signed-off-by: Alison Schofield <alison.schofield@intel.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Link: https://patch.msgid.link/20261106222240.958402-1-alison.schofield@intel.com
Signed-off-by: Dave Jiang <dave.jiang@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/testing/cxl/test/cxl.c | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/tools/testing/cxl/test/cxl.c b/tools/testing/cxl/test/cxl.c
index 221be4addb0e7..e6eefa636fd01 100644
--- a/tools/testing/cxl/test/cxl.c
+++ b/tools/testing/cxl/test/cxl.c
@@ -2360,6 +2360,17 @@ static int cxl_topo_init(void)
 	return cxl_type3_topo_init();
 }
 
+static void free_decoder_registry(void)
+{
+	unsigned long index;
+	void *entry;
+
+	xa_for_each(&decoder_registry, index, entry) {
+		xa_erase(&decoder_registry, index);
+		kfree(entry);
+	}
+}
+
 static __init int cxl_test_init(void)
 {
 	struct range mappable;
@@ -2449,20 +2460,11 @@ static __init int cxl_test_init(void)
 	gen_pool_destroy(cxl_mock_pool);
 err_gen_pool_create:
 	unregister_cxl_mock_ops(&cxl_mock_ops);
+	free_decoder_registry();
+	xa_destroy(&decoder_registry);
 	return rc;
 }
 
-static void free_decoder_registry(void)
-{
-	unsigned long index;
-	void *entry;
-
-	xa_for_each(&decoder_registry, index, entry) {
-		xa_erase(&decoder_registry, index);
-		kfree(entry);
-	}
-}
-
 static __exit void cxl_test_exit(void)
 {
 	hmem_test_exit();
-- 
2.53.0



