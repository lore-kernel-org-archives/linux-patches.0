Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911024;
	b=yHXhRBxp/A67GN9Me6KZBgsM1GckxJ7EK49ZNNgwFgC8A8d+unAdKVm7Rn5tvP0pNpLM
	 8iwMAHzKou83QSEqLVtHazjD6tKmLYLP+48g/xfQLVIv3Khjc4cwYOrX7eITv8ElmNkMN
	 EFBeGCfT1C46TCL9MxRdn7rhPwL6TcCKIeGk6WqwAQAZpr5CWAnMRL28m3zLito7Y6t5h
	 knRd8i/BlrUU2YChyu4a4ZXnVIT07Rvb/ecWBHQwlbBeUEids0kW+sRA7ED5P6s+uwC0f
	 EZ819KrBp1XkNBnVU0sq2os0VkumKBmlSJGNw6fUJjJUKYrEj0XQnLKsNV7LFpEGAJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911024;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FIxjGj1kfO0k0DW7Fz5v6odYN8/q8shqU7YPCI5MKI8=;
	b=pkc6mTY0oJwjLY4aYCH55oATeypDM/7Cw3D9ab0K9/asA9OK/OfxhNL06llEDnrWAbkH
	 8kp86xt32W5pR/epTGiuIYtJsnC/swA6/CSJjCYDhSZOxAuJCN7qCs/n2GCTgrSuqeXLj
	 O353sULLp1X4IimbGTVbSuhQXUL/kwTPA2FTaFQNx9iFvjGqtb4gb08ZMz/MeAmzu4pAa
	 SfKcuYfxki4C7Xd0Q1UVaFGA4AZ0fYWLUXOTKlxiHUXt88QoAlc/oG3X1Nvq+Iy6qnzUP
	 PFBMhj5B0oCkM3PVE1h3p8464umhgfNJGmYE1FWsrZaJTholb7uK8jR3+gBJa7qC1HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QIENagno;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E7D606A31A;
	Thu, 10 Dec 2026 13:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QIENagno
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50B151F00936;
	Thu, 10 Dec 2026 13:57:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911023;
	bh=FIxjGj1kfO0k0DW7Fz5v6odYN8/q8shqU7YPCI5MKI8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QIENagnorpZhxLGsDuBFPerFKvyUpum/kuaZLEY/16s0sihnzRW+JCAfhTO6BO27P
	 feDd68huypMqAa3dSCZYGVo/Pswjk5BUCo/XTjY2Tp/yl8GUiSBRvPI/wJg7laKRXq
	 piykNtDhjI5jFdZdgUKVcj12NB5tupb6SFNfDdGs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 319/509] drm/bridge: lt9611uxc: report a failed firmware update as a failure
Date: Thu, 10 Dec 2026 14:37:46 +0100
Message-ID: <20261210134031.809317471@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

[ Upstream commit c8b47ff592436c2dabd8001c6a5e653f80a40e64 ]

The check after flashing is inverted: memcmp() returns 0 when the read
back matches the image, so a good update is reported as "Firmware
update failed", with a hex dump and -EINVAL to the sysfs writer (and a
failed probe-time update for a blank chip), while a mismatch is
reported as success.

Treat a mismatch as the failure.

Fixes: 0cbbd5b1a012 ("drm: bridge: add support for lontium LT9611UXC bridge")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Link: https://patch.msgid.link/20261125-b4-lt9611uxc-fw-verify-v1-2-7aed8dec8018@oss.qualcomm.com
Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/bridge/lontium-lt9611uxc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
index d417e6e10fc80..a943046a40425 100644
--- a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
+++ b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
@@ -691,7 +691,7 @@ static int lt9611uxc_firmware_update(struct lt9611uxc *lt9611uxc)
 		goto out;
 	}
 
-	if (!memcmp(readbuf, fw->data, fw->size)) {
+	if (memcmp(readbuf, fw->data, fw->size)) {
 		dev_err(lt9611uxc->dev, "Firmware update failed\n");
 		print_hex_dump(KERN_ERR, "fw: ", DUMP_PREFIX_OFFSET, 16, 1, readbuf, fw->size, false);
 		ret = -EINVAL;
-- 
2.53.0



