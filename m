Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911157;
	b=RuwOuFxzzmchc7roZWC3tbDpNClhX7z1goL0RDNu0ThvRSyKuDKlotcovFPcVaeWFIZS
	 lmxhakX8GawV5y1JMMhMRWnc/0a3Rwk18A6psQMErc09ODBiFXMqQf9N8A9mOiaq4HNKN
	 4ATeLI3q5To0gnabTngPCXl97AndGXl9wyO692S4jRegHp3Wu9Mqj0/SMTHNirE7V4N/h
	 RsggfovXxCtoIOaKY5XS5yDHCnkWG9hlorgdQFlr6FipxOfCbXPOM5pPZuNiOL8TZf/3/
	 ToT3sSeKiTU8FTUQnOK34te/xLqHrLUKAE85eNxozw3LiDVRn2zBI4d+wdsqleLMSoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911157;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nKlPb59PT9KYouERO3CA2R77VxsvlELgwPXAlKksfMs=;
	b=bIQ7PgiQRLu9iXLLO1cL3ckhnWL7/DMo/UnDkN9QgMdUqjwZhWbnurxrSM4+tSK5WZIr
	 iTIr0iBMgy1LK7gY/9dW/jfWoPSrXXwHFuZwrrz8k/uNOyPEgDoV2qSoialNbOsJRky41
	 UroPPBjEabNbOp++YShP0jxKgCXdUlPdYAfjy+oFF4B2tbnZKcLyDhe1/7PCnOTHd/Mqf
	 7tNGPhH9rJvB0CZlO4FLkFELuoxluiXXcbqDa7/43G+gixpIi9TJn84204zr0VVRFNDtj
	 NMGFR3VW/iDdRXUvwKHsRk/r+Etmp/NZP8AX1QNk11C0CNorX/Ey2+tTI6ZNdUpvupw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y0N8W734;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3731606A31A;
	Thu, 10 Dec 2026 13:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y0N8W734
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2AFC1F0092B;
	Thu, 10 Dec 2026 13:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911157;
	bh=nKlPb59PT9KYouERO3CA2R77VxsvlELgwPXAlKksfMs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y0N8W734llGuoswavtrwedEf15mH8Q3pgxph/k8YAm6Yv11nL/9iIr0V1wyFSvVTf
	 Oq/CgcQGp7bLnUUGf4Im+1FZcr945o0uOGMlWry1poXRIbnrx9PlkxFvFjuaSWIMSi
	 WCWN6IjgKGngpoRJ1XY1zYfFoKuavQ+Ym3i4opqo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sk Anirban <sk.anirban@intel.com>,
	Riana Tauro <riana.tauro@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 329/509] drm/xe/survivability: Fix infinite loop in aux info traversal
Date: Thu, 10 Dec 2026 14:37:56 +0100
Message-ID: <20261210134032.072040018@linuxfoundation.org>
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
index 1df4c5e2392f4..b6d535331e4cc 100644
--- a/drivers/gpu/drm/xe/xe_survivability_mode.c
+++ b/drivers/gpu/drm/xe/xe_survivability_mode.c
@@ -165,11 +165,9 @@ static void populate_survivability_info(struct xe_device *xe)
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



