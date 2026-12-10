Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912362;
	b=ZHxeYn1kn/ja565xQGfaX7hPRj1zHDGZh7s+OR5B2SkOYOga5LMiMq5hhbmsJnnx4meG
	 T5ZxA9P9jG2i4av1wNAYRabH17S29ILXDzt8Lv0RM7IzsFOI8QjpxYQXpHgi5BPZtZmzZ
	 KF+GTZKqCnsrrPemZEHm5n14k6gMhKmFI9zc/jxECy7uQVHfPPh1QvnIVv5dh9itTPFyr
	 x9LMu+ODkg/1G8oS3lTDapOiTvfSi0Y2q2c8akxdKU/PE+XcfqSD0TdZDybPc+m11qn8E
	 YLyzI4MnEdFC05yF3Ya42u19Y8DthC/saF8bXxWsWtrN/mXxHpVezWcKUe929fc33ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912362;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PkbLBpTDTvxwac8CG33GGg5cfCnmBtYRd2lhpNWHplM=;
	b=VaE5qFErY/9boEAzHi9O5IG4K8luV/DzeF1/Hnxaq2azWFFlbFpFJBaa9CbrkXzku0W2
	 ASBBL/NsuoGbFBMgtqExG/byGWZUzdc59iRxt9LN2NylYKroKRUanTp5Yu2mzFmP7uk7Y
	 iBLie3FH1kVOoV2IVM8w2BfdPxo/dhauNb1cUWZzI00T+NmIqr+9V+azRxU5arnB7z6fk
	 srEXyLfoflizUhd92IDN8VySSM/iF1hYEBVu7265IHb7oPuz8cyhpQ9j0ZDcZ7zwVzMkP
	 erq9gkDpiyhxt2CEYhsUDjdagQf7/h8AiEB/jh+wcd7w0VLyREYjguo3NPTLL3EiNHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fCBCPWPU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AFAC606A31A;
	Thu, 10 Dec 2026 14:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fCBCPWPU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AF111F00A04;
	Thu, 10 Dec 2026 14:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912362;
	bh=PkbLBpTDTvxwac8CG33GGg5cfCnmBtYRd2lhpNWHplM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fCBCPWPUbCeehC312yFHiuI1SZ38kO3zGOkLpSc/hYZLMIq/Yf1pzgVM/K58WkAfH
	 /t18IeSJInMPFbU6h5Z5QQ9WD6np9V03aQ0uPVA/BeOQDwIJUbd0XV/X6gH1HdHAoj
	 xTulNRKvv8WARMXpL9DTPpJM/8JVEUB3gPd7+BTw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sk Anirban <sk.anirban@intel.com>,
	Riana Tauro <riana.tauro@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 287/588] drm/xe/survivability: Fix infinite loop in aux info traversal
Date: Thu, 10 Dec 2026 14:35:59 +0100
Message-ID: <20261210134039.444426568@linuxfoundation.org>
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

From: Sk Anirban <sk.anirban@intel.com>

[ Upstream commit 8e9468fa3a42c7d123889097290a7259f09841fe ]

AUX info register traversal can loop indefinitely when a register
points back to itself. Avoid revisiting registers by reading each
register once and collecting the entries that contain data.

Fixes: 5e940312a2ac ("drm/xe: Add functions and sysfs for boot survivability")
Signed-off-by: Sk Anirban <sk.anirban@intel.com>
Reviewed-by: Riana Tauro <riana.tauro@intel.com>
Link: https://patch.msgid.link/20261125093252.4188423-2-sk.anirban@intel.com
Signed-off-by: Riana Tauro <riana.tauro@intel.com>
(cherry picked from commit 0ef08c0750b3a2c67848c2af1b837b7ba9f449d0)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_survivability_mode.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_survivability_mode.c b/drivers/gpu/drm/xe/xe_survivability_mode.c
index 2494d743ed796..0acf1f158fc72 100644
--- a/drivers/gpu/drm/xe/xe_survivability_mode.c
+++ b/drivers/gpu/drm/xe/xe_survivability_mode.c
@@ -143,11 +143,9 @@ static void populate_survivability_info(struct xe_device *xe)
 			set_survivability_info(mmio, info, POSTCODE_TRACE_OVERFLOW);
 	}
 
-	/* Traverse the linked list of aux info registers */
+	/* Read all aux info registers */
 	if (reg_value & AUXINFO_SUPPORT) {
-		for (id = REG_FIELD_GET(AUXINFO_REG_OFFSET, reg_value);
-		     id >= AUX_INFO0 && id < MAX_SCRATCH_REG;
-		     id =  REG_FIELD_GET(AUXINFO_HISTORY_OFFSET, info[id]))
+		for (id = AUX_INFO0; id < MAX_SCRATCH_REG; id++)
 			set_survivability_info(mmio, info, id);
 	}
 }
-- 
2.53.0



