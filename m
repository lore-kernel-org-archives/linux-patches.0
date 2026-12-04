Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386478;
	b=Ir3DNj8WPDShg+i0o1Ufc/ccqZ6a7HM2+eVUeOFvL2hhEQJKT3PqX0V8QSIoIYe5jygi
	 aTFTNI7xxVnCj9SCc6nJ0rQ5g2r84epeWQn45Qysr1UI1wYvvI1tRjjn6x5jtvtYXns/2
	 JZfA1SieyxAIbBN4rME744cpgnZArQkbpveInjerI0LECuwsUFGKECKNjkXmEy2f0LL7a
	 k7YGLghSj5wMThR94103XSFmD8K3vMhFHgPs9yunWBgbtosQqvuY9/aFm+Dk62iD9sbTU
	 L6DEdQ3MbMoLm5e5E37e+RvBOF2l8w0Et8qmDXWmXBZE6Z44oD11TccS2Cu+JWrnGAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386478;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fyhSv9vB4kSx1y2mt1ttgZtRCOjLZsDeoaG3GjuBZz0=;
	b=37dcwMkA7xP36RNG05MA+3xsxri8YKgc3AlleVwFcIRQOIKR+xWyCJvq5iLnewcQBmff
	 Mghdy4UvOoxvgByELb1gUsz211Ar/x0ziywkX9Az6BOWoIZdRhWZYzB5j5rWDjBtTLK83
	 hnIZuG3JDGLTFS8LerQ6c9g5Fg4ITKyTFnDtI2TP6rY55AXYvZ1w1NpEzBtzTVDkaVum3
	 fI3igwArfWzvX3t1VidshRmkvY3BIQoH2ely+fmEx8Ac/KAbed+nujstcLFGE1XxsqXLy
	 BhgGg+5haQlK543JkwfUxTnUq+4iEn1BwcSzdjOx5uXp4GcpuIp19rvs+PKbU13YSlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WdKI70s+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF8E606A322;
	Fri,  4 Dec 2026 12:14:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WdKI70s+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8D111F00935;
	Fri,  4 Dec 2026 12:14:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386478;
	bh=fyhSv9vB4kSx1y2mt1ttgZtRCOjLZsDeoaG3GjuBZz0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WdKI70s+chIl6YnKRU3+7RlIP38ZIJ0CSgQZKS5Qube/ThRz/mcnUJpA+xi2unFVP
	 L2wG10C+u8jn7TolvtrGetGSDKRjOlRTBjnZN/daskyETYfIsdwibkqmL4sFrsRFNu
	 WW6KOFzjc0cvnL8it2PTKO8QPVm9wfgtT8pGPrWo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Simon Horman <horms@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0978/1167] tg3: Skip management FW version when APE firmware is not ready
Date: Fri,  4 Dec 2026 19:06:45 +0900
Message-ID: <20261204100727.672703190@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
index 682c1420fa5a7..a5777722c527d 100644
--- a/drivers/net/ethernet/broadcom/tg3.c
+++ b/drivers/net/ethernet/broadcom/tg3.c
@@ -15913,20 +15913,26 @@ static void tg3_read_mgmtfw_ver(struct tg3 *tp)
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
@@ -16005,8 +16011,7 @@ static void tg3_read_fw_ver(struct tg3 *tp)
 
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



