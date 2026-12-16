Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442721;
	b=27wodwozIqmdCleAomm+HdcCgaJo+KXUCkQUMx5dYm4MZDn/cl7zslepWvzIWesL5OhE
	 wqlOyzmIeI8cew7ziGoujiSxtmcWxKcKOfxkNe6g/Y3GHMbpkTKLllIBqfx/ScvBXmW4I
	 Pfh/mRxKIx1YqsPpBwmogxXbe3k41EDAGo+HWWY4njnZE721gC6xp63lb+QzEAPYfQho+
	 gXGIpX7DIvPS4UcknBEGCJGZdnE7vJKPdFBQlUo4ThaWqGvn+55TfgdvhVIycd9loQ+m8
	 zcyDm6jFqsbJMHRdAr3+a4AAxmHlRlEXKF1VmwkVLUvsXAF8q8gVclmLhVuefNgOJAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442721;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nznmrMNCTWnySmPAw7aiXDrIuxhf3KhGDKKk20TO3pY=;
	b=Av4SOpj/N+dfh6gK9/77yTmBrOE5myGVaunfx9GWFM3fQKcd0SH3FRvKsOqOP5uo5s2q
	 /+BfPr0MiVC+qJrdH5hS1EBNo5G1faGWCR7kc7ERapeNk5vCxA7y7kZw2zbJRy7nTuhLn
	 gpF8EZr5UMKzfTOelTTNi1N69FRpZfv1De7x1tnxvPGSLiZQCAW2JbD/iwP9TNsXqmqr+
	 TCcAdlxrhjMcSnEB1m78HYXC7M+gebBZL6t6WztEnUZr/J1QfyhjQFdUrhkezZoijvz53
	 EpcPSJcPVB8WffDRQaTN1NfaWz8nSPwe/lO4l6TzlKHmRYnhJlODksatt0ox5hmO/mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="u8kITYd/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A331E606A31D;
	Wed, 16 Dec 2026 17:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u8kITYd/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA5691F00936;
	Wed, 16 Dec 2026 17:38:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442721;
	bh=nznmrMNCTWnySmPAw7aiXDrIuxhf3KhGDKKk20TO3pY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u8kITYd/v9tgpo+lr7gxiUKlEd0rhJErxVCP90vAJ7jpljhowgRejxnKJs1+mt425
	 ODOk4qsQkn/Fq/OV+TJg0PnhmZdSakDVAdZ9ZFxdNj64sIB8Tdi0zI0V1Emd/R86fI
	 S9ioc2Z83ark1an//EHMopka8n9MWXPURbV8tIHY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shenghao Ding <shenghao-ding@ti.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 137/631] ASoC: tas2781: Fix wrong config count used in fw header parsing
Date: Wed, 16 Dec 2026 15:45:13 +0100
Message-ID: <20261216145257.770521154@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index 4b6bed6bf1156..b96f09dd9821e 100644
--- a/sound/soc/codecs/tas2781-fmwlib.c
+++ b/sound/soc/codecs/tas2781-fmwlib.c
@@ -557,14 +557,14 @@ static int fw_parse_variable_header_kernel(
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



