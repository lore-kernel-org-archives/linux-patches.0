Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914483;
	b=xDaCQB9bcxCM0MtTUI1kz/+pjJ4AivSIPlRKVC7I9VFrEktVTnXTALyqQYWHXHKZwb5w
	 bCdmn0FQGMWpMRU9VnML9LOQIk92P6ZlPVG0/rMBMvEIg8YcCKkk2ICCj6JsfzVFCylfs
	 JAX+57DSJEqE6Dw+2p868JJtM1ytOc1sQ2gWnjR1I2oIQvS/B2GukZQhF+sSqZbpPpGD7
	 1yIkHnGWLRNMKcvPfNjuTvgXxKFB9777fAQhYkM9/dqM+04QcIU8OxAWECi5g2kKa3nmw
	 hww9c9JOaQdSiks2YbzXyxXQJc+AHBHuoscfSSwZOMisskIE9i5MDY2MvII54lBVAJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914483;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aeephFIAduWhrKK12g9lZns//Boe2f61gcDZ/y9FHEo=;
	b=elv0gIsiqZ4ps0Uy8yWBpY4mTZEJGeh8baUV4ai7iE5oYl/oW3n13moH6I8o90rcLYGo
	 aogcNnkG6dBn9AVy3L+ZdPjyDNGcESkyu1pp2i2YAn29X5cWgY1i0iWleY52/RWmkXUAF
	 xB1t4x9yybudVYa/I+NpJVv+0RwYgfnUk/EgDqNcrdD11fAKCms/cr4dP2KOzaDLXcMlS
	 dGGsedcJMgBnxeEW1XOEOfufVC0pMh0sn+d9lukOMdkXaSHUuQk52wQhmEe2bR1l1gYm8
	 qSnj4IDpijAZIVrb4gG77JQfZX8r+UZ60P4FBReg6GlaexYW/rOw/FzNyI2Isk9EB1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NYFP2LZG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E2B606A31A;
	Thu, 10 Dec 2026 14:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NYFP2LZG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB1241F0092B;
	Thu, 10 Dec 2026 14:54:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914483;
	bh=aeephFIAduWhrKK12g9lZns//Boe2f61gcDZ/y9FHEo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NYFP2LZGge8aaQFEaM4mPbBRFJoCu7H7kOPKtTzRQFxpTUjhTfZUTVQlBdgjk/n5w
	 4E10uRawiZ8kRhdrFj2mx4EldHk+BkBnjwcpZW+OBka+x1M9ryGkHznVWTVHVDWm1Y
	 CV/oywlZoZT9AC3zNVVzPBFwVX4ek9GjvibRNspE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 284/592] drm/bridge: lt9611uxc: report a failed firmware update as a failure
Date: Thu, 10 Dec 2026 14:35:55 +0100
Message-ID: <20261210134039.655826549@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 6973ea2e95d79..7086b0b6bb12c 100644
--- a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
+++ b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
@@ -710,7 +710,7 @@ static int lt9611uxc_firmware_update(struct lt9611uxc *lt9611uxc)
 		goto out;
 	}
 
-	if (!memcmp(readbuf, fw->data, fw->size)) {
+	if (memcmp(readbuf, fw->data, fw->size)) {
 		dev_err(lt9611uxc->dev, "Firmware update failed\n");
 		print_hex_dump(KERN_ERR, "fw: ", DUMP_PREFIX_OFFSET, 16, 1, readbuf, fw->size, false);
 		ret = -EINVAL;
-- 
2.53.0



