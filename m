Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389265;
	b=NMTbTeEC1t05z71jeKeATzPUE2HtdPNobpFrp4gsJTKx0KF1co/n8ZpwWc99m4OqJvPr
	 JESEN+klp8QKXt6ExwvB0ULtpMQaxvKnSswnvG5GT26N5pdV7f2FzgM9+k0d1FTK4JiKn
	 ZTRf9pKCfL0vRJGDsVh5Ty8mckdeY7Orwlj6TdIJSo3vN4Vw04jvKqygnkQq2nZA8OEWl
	 13Rhf7kZ1xRKp/wpe8ymJ5g6b0HrctBjtYrR1bld5CEgjphKGk2TZs0ZCX40nokqPseBZ
	 fYx5c6A1RACF8D9sykN4zJcqY6ARl9ew+8D8BeoaDJLXhpW0xS87n9rUVo3kLad6eLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389265;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o39jmzB3WKwD/d95ZQYTnm3u+Jlow/zp/KbyyYexJSc=;
	b=p9tYGrsFw3B6aTsSTuJbbOWQIa1nEX56QK9CFjC6iqoJAkHUie1tJ7NVCsPclHQaU4EQ
	 st/Yo23WY68IOqRk/+qw9FS74N+oE94D7YtRWAgR3I1evUakHU9+8C9/5C5R+bzNN3yxn
	 E7rW1BUqOLcNkyH/T5tpKEJKFGZE3419EM+wVj/dIehsylXF0jQ1yR5KeOzKXjngVi9pY
	 j1fbAdJc0DQZyKm4jYiDsjSwCAt/RP8cEmjZI7TStELKxnpU9UyuwqJ2ttsvxOzzM6H5E
	 gIAySU23fJ28XlIH6urA662h7uYIDKK2aS+oK691PgTS/miFf5V4XR1Fc70vboUbxnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y6EldW3Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672AB606A32C;
	Fri,  4 Dec 2026 13:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y6EldW3Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D95731F000C2;
	Fri,  4 Dec 2026 13:01:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389265;
	bh=o39jmzB3WKwD/d95ZQYTnm3u+Jlow/zp/KbyyYexJSc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y6EldW3Q9K+AtwAavw5BHTlS1WGO52Jjn7RVht2vimF1RNgZKfhvAYocseM+kBIhT
	 djpmOph41u/qJOMNABQwEZUtoPWv2Qywz20G1oivwOdO1zc0tnlRl5Upn/G+80FdmK
	 YsB77GBYz4J7v2oURm8XV4aw6KIhP5o6nrA4VOog=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Simon Horman <horms@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0890/1059] tg3: Skip management FW version when APE firmware is not ready
Date: Fri,  4 Dec 2026 19:07:01 +0900
Message-ID: <20261204100707.063527486@linuxfoundation.org>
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

From: Pavan Chebbi <pavan.chebbi@broadcom.com>

[ Upstream commit 70e57e1255e06fd7a22d45dd2bf854200fcbd575 ]

When the APE firmware is not present or not ready, for example when
the NCSI component is missing in the NVRAM, tg3_read_fw_ver() still
calls tg3_read_dash_ver() after tg3_probe_ncsi().  The signature and
ready checks that tg3_read_dash_ver() used to make were moved into
tg3_probe_ncsi(), which only sets the NCSI flag and does not stop the
caller.  The driver then reads the APE firmware version register, which
holds no valid data in this state, and ethtool -i shows an invalid
"DASH" string with a garbage version.

Make tg3_probe_ncsi() return whether valid, ready APE firmware was
found, and read the version only in that case.  Otherwise just report
the bootcode version.

This was seen by a user on BCM5719/BCM5720 with no NCSI component in
the NVRAM.  With this change, ethtool -i displays only the bootcode
version.

Fixes: 165f4d1cb3d7 ("tg3: Fix the setting of the APE_HAS_NCSI flag")
Signed-off-by: Pavan Chebbi <pavan.chebbi@broadcom.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/20261118105408.1076095-3-pavan.chebbi@broadcom.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/tg3.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/tg3.c b/drivers/net/ethernet/broadcom/tg3.c
index 81e241296ad33..64338c55c751c 100644
--- a/drivers/net/ethernet/broadcom/tg3.c
+++ b/drivers/net/ethernet/broadcom/tg3.c
@@ -15918,20 +15918,26 @@ static void tg3_read_mgmtfw_ver(struct tg3 *tp)
 	}
 }
 
-static void tg3_probe_ncsi(struct tg3 *tp)
+/* Returns true if valid, ready APE firmware is present, regardless of
+ * whether it advertises NCSI (it may be DASH or SMASH).  Sets APE_HAS_NCSI
+ * if the NCSI feature is advertised.
+ */
+static bool tg3_probe_ncsi(struct tg3 *tp)
 {
 	u32 apedata;
 
 	apedata = tg3_ape_read32(tp, TG3_APE_SEG_SIG);
 	if (apedata != APE_SEG_SIG_MAGIC)
-		return;
+		return false;
 
 	apedata = tg3_ape_read32(tp, TG3_APE_FW_STATUS);
 	if (!(apedata & APE_FW_STATUS_READY))
-		return;
+		return false;
 
 	if (tg3_ape_read32(tp, TG3_APE_FW_FEATURES) & TG3_APE_FW_FEATURE_NCSI)
 		tg3_flag_set(tp, APE_HAS_NCSI);
+
+	return true;
 }
 
 static void tg3_read_dash_ver(struct tg3 *tp)
@@ -16010,8 +16016,7 @@ static void tg3_read_fw_ver(struct tg3 *tp)
 
 	if (tg3_flag(tp, ENABLE_ASF)) {
 		if (tg3_flag(tp, ENABLE_APE)) {
-			tg3_probe_ncsi(tp);
-			if (!vpd_vers)
+			if (tg3_probe_ncsi(tp) && !vpd_vers)
 				tg3_read_dash_ver(tp);
 		} else if (!vpd_vers) {
 			tg3_read_mgmtfw_ver(tp);
-- 
2.53.0



