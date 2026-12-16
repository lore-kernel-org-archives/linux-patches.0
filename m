Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437904;
	b=xZQhrgxs8Oy3vsyagrQ5BX2exgMXfErnRmSzL0DpdI1y02WEUa+Ocq1jl8lRR76I+Hz1
	 uepGQUEQzG9G7z5okvEbp6EYvIExTZue5t5JPzQtS86oCPHmfXQ+kbCm4UQoHwduMnpBs
	 aq99zzXa53uuG1UgQxJbz/R26PYYJvZ/d7CFuFyBOKJX3iWOWOu8VQsmaAtaCIgIliuZT
	 PDLZmOS761+Q9TLs2IsoGB4WYQhtgj4CGClYT2XwaRVdNzThmGfjatKFVGzMvuiClXZKm
	 e0dT875RYv+Zt1/s2UxL1tRCGwNuaFCHVOAROzbvE39tBhZyHJpKiJpiDo/yPwz+K3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437904;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XgeHT+ee5xrVikDlsfmCBO7CZEZGfwmoWqrMfcA8FoU=;
	b=Truj+uqrrzBgol2nKp+cKD94WoZhGYo1wp6nsxPLm1KN4HL29HgdxLu1UsWhwzkkVI9q
	 bl6K3djIDyZNygUG6I5YVRSp0mF0LI0s5vJZzZc/8RTR2Eu73yBTyvKEL4YzjKqtgbMdT
	 tAMziDDz7n4kIPBaFXi+Fr4eSrsy5bGL9p7Zz1L3ICizW0emHsdgRs060jw7j67hWDNmk
	 uKZ8RMUU6LcOhLsRN7gzN3MaOxqK4S88mEVmKCi/VJL7NCUPsFJL9DtMno6aVqRThCA1u
	 NNm4XtjDgjnkCHx5TW0ksWPs+mMEd4SRdQJNU5++DW0PDfBOsdHENPZxyskFz24EEcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lWzzRvja;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A02606A337;
	Wed, 16 Dec 2026 16:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lWzzRvja
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CDD81F01566;
	Wed, 16 Dec 2026 16:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437903;
	bh=XgeHT+ee5xrVikDlsfmCBO7CZEZGfwmoWqrMfcA8FoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lWzzRvjav7LK0wXCrnPa6AeEdRyWk6EayMyZS5AgFSjeBurasG+8JNgPA5hCzyU4W
	 6Vq06FzHN+kOEphBcNSniEffCrB+1H8o6InNxXURN9hf2fw7x1Z1tUF8pbAVGJen8t
	 SaUe88dNy/IbU50Nrq3wCtBYUz97Y8DUN5r/rOjw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shenghao Ding <shenghao-ding@ti.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 153/986] ASoC: tas2781: Fix wrong config count used in fw header parsing
Date: Wed, 16 Dec 2026 15:40:12 +0100
Message-ID: <20261216145333.229831351@linuxfoundation.org>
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

From: Shenghao Ding <shenghao-ding@ti.com>

[ Upstream commit 3bb8ef7119298ae3e24cc787d719dd79b60546e1 ]

fw_parse_variable_header_kernel() iterates over tas_fmw->configs[] but
bounds the loop by tas_fmw->nr_programs. This causes out-of-bounds reads
when nr_programs exceeds nr_configurations, and leaves cfg_size
uninitialized when it is smaller. The offset adjustment for skipped
configs makes the same error.

Fixes: 915f5eadebd2 ("ASoC: tas2781: firmware lib")
Signed-off-by: Shenghao Ding <shenghao-ding@ti.com>
Link: https://patch.msgid.link/20261209120843.810-1-shenghao-ding@ti.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/codecs/tas2781-fmwlib.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/tas2781-fmwlib.c b/sound/soc/codecs/tas2781-fmwlib.c
index 8ffe2450d1352..ddffbf17152f2 100644
--- a/sound/soc/codecs/tas2781-fmwlib.c
+++ b/sound/soc/codecs/tas2781-fmwlib.c
@@ -844,14 +844,14 @@ static int fw_parse_variable_header_kernel(
 		goto out;
 	}
 
-	for (i = 0; i < tas_fmw->nr_programs; i++) {
+	for (i = 0; i < tas_fmw->nr_configurations; i++) {
 		config = &(tas_fmw->configs[i]);
 		config->cfg_size = get_unaligned_be32(&buf[offset]);
 		offset += 4;
 	}
 
 	/* Skip the unused configs */
-	offset += 4 * (max_confs - tas_fmw->nr_programs);
+	offset += 4 * (max_confs - tas_fmw->nr_configurations);
 
 out:
 	return offset;
-- 
2.53.0



