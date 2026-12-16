Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438197;
	b=RMNpeOEiDLjnMUV7cWmuWWAJ2RMzfRY9kdm2wQenrEAVm69aD67utQCxkKbl6UCbGHx3
	 Sd3SNSz8Ekco25nZv4Gyy8aKyvRG4UCa0j+39OX6XiXYmup6tXrXnmU/oaa451wHFF4Yw
	 qZkp0z3m+gM6W48onACiuN6MWPxmkGQ2GmES1nNCVC2WjhcpMXkJuyQGk7EilFOt+7Ifx
	 kiHUH113BufLIyzVQFvWsd+hlhwD0oL15Fiy/A73Z4kETUVL2Fz7jJ5yP+nfYUg2GMr/r
	 5FMg1rtuWcJ63B5CgXebO9fS2hGYEw72a1kiLzNgPKqlZygUo7Au5/0lk5IbckP6QsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438197;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ldpsJ2WiuTFbnfsRMwHyMCWwS5b7iiuJROjd5BvFTSY=;
	b=iGewp7zy3O1XB6UwhGbbHcW/C2wqUE/7uYKypBxrgJ3qoSpPiTwMpmLEQt+Ovrqjf/gJ
	 YgG6Zr8jj3yeIq6uIOmWg472HyogmnZtPwets+QYBq2svyzY8/XuJW9EagtbZsyTWhVNB
	 RvFjj474RGqJ9kowbwoISqAaU99F5R2niZMMKGsmjS9Qi6LhZlKgpB6DC1izJQj3qnaGf
	 qYPUoNiUIFc7E8nKk6B6hBxsC4Y6HWgm9iwXhQcEN79Tj6RNuDVPKxT10OxvvCDQhJxJu
	 4faqbPr66D7RBhYI7fYjs0Tb/78vf8MZyrh9h3lJwLkgtjIn2bPSHOiGW6tRnKCXqxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LbvVq9hr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B36606A329;
	Wed, 16 Dec 2026 16:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LbvVq9hr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ECD41F00936;
	Wed, 16 Dec 2026 16:23:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438197;
	bh=ldpsJ2WiuTFbnfsRMwHyMCWwS5b7iiuJROjd5BvFTSY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LbvVq9hrr3kmyKSNKnl/cljO56FHA6mPapADDkl2bZhpVL+BLFtVsxGPcHAZOppe0
	 jrsQCVVc9+auGttfV1HVz3EQWmxR82x4vxHCKNLhvGyA41FWDn7r5huBbLiDMkFjli
	 MJerrbCwMqeEjuKMVpRmJqynPMNgIJKo9d7gn2sQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	kernel test robot <lkp@intel.com>,
	Luigi Santivetti <luigi.santivetti@imgtec.com>,
	Gyeyoung Baek <gye976@gmail.com>,
	Alessio Belle <alessio.belle@imgtec.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 256/986] drm/imagination: use appropriate poll function for non-iomem
Date: Wed, 16 Dec 2026 15:41:55 +0100
Message-ID: <20261216145335.530483842@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Luigi Santivetti <luigi.santivetti@imgtec.com>

[ Upstream commit b1e4074bfd00bc7dcf760c8eeb9b694895e5296e ]

pvr_power_send_command() checks the contents of some memory on the CPU
that's written to by the firmware. readl_poll_timeout() expects the address
to read from to be qualified with __iomem, that is generally used for
registers or memory that is accessed through a bus and other than regular
system memory.

For PowerVR in particular, __iomem is not accurate as the memory pointed to
by can strictly be system memory only.

Fix this by lifting one level of abstraction in the macro expansion chain
and explicitly provide what routine should be used for reading.

Fixes: cc1aeedb98ad ("drm/imagination: Implement firmware infrastructure and META FW support")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/202610302136.3nli2ijx-lkp@intel.com/
Signed-off-by: Luigi Santivetti <luigi.santivetti@imgtec.com>
Tested-by: Gyeyoung Baek <gye976@gmail.com>
Reviewed-by: Alessio Belle <alessio.belle@imgtec.com>
Link: https://patch.msgid.link/20261105-fix-sparse-iomem-warning-v1-1-35c13069f271@imgtec.com
Signed-off-by: Alessio Belle <alessio.belle@imgtec.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/imagination/pvr_power.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/imagination/pvr_power.c b/drivers/gpu/drm/imagination/pvr_power.c
index a7994457900d0..b2aaccd83ac03 100644
--- a/drivers/gpu/drm/imagination/pvr_power.c
+++ b/drivers/gpu/drm/imagination/pvr_power.c
@@ -58,7 +58,8 @@ pvr_power_send_command(struct pvr_device *pvr_dev, struct rogue_fwif_kccb_cmd *p
 		return err;
 
 	/* Wait for FW to acknowledge. */
-	return readl_poll_timeout(pvr_dev->fw_dev.power_sync, value, value != 0, 100,
+	return readx_poll_timeout(READ_ONCE,
+				  *pvr_dev->fw_dev.power_sync, value, value != 0, 100,
 				  POWER_SYNC_TIMEOUT_US);
 }
 
-- 
2.53.0



