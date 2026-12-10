Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916136;
	b=JWir03rW0szaRdDeyl6aC13aFTSRllPm//T2mmKzpGv4khdAw5y+biKOYmI035ntrP1V
	 qRA6wGUShocXbyVMLkz8KpAzyaTiQHLC7Pl9qWOL8ZZA0NWNvQXSrN7/l7U20g1oht8Al
	 y4HILIbMrUZbnNZOEqxkwhhHZhW4Fmr8/L+Ry7bAl2s12tmqJ9c+QU3kmwnFvAZeg9TEd
	 PsFQquUbibHK818VsYG8nxv4LCmfY6mPs2UOEvUoCAL8lNZO4jUwNfAWUykP/3+HOzvJJ
	 hU55HMfPg99YJ83yK0CPsJOsGQq6wybWeRrL8w8ze+SqWHwDUCZD3fLtYQ2K15vM3CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916136;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=izjMX6XCiS8TIZ+9LVIkc18FfDH/ZRN+iTsk0/jXzdc=;
	b=ZXh0or3s4zEuU41IZhvpKZxr6CXUOAmatoXPGV9zksxDWiJpn4KS1XO3pvBhgb7Y9q6p
	 nQimNshNE2ntgJM9DqzL/9OexVHgdEgowcSsDcwwDaz3YdSrrm4E/W26HjMNmu//JNME2
	 8zDjtiarAfhgq7b/rHxH2apWRO+UQ+1lRZqxlxKKsT19PT+B9lYPRfQlRs84IjmC8Cdx5
	 UC5+zgO9lzx2yN4Vxl74fXPURrovRSQYDk4fHye+YBZS6pr1iSLIPBZjAaUFhuPFa6sH1
	 UeCRV34WDyUkk6VRdONOkNEaMOXHU3OaTg3FfT120VfR32zZBn2Nv7vOelJY+eKvdjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=takv0G9O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDAA606A32D;
	Thu, 10 Dec 2026 15:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=takv0G9O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 143551F00936;
	Thu, 10 Dec 2026 15:22:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916136;
	bh=izjMX6XCiS8TIZ+9LVIkc18FfDH/ZRN+iTsk0/jXzdc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=takv0G9OOuaRms2bVwOHRed+s/rNzzF6fMvu/RIGa3Y/FzUWaOsMxIz6RlvcdTW2s
	 TNSv84yIx3dl3feC8SKlFgK7RBUOaLD47DHOjqXBKzIhQo3t/rYuSFo2F+ZLJC6McZ
	 iYE8CovRJeIDydhNaZ1gOgr6BytK8Ik5VyovEMkY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 224/502] drm/bridge: lt9611uxc: report a failed firmware update as a failure
Date: Thu, 10 Dec 2026 14:36:12 +0100
Message-ID: <20261210134029.155451694@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
index a2caf373d88dc..8ae5e60f2e3a0 100644
--- a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
+++ b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
@@ -793,7 +793,7 @@ static int lt9611uxc_firmware_update(struct lt9611uxc *lt9611uxc)
 		goto out;
 	}
 
-	if (!memcmp(readbuf, fw->data, fw->size)) {
+	if (memcmp(readbuf, fw->data, fw->size)) {
 		dev_err(lt9611uxc->dev, "Firmware update failed\n");
 		print_hex_dump(KERN_ERR, "fw: ", DUMP_PREFIX_OFFSET, 16, 1, readbuf, fw->size, false);
 		ret = -EINVAL;
-- 
2.53.0



