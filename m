Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911063;
	b=B6Cvk30BZ5VCwepYe3i6irQxvpnD9n0IrWbWupKfEDOdvoGQ2L5chofKPwnIWzMbhV35
	 y3V9OnTZJ9ZTdHQLW5W3k11cfhTFF0m0Qt+ukFm3PX0LlCmFldIbM4LrY7lu0OyJvyIg8
	 Zyyu32u64JMztZyaI2pU2qeSUFzfe+6Ner5zxu9eRF5C3GWSYM/s7jLfAeGGv2RvmmjPf
	 99WWiT1enLXmfraKSiEGl8x6UA9hvd2yulY87cJSGZY34zhGEuGdlkyD1mmPfXkTV1Eoz
	 Rhs+lVWaITgEA2wurhA9go4wdh0+G84dUKFjNip3pY/unVwWQrxS/Xr0YNyrur95viQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911063;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FjFWPWFIj57M9ofr2NWQLgvVWP5H/AFojtSgH1Gh2Ak=;
	b=32stkCYp4C+hxFZYto31bTrxJ/WHar2jW6fF60cY0Wb7VeTWcFgR4blatAqC75cn03SZ
	 Y263eRZF5A0aEt0KrnUeyO4QngPLsI/3wqCOJaofX/v2wdP3EGVPQXGBdlyHtUL9jhudW
	 frP5/lYT8tSOWgWFRUGhovi5rMF4DJTaWgYnxDZrVKNf9rBGm0CU0woScysrwFYz27E35
	 oZd5Gix7x48Is2nI2G5DRuKPcIZLV+R4RCvqrCV6z+NORH8dTTxBjn55H/rlgrTZjhoKF
	 HGFd8ryeKWhfQjHRcDKOrY2E3uYyye4Z0McW/QOTq0BP03HcO3IKfu50eVS1WMxo9Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Dbjy/yg3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DFC6606A31D;
	Thu, 10 Dec 2026 13:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Dbjy/yg3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 912D21F0092B;
	Thu, 10 Dec 2026 13:57:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911063;
	bh=FjFWPWFIj57M9ofr2NWQLgvVWP5H/AFojtSgH1Gh2Ak=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dbjy/yg3JAaNA2fdQi6kZb4D9dN0GaxswbgNhtScMudvh7TXIMY7zTxkVnhJkIcGq
	 L1PWYZ896LyIZcCRgR1xnRtVjQm7lLYYFdy645+1WIUWxG4WxCoG6jBUrFNBMV8aH2
	 kJiTbTfwWX16lPLgliVDJbJaPqXSTMLgXnDZH/II=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stuart Summers <stuart.summers@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 335/509] drm/xe/configfs: Fix out-of-bounds read in parse_wa_bb_lines()
Date: Thu, 10 Dec 2026 14:38:02 +0100
Message-ID: <20261210134032.230479825@linuxfoundation.org>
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

From: Stuart Summers <stuart.summers@intel.com>

[ Upstream commit d271007c14df6c3d712cb4703621d65d79663655 ]

The outer loop advances the cursor unconditionally at the end of each
iteration. When the last token of a line is terminated by the NUL rather
than by whitespace, e.g. "echo -n 'rcs cmd 1'", the cursor is already on
the NUL and the increment steps past the end of the buffer, so the loop
condition reads out of bounds. The leading strspn(p, " \t\n") already
skips the line separators, and every iteration consumes at least the
engine class token, so dropping the increment keeps the loop making
progress.

Fixes: 39ac06f70062 ("drm/xe/configfs: Add post context restore bb")

Signed-off-by: Stuart Summers <stuart.summers@intel.com>
Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Link: https://patch.msgid.link/20261130232438.584409-12-stuart.summers@intel.com
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
(cherry picked from commit 999f1beb660d95b51da14717afe83ec3464438ac)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_configfs.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_configfs.c
index 052cce9621611..eecb0c8f770d1 100644
--- a/drivers/gpu/drm/xe/xe_configfs.c
+++ b/drivers/gpu/drm/xe/xe_configfs.c
@@ -734,7 +734,11 @@ static ssize_t parse_wa_bb_lines(const char *lines,
 	ssize_t dwords = 0, ret;
 	const char *p;
 
-	for (p = lines; *p; p++) {
+	/*
+	 * Each iteration consumes at least the engine class token if it doesn't
+	 * error out, so the loop always makes progress without advancing @p.
+	 */
+	for (p = lines; *p;) {
 		const struct engine_info *info = NULL;
 		u32 val, val2;
 
-- 
2.53.0



