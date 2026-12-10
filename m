Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915403;
	b=xzEB2wP0s7rzLCmtP25nxG6D8FpkIh4MkoTlPuoCSHn80XifXca73COGqyR7gA57uztT
	 eUCFQ+HNqyeOD/oqGlkRTa97PuR76DqvUvfkKvrTkQecl+OtxY5ePUe3UHH9IqVigEe6D
	 ENfmW2gK9DziC+LqiT5yL5rWO4b9fgxSsNI7Hm99RY6aNBA0YmxGm60hllqklX2Nexovq
	 8ewdzaWuT/wFGTQcvXQ9VTtAtmUSkpmNwTKYJ1PfvKRCvTC87fFqAScmI4S7UrFB0kUxJ
	 /IfbCCwhcVMkQig9CN5MpQHU0cATyhCU1Lup3DmVAUJmO+/txdDTwJG9kGOTFEWvZNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915403;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vDaLRZE/2wUKSMszIOORPhlDqrAsbcDgut7gS/Aujrg=;
	b=UPRt1Jwg5pg6r85hiZ9EdHGs+LUmAlczbQ1uO5j6rnnmuSlJZUPGWl+lNFXhBK682YBq
	 KKFT3Mh7hj+8rJB+XU05r22hpJAyWwlIRAror2bH8K2Eco2ZBJ8mKqI10gk9oyrppH0jC
	 FzssNtWoNzlOnoY2duYEFobz1fgZY12vRb6rtNtfVnNNp+FAbXVBkPfYF+qmgeVGDBJO1
	 NyvldkkGGhfrR2Ap5gatsaYw+7sdLDhtZHBWotzrKGVygI9VX5V42Nn9GyCATgt+tOsJT
	 yupt9JRi2BI32HNuXFSxkPzWPfE50KxdQBhU0FkGt78LiW4OMMnqzwWp8wuI+ej/3iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IDB5c4PG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD870606A684;
	Thu, 10 Dec 2026 15:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IDB5c4PG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F6FA1F0092B;
	Thu, 10 Dec 2026 15:10:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915403;
	bh=vDaLRZE/2wUKSMszIOORPhlDqrAsbcDgut7gS/Aujrg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IDB5c4PGgEwvkYGIsZiYpg54t2lfGt5yjhwej8NZUJtNT70Hb0zgl4bSQTFJsRpj4
	 vtbu+pATgou5qak0pPDm0940ksaMRhfEGdP16apsSKPtzF6mzAjwZrKYmrtT4Ed9W9
	 DIw34vA4GAXYZy44HjxkGjUWXLkHHzfixtsXlOIw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Iago Toral Quiroga <itoral@igalia.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 011/502] drm/vc4: Hold a runtime PM reference while allocating the binner BO
Date: Thu, 10 Dec 2026 14:32:39 +0100
Message-ID: <20261210134023.414480798@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Maíra Canal <mcanal@igalia.com>

[ Upstream commit a7d7a25b566635ac1ee6af1c3ef06484cf752c3f ]

bin_bo_alloc() arms the out-of-memory interrupt once it has allocated the
binner BO, and accessing a V3D register requires the block to be powered.
vc4_submit_cl_ioctl() already holds a runtime PM reference by the time it
reaches vc4_get_bcl(), but vc4_create_bo_ioctl() reaches vc4_grab_bin_bo()
without one, so the write can land on a suspended device.

Take the reference in vc4_v3d_bin_bo_get(), which covers both callers, and
take it before bin_bo_lock so that runtime PM is never waited for with the
mutex held.

Cc: stable@vger.kernel.org
Fixes: 35c8b4b2c0fe ("drm/vc4: Allocate binner bo when starting to use the V3D")
Reviewed-by: Iago Toral Quiroga <itoral@igalia.com>
Link: https://patch.msgid.link/20261111-vc4-irq-cleanup-v2-1-aa757bb742f2@igalia.com
Signed-off-by: Maíra Canal <mcanal@igalia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vc4/vc4_v3d.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vc4/vc4_v3d.c b/drivers/gpu/drm/vc4/vc4_v3d.c
index 39f37b921ae5f..b2548a3c01141 100644
--- a/drivers/gpu/drm/vc4/vc4_v3d.c
+++ b/drivers/gpu/drm/vc4/vc4_v3d.c
@@ -324,11 +324,15 @@ static int bin_bo_alloc(struct vc4_dev *vc4)
 
 int vc4_v3d_bin_bo_get(struct vc4_dev *vc4, bool *used)
 {
-	int ret = 0;
+	int ret;
 
 	if (WARN_ON_ONCE(vc4->is_vc5))
 		return -ENODEV;
 
+	ret = vc4_v3d_pm_get(vc4);
+	if (ret)
+		return ret;
+
 	mutex_lock(&vc4->bin_bo_lock);
 
 	if (used && *used)
@@ -344,6 +348,7 @@ int vc4_v3d_bin_bo_get(struct vc4_dev *vc4, bool *used)
 
 complete:
 	mutex_unlock(&vc4->bin_bo_lock);
+	vc4_v3d_pm_put(vc4);
 
 	return ret;
 }
-- 
2.53.0



