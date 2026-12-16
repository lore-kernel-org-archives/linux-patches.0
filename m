Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440976;
	b=NPjAJS2jD1bbseFJ3zDL/x+eQidqfxSUNUrnXqG3BIWWCCJtsXGTeQ/revBN5DPgpnB6
	 J3BiSnxazqVREcmLvX4L9+2BdktCTLSeAI76FN17ES3UBeCKD/eH+3+QGdOdmjh61ff5Y
	 tEehjP4yq7cqZ3OBl9DhjjFBrjPR1tAFX6X5onTRRFGoxKiijfduiZLwqNqMJRtteolz7
	 jj8OjHWMtVs4cj46RQTQlhs69QuQYRDu0K12eH4LrVlvvqW1M4Ey/fRBVINWSZcyCUOPH
	 uUhTu31SNqELEtpsoi1v+NI2iyNglnDmAboO6JOPcqKE5Exdnt8//e7I1nNMlGdyeig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440976;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lGfwRMgQ6JqG2uhxF+3jZc9GRI+2cgi8ZJOvfHVlevs=;
	b=TLGSDtnT5E7kw+fBln4H8UCqe4+VKUysQQSGgukmBS6DLvqZL3ZM+8PIRwZQwyb72UIH
	 T+m0y2RrzNmC15KlXQWLrhy7/nHu2Txor/mGlAW9PqGgV7hXX535pS+56HWQ2L0ESx1Pr
	 NnqkEQzmpPizM6VE7igHEE0CdmpBecep8tYTDXaKb1+BrPGt9oivHioA+Lu2JFh1Oeub0
	 Fs4L0W/muY3e06w1OTMqenmd+S3rp4AZd2Kx/PsIDrHRMvi5Wl6S/Wx/GxC3m9Fea3JHB
	 Ok3MjbSotsDD7s2MQ3qYqFEmXgHyLgBB2J1c61rfiC+oh4BMGU1XSQaRehxcdzmkS0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y06SPeNH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C46CB606A320;
	Wed, 16 Dec 2026 17:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y06SPeNH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21ED31F01565;
	Wed, 16 Dec 2026 17:09:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440976;
	bh=lGfwRMgQ6JqG2uhxF+3jZc9GRI+2cgi8ZJOvfHVlevs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y06SPeNH2BozZoC6iYixB4jGxfGnU7sC9kH/AZAZo5wQ0EinL9rMbwxh/fEHWhDGn
	 AuQzFwmQR6WZU8Ow+Yc2K0IrTvAQFlZ056kouguiTbWo9udGZGdJmapCnn6trHvmhG
	 lR1hTKg9s7UmRBCsEsCbpsF3p5EOi8BByMaAf+tI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	kernel test robot <lkp@intel.com>,
	Luigi Santivetti <luigi.santivetti@imgtec.com>,
	Gyeyoung Baek <gye976@gmail.com>,
	Alessio Belle <alessio.belle@imgtec.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 259/747] drm/imagination: use appropriate poll function for non-iomem
Date: Wed, 16 Dec 2026 15:45:29 +0100
Message-ID: <20261216145312.858434109@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index 077d2651798c8..fa30695ef2e14 100644
--- a/drivers/gpu/drm/imagination/pvr_power.c
+++ b/drivers/gpu/drm/imagination/pvr_power.c
@@ -53,7 +53,8 @@ pvr_power_send_command(struct pvr_device *pvr_dev, struct rogue_fwif_kccb_cmd *p
 		return err;
 
 	/* Wait for FW to acknowledge. */
-	return readl_poll_timeout(pvr_dev->fw_dev.power_sync, value, value != 0, 100,
+	return readx_poll_timeout(READ_ONCE,
+				  *pvr_dev->fw_dev.power_sync, value, value != 0, 100,
 				  POWER_SYNC_TIMEOUT_US);
 }
 
-- 
2.53.0



