Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432925;
	b=XwVS8oE4jLFvS0sfh/eOpU+eAeEI0yuzjMCIg20RHW3H85l8Wu6tOo4fhhBcW0RlbcOe
	 K57SkMo4TPOd7DygvAjv3nOGXwZChmsJbVsPkIv2PZMPX5U2FzzpuHMEdkW2SQq5zJprj
	 Ei8IHFhYePWVohTsxBIubrfkItgS+ME29zB2mo/JZHCSWLtt5W1bG7jH4lp2onDlzuXW8
	 nsEkxEZgm2hFKeNVaa3oZu/frxg7Z21AfDxAKKiZpITauZNiFmQ2z7Ff9PLbVzAIW3wBf
	 FIswklzVSbMpTAfGHr95uPJEaz5xROphRrXupCwTs7HdonnccJW6IGliu2d3TI9+k0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432925;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ejwSKBZO5hkul7Jc5VRLhQ7Q+LVZUGUx3IOBghGYYEg=;
	b=MEm0mq8+trSKAJmjCzMI8jAkhY8YJvcbBWI1TqeVPjZkClYvSq+RNQAmD4Pa6lDBY9Bq
	 cPZxB4forh0iPllpd8OnE7Xm2Wt2QE3r7E1WD7TFA0mW6ic+8kDt8IUai/t4GFuYu55Oo
	 2bnbxXiaho17U2K4mWi7KFkyuLoFiAPlEQ/xlzzQDP1wyg8HmSYhHSymirpjxVKpi4C3O
	 oTNbSxnq5jmZjRGqveCO6YH9VaG2FYW8CHBdmhI/s4syG6d0rDMg7g2Vvu6VNAUEFzf1E
	 Ldw2NnEV1UhwYMRC8v9W+sOOI72h+S85J1+sng23/kQmAqyWiBoLNolJcwIHY5Nr7ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YxlO6Esy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E0D606A31D;
	Wed, 16 Dec 2026 14:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YxlO6Esy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DBF11F00936;
	Wed, 16 Dec 2026 14:55:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432924;
	bh=ejwSKBZO5hkul7Jc5VRLhQ7Q+LVZUGUx3IOBghGYYEg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YxlO6EsyZ25WdFi5hLZK4IjifxImiFSbyk1UNT5k+o7wk+aIRXOsK3OB4S55KP00a
	 9Th0P9JoVCDeGux7pGga/w3oH0aCOCf27TpAPshnlmkMvBjynq/8ZQlcQ9aDDcdA73
	 LgfyLQBK9VeosNa0ITP4cfBkZGQlUsOg/Ez9ygy4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Strauss <michael.strauss@amd.com>,
	Ovidiu Bunea <ovidiu.bunea@amd.com>,
	Roman Li <roman.li@amd.com>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0005/1124] drm/amd/display: Add support for more PSP footer sizes
Date: Wed, 16 Dec 2026 15:35:46 +0100
Message-ID: <20261216145342.850901612@linuxfoundation.org>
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

From: Ovidiu Bunea <ovidiu.bunea@amd.com>

commit 69a040c424309f8c18cbb8009c4ca0536af58611 upstream.

[why & how]
PSP footer size may be as big as 1932 bytes.

Add a check for this size so that the DMUB FW meta can
be properly located.

