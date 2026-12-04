Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388595;
	b=ObpS/O1HD5KzYADQnRzJhNRnX9o9XKnZt0Oj2yJHIDku86zWfieIlkyvKPsBi4FPeX0Q
	 CKFh5tbVQk0VtieHDlHIkdqsGZXeuJmQdO2z4zIgpK48wobLqz0pmQ1iO4tkRBTHsS2Nu
	 p64WxbFEJS0qwea5bRoHp8V932ewwu8eTr4wACF4MrnpDvW5YA2DiKjmvKJcgAsKL2UnB
	 cQAidkzmbokB32kmI/c/ibUuuif4MI7ww1hg7o7J4ftCh29t20vTCUuUfVAXpXxBs468r
	 JI2K9Cf+Oo74VAUMv0uTcwbfHphOTpHpHZbkuqFfpWbBBvgMdjoXwH6F6vLkKoqCkCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388595;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dyDPWcneEa5Ji+GGaTM5FyWVe+wJaAFsSnn24uniOmg=;
	b=edSD+fgV1qxQTVJFHiVouY5XkfXn1CJWXUdWNDDfptasK1LMVXWX4mP1upJFTn9LXBq4
	 EXPQ6b0sGtIb3tStPVchO3D5NEegpFT8Igg04NQXSEPb4bRxOeeT4thkGfhTlDUqBDiYW
	 4i9d+YXYdQyvOYa2su90YzmD/AUowTfPfP8hCpGyHaH7mtc8wJo8k2+yCBwGwob3MsNvK
	 prELKqq4mZc9sOct8apYlp+KsuaqVL0Az8hlvanIgGc5GUfYU6KgIHLy83nknRfTrMR6y
	 Ec/uD5d7sDl7KuENyVnmKr5JGhnsh8p9LrjXFdkBxm72mZ5rOFCDUbDzAUFYWl/onWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0ckvMasX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B709606A32D;
	Fri,  4 Dec 2026 12:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0ckvMasX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F73A1F000C2;
	Fri,  4 Dec 2026 12:49:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388595;
	bh=dyDPWcneEa5Ji+GGaTM5FyWVe+wJaAFsSnn24uniOmg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0ckvMasX754fTKTk6HIhAR22xoeHZMtcR6dfluDSTzX3WD1DXIHLjRbSfGpSTTKvh
	 020ONzXM6BxHJoUiFEZIrPRCRRb63qbOEYhay+O/ggesBbGcQWN546SrwOmyze6I7U
	 ft8F2pWtMffy9YEES0sb6pQu0Ra220ClE8pOzyM0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Salman Alghamdi <me@cipherat.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0681/1059] staging: rtl8723bs: rtw_mlme: add bounds checks before ie_length subtraction
Date: Fri,  4 Dec 2026 19:03:32 +0900
Message-ID: <20261204100701.647690599@linuxfoundation.org>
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

From: Salman Alghamdi <me@cipherat.com>

commit 88e994c57a79f62d5338231d8d37ee8dd98baffe upstream.

Add guards to ensure ie_length is large enough before subtracting
fixed IE offsets to prevent unsigned integer underflow.

Fixes: 2038fe84b8bd ("staging: rtl8723bs: fix spacing around operators")
Fixes: d3fcee1b78a5 ("staging: rtl8723bs: fix camel case in struct wlan_bssid_ex")
Closes: https://lore.kernel.org/linux-staging/DI2H39EAAFBZ.3KI5NWN02AQ2S@linux.dev/
Cc: stable <stable@kernel.org>
Signed-off-by: Salman Alghamdi <me@cipherat.com>
Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
Link: https://patch.msgid.link/20260513203455.31792-1-me@cipherat.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ adapted to 6.1.y: preserve branch WPS helper-call spacing ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/staging/rtl8723bs/core/rtw_mlme.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/staging/rtl8723bs/core/rtw_mlme.c b/drivers/staging/rtl8723bs/core/rtw_mlme.c
index ac3a08e6727f6..8a83d1fedeacb 100644
--- a/drivers/staging/rtl8723bs/core/rtw_mlme.c
+++ b/drivers/staging/rtl8723bs/core/rtw_mlme.c
@@ -658,6 +658,8 @@ int rtw_is_desired_network(struct adapter *adapter, struct wlan_network *pnetwor
 	privacy = pnetwork->network.privacy;
 
 	if (check_fwstate(pmlmepriv, WIFI_UNDER_WPS)) {
+		if (pnetwork->network.ie_length < _FIXED_IE_LENGTH_)
+			return false;
 		if (rtw_get_wps_ie(pnetwork->network.ies+_FIXED_IE_LENGTH_, pnetwork->network.ie_length-_FIXED_IE_LENGTH_, NULL, &wps_ielen))
 			return true;
 		else
@@ -672,11 +674,15 @@ int rtw_is_desired_network(struct adapter *adapter, struct wlan_network *pnetwor
 			bselected = false;
 
 		if (psecuritypriv->ndisauthtype == Ndis802_11AuthModeWPA2PSK) {
-			p = rtw_get_ie(pnetwork->network.ies + _BEACON_IE_OFFSET_, WLAN_EID_RSN, &ie_len, (pnetwork->network.ie_length - _BEACON_IE_OFFSET_));
-			if (p && ie_len > 0)
-				bselected = true;
-			else
+			if (pnetwork->network.ie_length < _BEACON_IE_OFFSET_) {
 				bselected = false;
+			} else {
+				p = rtw_get_ie(pnetwork->network.ies + _BEACON_IE_OFFSET_, WLAN_EID_RSN, &ie_len, (pnetwork->network.ie_length - _BEACON_IE_OFFSET_));
+				if (p && ie_len > 0)
+					bselected = true;
+				else
+					bselected = false;
+			}
 		}
 	}
 
-- 
2.53.0



