Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432931;
	b=wnqbjqm4e1u0auoKqNVcvY2gk+Tc6g85RAze+PU+AtMden31jp4lIhjW0NkJYpSPQSh2
	 evdXljyDPnISMgEE7go1f78Hwt3s60f+WpKenjlo7Ur8OIaPfcARkrVoYpefqR0nF5mk3
	 4h/jXZFlXjNiMy7yO07oUuA1uYtJKC/3YVjbah2/3njtWx2I1O9l8lM+TkA9m23YyJskV
	 0zunMRZVSdlo+5L05AjUoMRdI+ZwZ9q042tH26HUj9Yo8q8Dvv4TIWTM6S2oz1Jn323N0
	 +YM7My+xiRF2IlsxidH9w7rXuw3ExPUOxjKsM1LZW0/CosiOrySScEC12jmdl5otrIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432931;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CMCL/fawkwvM9DEA0psY/T9nDhwDhP7bLxMisFT/mNg=;
	b=1xaA50pNkhLwgSQ8L6m3S9rT5olAkPZIPrY8mdFUuAdMhIt8tXpQaxP+T6I9JM8nHTGQ
	 YVRLYHJI+oy2uM65nA1AwR8uXhoDnmNAYxRNiUMYOWLnUXD0Q50gLqQufW4WnvbI3E+dl
	 GwFqczCm4mUCfaVNunS3O/nCDFGrf+AHAauwrqwyi+zjO87PPF6HcnYwMrIoByoMI72uf
	 VpOzh8qPU9gYCdpIjz99wDyB0dl2bhoPx+NVZ0MmpIjuZZOM0Hgg7rGQC3t5INJQC3z6c
	 GjfRyOlr1rEj+OKWkokJdAqImNSf9w1GecQGexwwwfG+4YDC6qXLDN3YYY7ApndQdew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mvxZMmWa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB5E6606A331;
	Wed, 16 Dec 2026 14:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mvxZMmWa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 062AF1F01562;
	Wed, 16 Dec 2026 14:55:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432930;
	bh=CMCL/fawkwvM9DEA0psY/T9nDhwDhP7bLxMisFT/mNg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mvxZMmWalZgt+ZtStM5BPFps28/v8EkIKxAN0Av+GtFAxSIsw306a84MNZyp+LULo
	 Aaupso1hBB4PcUEgjai3LqldL7xOtUu/zsOQrM5ExstMUeAetX3GClIRKi3EVplSsn
	 igNWzWeI/1dO+phlBNIifz0JtKkJWCJN4Ca4S03g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Viktor Korsnes <viktor.korsnes@remarkable.no>,
	Jeff Chen <jeff.chen_1@nxp.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0024/1124] wifi: nxpwifi: fix hex parsing in nxpwifi_parse_cal_cfg()
Date: Wed, 16 Dec 2026 15:36:05 +0100
Message-ID: <20261216145343.312922596@linuxfoundation.org>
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

From: Viktor Korsnes <viktor.korsnes@remarkable.no>

[ Upstream commit ffcb3bbcfd1d94d0c4cfbb28d8997fddc573f680 ]

nxpwifi_parse_cal_cfg() passes a pointer into the raw firmware buffer to
kstrtou8(). Because kstrtou8() requires a NUL- or newline-terminated
string, it fails with -EINVAL as soon as it encounters a space after the
first byte, causing nxpwifi_parse_cal_cfg() to return 0 bytes.

Use hex2bin() instead to parse each two-character hex byte, bound the
output buffer to the command buffer capacity, and return -EINVAL when
no calibration data is parsed.

Fixes: 73b01e57ed3e ("wifi: nxp: add nxpwifi driver for IW61x")
Signed-off-by: Viktor Korsnes <viktor.korsnes@remarkable.no>
Signed-off-by: Jeff Chen <jeff.chen_1@nxp.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/nxp/nxpwifi/sta_cmd.c | 29 ++++++++++++++--------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c b/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
index 9bfa4aebc3e55..142354b441e13 100644
--- a/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
+++ b/drivers/net/wireless/nxp/nxpwifi/sta_cmd.c
@@ -5,6 +5,8 @@
  * Copyright 2011-2024 NXP
  */
 
+#include <linux/hex.h>
+
 #include "cfg.h"
 #include "util.h"
 #include "fw.h"
@@ -1391,9 +1393,11 @@ nxpwifi_ret_sta_mem_access(struct nxpwifi_private *priv,
 	return 0;
 }
 
-static u32 nxpwifi_parse_cal_cfg(u8 *src, size_t len, u8 *dst)
+static u32 nxpwifi_parse_cal_cfg(const char *src, size_t len, u8 *dst,
+				 size_t dst_size)
 {
-	u8 *s = src, *d = dst;
+	const char *s = src;
+	u8 *d = dst;
 
 	while (s - src < len) {
 		if (*s && (isspace(*s) || *s == '\t')) {
@@ -1401,7 +1405,8 @@ static u32 nxpwifi_parse_cal_cfg(u8 *src, size_t len, u8 *dst)
 			continue;
 		}
 		if (isxdigit(*s)) {
-			if (kstrtou8(s, 16, d))
+			if (d - dst >= dst_size || src + len - s < 2 ||
+			    hex2bin(d, s, 1))
 				return 0;
 			d++;
 			s += 2;
@@ -1423,14 +1428,18 @@ nxpwifi_cmd_sta_cfg_data(struct nxpwifi_private *priv,
 	u32 len;
 	u8 *data = (u8 *)cmd + S_DS_GEN;
 
-	if (adapter->cal_data->data && adapter->cal_data->size > 0) {
-		len = nxpwifi_parse_cal_cfg((u8 *)adapter->cal_data->data,
-					    adapter->cal_data->size, data);
-		nxpwifi_dbg(adapter, INFO,
-			    "download cfg_data from config file\n");
-	} else {
+	if (!adapter->cal_data || !adapter->cal_data->data ||
+	    !adapter->cal_data->size)
 		return -EINVAL;
-	}
+
+	len = nxpwifi_parse_cal_cfg((const char *)adapter->cal_data->data,
+				    adapter->cal_data->size, data,
+				    NXPWIFI_SIZE_OF_CMD_BUFFER - S_DS_GEN);
+	if (!len)
+		return -EINVAL;
+
+	nxpwifi_dbg(adapter, INFO,
+		    "download cfg_data from config file\n");
 
 	cmd->command = cpu_to_le16(HOST_CMD_CFG_DATA);
 	cmd->size = cpu_to_le16(S_DS_GEN + len);
-- 
2.53.0