Cc: Michael Strauss <michael.strauss@amd.com>
Signed-off-by: Ovidiu Bunea <ovidiu.bunea@amd.com>
Signed-off-by: Roman Li <roman.li@amd.com>
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Tested-by: Mario Limonciello (AMD) <superm1@kernel.org>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit a6836fcbb5b22968019256025321d655b78bc49c)
(cherry picked from commit 69a040c424309f8c18cbb8009c4ca0536af58611)
Signed-off-by: Mario Limonciello <superm1@kernel.org>
[ sashal: add the upstream commit tag ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/display/dmub/dmub_srv.h   |  2 +
 .../gpu/drm/amd/display/dmub/src/dmub_srv.c   | 41 ++++++++++++-------
 2 files changed, 29 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dmub/dmub_srv.h b/drivers/gpu/drm/amd/display/dmub/dmub_srv.h
index d8a18cd97811c..985501910af78 100644
--- a/drivers/gpu/drm/amd/display/dmub/dmub_srv.h
+++ b/drivers/gpu/drm/amd/display/dmub/dmub_srv.h
@@ -75,6 +75,8 @@
 
 #define PSP_HEADER_BYTES_256 0x100 // 256 bytes
 #define PSP_FOOTER_BYTES_256 0x100 // 256 bytes
+#define PSP_FOOTER_BYTES_512 0x200 // 512 bytes
+#define PSP_FOOTER_BYTES_1932 0x78C // 1932 bytes
 
 /* Forward declarations */
 struct dmub_srv;
diff --git a/drivers/gpu/drm/amd/display/dmub/src/dmub_srv.c b/drivers/gpu/drm/amd/display/dmub/src/dmub_srv.c
index 204375f1eff86..f46d0480a1ba4 100644
--- a/drivers/gpu/drm/amd/display/dmub/src/dmub_srv.c
+++ b/drivers/gpu/drm/amd/display/dmub/src/dmub_srv.c
@@ -173,30 +173,43 @@ dmub_srv_get_fw_meta_info_from_raw_fw(struct dmub_srv_fw_meta_info_params *param
 	uint32_t inst_const_size_temp = params->inst_const_size;
 
 	/* First try custom psp footer size, if present */
-	if (params->custom_psp_footer_size) {
-		params->inst_const_size -= params->custom_psp_footer_size;
+	if (params->custom_psp_footer_size && inst_const_size_temp > params->custom_psp_footer_size) {
+		params->inst_const_size = inst_const_size_temp - params->custom_psp_footer_size;
 		fw_info = dmub_get_fw_meta_info(params);
 		if (fw_info) {
 			memcpy(fw_info_out, fw_info, sizeof(*fw_info));
 			return DMUB_STATUS_OK;
 		}
-		params->inst_const_size = inst_const_size_temp;
 	}
 
 	/* Try 256-byte psp footer size */
-	params->inst_const_size -= PSP_FOOTER_BYTES_256;
-	fw_info = dmub_get_fw_meta_info(params);
-	if (fw_info) {
-		memcpy(fw_info_out, fw_info, sizeof(*fw_info));
-		return DMUB_STATUS_OK;
+	if (inst_const_size_temp > PSP_FOOTER_BYTES_256) {
+		params->inst_const_size = inst_const_size_temp - PSP_FOOTER_BYTES_256;
+		fw_info = dmub_get_fw_meta_info(params);
+		if (fw_info) {
+			memcpy(fw_info_out, fw_info, sizeof(*fw_info));
+			return DMUB_STATUS_OK;
+		}
 	}
 
-	/* Try 512-byte psp footer size - final attempt */
-	params->inst_const_size -= PSP_FOOTER_BYTES_256; // 256 bytes already subtracted, subtract 256 again
-	fw_info = dmub_get_fw_meta_info(params);
-	if (fw_info) {
-		memcpy(fw_info_out, fw_info, sizeof(*fw_info));
-		return DMUB_STATUS_OK;
+	/* Try 512-byte psp footer size */
+	if (inst_const_size_temp > PSP_FOOTER_BYTES_512) {
+		params->inst_const_size = inst_const_size_temp - PSP_FOOTER_BYTES_512;
+		fw_info = dmub_get_fw_meta_info(params);
+		if (fw_info) {
+			memcpy(fw_info_out, fw_info, sizeof(*fw_info));
+			return DMUB_STATUS_OK;
+		}
+	}
+
+	/* Try 1932-byte psp footer size */
+	if (inst_const_size_temp > PSP_FOOTER_BYTES_1932) {
+		params->inst_const_size = inst_const_size_temp - PSP_FOOTER_BYTES_1932;
+		fw_info = dmub_get_fw_meta_info(params);
+		if (fw_info) {
+			memcpy(fw_info_out, fw_info, sizeof(*fw_info));
+			return DMUB_STATUS_OK;
+		}
 	}
 
 	/* Restore original inst_const_size and subtract default PSP footer size - default behaviour */
-- 
2.53.0



