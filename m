Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911708;
	b=QKPV1gxpDlzr7bWPvATIyO0wFheoRFD2yYDDC/yV8AHHcALaG1t05y3V2MamAGQSugco
	 Y5PjZhFP+Xn5PgXo2XTYV5D5ebmKyiQp/blf+HJH3sQwCcbEdDOXl1ad2LlbkBCHDsS/+
	 c+Cx2D72a3ALDoo7jB5vGOza/ByCC3ZmCsmP98aWAK5Z/e3/LP2XN8JnXCzf2RLYdQLh1
	 Ig7LIhBqlg/hRh0OkgGbCdwz+wLkay9uBf6BttsqnJ9JYj65utl+k7gKt/lTBjNugEtqZ
	 e8+9cELhwYODSBPGl3rmh0dP+qluc/bcDwIF6o2LGvhGncJNGmfkkWjuCXG/7OQrdgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911708;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jzrz8U4HUXGk2+v2WTwGPFvFvTXlu11wN27GmLMBT94=;
	b=gebPWgN6Duy2K3fBC+tKCz3HTy1KBFb+WwQHNijVyzt+f9D4gCAtnWg3ek0t0Gdrtb/X
	 qb01nFG5A1GbG9dPzyvMGxl695dBIQgPlbipZ9Pru2sEETML8arpnaCWYeMCDMbJUS3ua
	 WwYlmXzNpFsht6Z4BMkK4CDy83XHLTOsJn94yMDY7KtDRGs8Q9crgqn2vmj3GAWqv6Qwu
	 DR48U5O0E/YaIKLIlbcbQay6wnZDcM9gsIzNkrwCbfil4GCVwSv3bCoL6bSW8sfYYD1og
	 hrRBFw9p2hJ0Cz/Eenrhpc/l02acUXeiHdwCcQnS13ukkHGQM5h+3CkzTg7O5nZUmIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lKyeUcEi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DACD8606A33F;
	Thu, 10 Dec 2026 14:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lKyeUcEi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBBC41F00A07;
	Thu, 10 Dec 2026 14:08:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911708;
	bh=jzrz8U4HUXGk2+v2WTwGPFvFvTXlu11wN27GmLMBT94=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lKyeUcEiifsw4L5SlLGCRUemtui11xRHIuvg4k74goyQcGxb3N2uKMs26UYx4KWpU
	 r+9l3+gmb/JK2SSxs/RPrCJOZMYDSky3cPiCdXSuynDaDxaM/UNgAz9LMni7NGzo/9
	 YoxjYxyYgkYuw5iXKqnbjNxRAnbE65FhXiXn+guk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hiroaki Yamamoto <hrak1529@gmail.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 054/588] wifi: rtw88: Add BUFFALO WI-U3-866DHP to the USB ID list
Date: Thu, 10 Dec 2026 14:32:06 +0100
Message-ID: <20261210134033.419149247@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Hiroaki Yamamoto <hrak1529@gmail.com>

[ Upstream commit 8adb609f645b42148c14989066a971bbb5f3587e ]

BUFFALO WI-U3-866DHP (0411:03d0) is based on rtl8812bu. I locally tested
this patch with a retail sample and it worked fine.

Signed-off-by: Hiroaki Yamamoto <hrak1529@gmail.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20251031111641.33653-1-hrak1529@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/realtek/rtw88/rtw8822bu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/rtw8822bu.c b/drivers/net/wireless/realtek/rtw88/rtw8822bu.c
index 44e28e583964c..2769b86ce1b2a 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8822bu.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8822bu.c
@@ -79,6 +79,8 @@ static const struct usb_device_id rtw_8822bu_id_table[] = {
 	  .driver_info = (kernel_ulong_t)&(rtw8822b_hw_spec) }, /* D-Link DWA-T185 rev. A1 */
 	{ USB_DEVICE_AND_INTERFACE_INFO(0x0411, 0x03d1, 0xff, 0xff, 0xff),
 	  .driver_info = (kernel_ulong_t)&(rtw8822b_hw_spec) }, /* BUFFALO WI-U2-866DM */
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x0411, 0x03d0, 0xff, 0xff, 0xff),
+	  .driver_info = (kernel_ulong_t)&(rtw8822b_hw_spec) }, /* BUFFALO WI-U3-866DHP */
 	{},
 };
 MODULE_DEVICE_TABLE(usb, rtw_8822bu_id_table);
-- 
2.53.0



