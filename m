Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380168;
	b=ze9LoMICUTXxZi3tHX2idCYA8+TdaXcJLAriA/Mkj7/e2wGOdTCxJHMbwVmDp0rSd1W3
	 3KpChKtQY6nWViiYsUSKNDRCNHOx4jXRF2/dLj5WGcQNlVPXd+BQyKNNxvVYHsevhehvU
	 YYRFaBaSVqeKiz0hckYVDpTBF5uoFlViZ5UPVak9JKYnn4We3C4vsxxhMdVuX8yPuL0Qa
	 e1UBAHQQxKe1/HYuWPrs8ER+y5Phqfa+lro+Fcdh9mD9sVIRN2ToAwYD7+CHJwcSpEXeF
	 6Rbniezin112MobCTns4Rifa1lxmVFxcktIo/LH2vEF1ZEfU2+RcvTl64vQzhkEeBmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380168;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nvvhgRKOPT5D2daNsjLrK599cchjPyNxc8Na0Mkna9M=;
	b=rHlo/qFFR50bX9Ia4Wq0rk5lfF9+ThdLyiv4OtBERtgNse1+OGSTRLYBLCF0Sxrd2199
	 TPr9f7OK4rpKaWklgqbjA0hXkNBT9uI1X9IkVY+EEiaKBXQsjvsQHgRH7QqcJxvqNFNTn
	 K7m8YohaOKNuyo92tjjJmmiyzFkHXh59ndKBjOsQ/0kvp6OICgZHEfgQgIYYU3uuwJfF1
	 zcrtLsq7Sh2AxHwkDQqIjCbGTIjU/nsqP1rPjvtWrptU9A/G+dt9z4XS12Rf8gpDIMdnk
	 9dJOM2HTW0PictHPndxXBMeC1OVAjycfEwbcuOdPxv8CNvLvACjJIsFHg9Y/gZ0FNVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="O2E9+La/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB580606A32F;
	Fri,  4 Dec 2026 10:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O2E9+La/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8CE01F00934;
	Fri,  4 Dec 2026 10:29:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380168;
	bh=nvvhgRKOPT5D2daNsjLrK599cchjPyNxc8Na0Mkna9M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O2E9+La/euXz4e4IZby50ugIJS/dWotFWYHMQLk4hI7k3L5cHAIkFVghdPdGFr2n3
	 eTtrhM2rc2CqsQvShAA7DhIgqmy7L86CggnJDZ5FtFDhAUPWg3Eje7ivSz8c4AN5rM
	 n98C+FjpI594+aM0E7sYeLBXnP3cu1dzleASs2Q0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shunbo Shi <shishunbo@cmss.chinamobile.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 156/742] usb: gadget: f_hid: fix get_req leak when usb_gstrings_attach() fails
Date: Fri,  4 Dec 2026 19:00:20 +0900
Message-ID: <20261204100639.259004785@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Shunbo Shi <shishunbo@cmss.chinamobile.com>

[ Upstream commit f11175ece1250557ec595ea7a2854f0391cab53d ]

In hidg_bind(), hidg->get_req is allocated early; if
usb_gstrings_attach() subsequently fails, the function returns
directly without freeing the request, leaking it.  Unwind through
the fail path instead.

Fixes: a139c98f760e ("USB: gadget: f_hid: Add GET_REPORT via userspace IOCTL")
Signed-off-by: Shunbo Shi <shishunbo@cmss.chinamobile.com>
Link: https://patch.msgid.link/20261117125051.5646-4-shishunbo@cmss.chinamobile.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/gadget/function/f_hid.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/f_hid.c b/drivers/usb/gadget/function/f_hid.c
index e29e7d1da924a..53ea214280b95 100644
--- a/drivers/usb/gadget/function/f_hid.c
+++ b/drivers/usb/gadget/function/f_hid.c
@@ -1178,8 +1178,10 @@ static int hidg_bind(struct usb_configuration *c, struct usb_function *f)
 	/* maybe allocate device-global string IDs, and patch descriptors */
 	us = usb_gstrings_attach(c->cdev, ct_func_strings,
 				 ARRAY_SIZE(ct_func_string_defs));
-	if (IS_ERR(us))
-		return PTR_ERR(us);
+	if (IS_ERR(us)) {
+		status = PTR_ERR(us);
+		goto fail;
+	}
 	hidg_interface_desc.iInterface = us[CT_FUNC_HID_IDX].id;
 
 	/* allocate instance-specific interface IDs, and patch descriptors */
-- 
2.53.0



