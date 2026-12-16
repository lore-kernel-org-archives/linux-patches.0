Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433279;
	b=2B1VxO212lO8SL/UnyL63n0unLTqs12CeKb7HnNLyR/X72l5L77Hslifz+Aoqq8NSirn
	 /S3vU2KNlcksyfl/U0Yg1LHfVB5i+stR7OiLhk/JpLTPopmqE71JqAv1oyzSSHT3WzrAm
	 P4XpY/Jo0KxYYvSC/51tDUOdLYA6CpBAA/inPhmrKa71618QQdi6zCdX0TebBD/+UkMHK
	 vaTiX+GjnsJSZxtVbPIKUmxqeII6kyIh4WeedFzmBeL0LliifN0mYQim/AkYR9OaiY7LL
	 esqizWUL4PmKC9bOwaUzb3ikXIsFecXpPm3ue6xREFRyDL3bPqH5b1EWmA+Z/3liyJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433279;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aFInbNxRWzgW5jbwWk4kPa/xdCa7s25JJKSeEa5BTuY=;
	b=qSYJNocRWiFoL24b/Mww2CKRvsEW9rQ3lWKWdUrzV4HLmjG3d/EcWyWELePIxl2eXzOx
	 0rvAYOjHXJHYGcioP3oJyfVgkBQSWgrccC+2yhkmbuUHtuAfAKY+obK3vimMdkfPoxJBH
	 OSfyk6NvS6I/xETHTUPcmQODpjhwytmRATQIzS7CPqU5HIQv+AHvA7i4408d62fCObdiA
	 ffGENy8gRsVerVd4voWZ3DSBJAqs4Rk+2+qVIZDp8HHii0K/Jo7e2yvVEAdH9rG52Go3r
	 vE7hW3OpOzLvcyoFpZqB7ZavDuMUx8NX36yuGFbexxLJkcI+mHYrA1L/Rr3eyhYx2/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="1LPYg0E/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76BB7606A31D;
	Wed, 16 Dec 2026 15:01:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1LPYg0E/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C17C41F00936;
	Wed, 16 Dec 2026 15:01:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433279;
	bh=aFInbNxRWzgW5jbwWk4kPa/xdCa7s25JJKSeEa5BTuY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1LPYg0E/PEuvEiUx3fq7TXz/LE8Sj+nmLonWXM7wlA2qWxmxcusPjPNwrq0gRbkQb
	 m66nK2gFlIk8vKMj9M8eLckTUPpahCytdbafHkq/HmOrTs4z1E/TT9JxhzoEdyhXCN
	 Tmit30MV9c5abtD39rXhFNy5g/jr6OHjtQWKYJ6Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shenghao Ding <shenghao-ding@ti.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0147/1124] ASoC: tas2781: Fix wrong config count used in fw header parsing
Date: Wed, 16 Dec 2026 15:38:08 +0100
Message-ID: <20261216145346.264506380@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
index c2f79c18fcd59..209de6d7dc042 100644
--- a/sound/soc/codecs/tas2781-fmwlib.c
+++ b/sound/soc/codecs/tas2781-fmwlib.c
@@ -861,14 +861,14 @@ static int fw_parse_variable_header_kernel(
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



