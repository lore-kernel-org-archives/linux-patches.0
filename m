Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912367;
	b=tX4b4doqWT8/3hWHxcIDzrAHIPTB+6GdMTQjiqaVfwzzKInYMFijEQL5F5pjH3290li3
	 z9RDcpL+n/GZYq8Y3lxfZ09Evi+oT2nDcTfDZEMvEB7OGURBfGuaTdSTltzxsdPyEe//a
	 AWD1XQOkxdZdXORz1IKhYqCYDOjF9Co/XAF9sreppTj+nPnr71uuKflqoHeRCoXbJKPOS
	 E5+zgyvJQtNheBAiD/WyPHZizBMwQlFcJ8OOJoxIgs4BqnImoFiRzFdz+TF5doX8YJbGy
	 xAI2LYuAx7/5lnK8l4qD4B6vpXe1EkrvOTEDGHhdV25xlwLJCO7IZGUr60o7JD4cnkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912367;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6EDpYUJDQIvWmNzohlzJqhXvW+0Kp8vvwSCROfBHiVg=;
	b=r4A9pbLM3oQ6cQzn7gsQKO2hXWU4FiJLbw6fg6vFoiEJZVHaElgDEcfAWOQ5EWheJAIe
	 KZz5NWbxQnI8lBXhuiyuZ8mRMYvdc91Y/6SftJWn3PS+5UtTBd47Er2cxv37pe4B4t/II
	 9lWEadOxB4DdhRFkQsbR5wWwL01IAgkah1+lVx68xe235inw5+VDRGdXXFKjfJmpsa61m
	 LsFFAw1PsUz1F5k9nNw/LNbrMmftoVb+d3ZobbAOds9lj2ZHSPbSyrM1hbv9/fkLZQ+H7
	 Z1X/Hs/XP+Ekb0GLV18Cf9M9tolnwvxTFeC6aFOqH2lQ4ub24Z8w0CZNx+4WGYMXDhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gWMjAMt6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34E8606A329;
	Thu, 10 Dec 2026 14:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gWMjAMt6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0327F1F00936;
	Thu, 10 Dec 2026 14:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912367;
	bh=6EDpYUJDQIvWmNzohlzJqhXvW+0Kp8vvwSCROfBHiVg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gWMjAMt6PO5Kzv3FUJ7rdntAGaTf0tkpO7OAJANCBi9pG+l7eWwqreEcaxwoE6bSM
	 tmqvSU0G1EGWP9exyADS4mw0gGgNeEzHqPATi7JA6jZZ+BB69wf74WVuuZcUy4EHPH
	 slfFOanRHgDBtNSUm0sFQmuUyN1CEcCMjOv7J3QY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stuart Summers <stuart.summers@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 289/588] drm/xe/configfs: Fix out-of-bounds read in parse_wa_bb_lines()
Date: Thu, 10 Dec 2026 14:36:01 +0100
Message-ID: <20261210134039.490038751@linuxfoundation.org>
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
index 08f379cb5321f..8beeac51aa0ef 100644
--- a/drivers/gpu/drm/xe/xe_configfs.c
+++ b/drivers/gpu/drm/xe/xe_configfs.c
@@ -550,7 +550,11 @@ static ssize_t parse_wa_bb_lines(const char *lines,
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



