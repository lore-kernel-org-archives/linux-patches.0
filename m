Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433102;
	b=RNVYhK/PBr3/tOt72qU5jQhvE0rBa59d9lZL2XhZ06BhwFTC9vE+r979S1CLhamINPI5
	 2bDeWghlzSWcLTGX6i8fFFoUYSNJSxzjsGuWoWBOncAKIrwWNrqgiR5DP1d36LpWJV5tt
	 2KU38QbzM77LpWceDqC0Zw7tufFk5UPG09ZYxlruCVdP8Kt4Uaum+B2gl8xDfJBIoZLQp
	 3XujgDGmP0LRkKuGadvUiEogLg5MMk5RpLZim26P/tWwxzgIz72T+Od/kDRLat7oxkMtf
	 c1NJWkCd/WDE48WgztxPTF676Kdq+PCihOJGoUetnOnG7N38a6j30rtvl9YLOSq0dGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433102;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SZruYkaXCBGvxFlCAh7cp3jGV5L9l3cWOZphopT8O6g=;
	b=o9oUUkTS7s5y9SpoaZ60gkvGKttZXuVhqmdgGfKlFkeV7zxSX46AEm0CH5+PIxl3divC
	 3B8E8gINL90dbhae/Qq3L6Sh7OpGlKCWgVZ7Z67DKGO0sT6pNiIkJZcOGwPiIDr7BCV/t
	 1rLogXhN/R/PT/RTTT4DdaZwCyVwjpbO/ALZ6q2g6bFnoJ1nsKlOwbnu5mKfN/KRjuy+U
	 qcO01+8qUFGODi+JpwWV1wPteX5zQUhTLgiSoFw9URIgFSrcx5KBdjCNqJqK8BnIYWb+6
	 KDHqyOvfwJgHo/a3grmtMCanmZAEXHhd2wF8xXg5DOErN9jdZCYBiajuhtq6Ka9/j9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="F/Jguw9z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B556A606A320;
	Wed, 16 Dec 2026 14:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F/Jguw9z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C65451F01569;
	Wed, 16 Dec 2026 14:58:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433102;
	bh=SZruYkaXCBGvxFlCAh7cp3jGV5L9l3cWOZphopT8O6g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F/Jguw9z8Dqs4CiUzmL10S9ktRxnK7LN2J5SedmgMAEfoQjgLpLPGMeKvQvoPf37Z
	 Y/Q/T+EKwkgYNhBqqLIe7lNctVviFh6K1GWmSMtpTPy8b65Mn8En1DeDedSGGM2mDZ
	 IjAc5+OnOdU4S/MWZ+rQykG2nWyfDN7U2PDnkeE8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Hodo <martin.hodo@intel.com>,
	Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Alan Previn Teres Alexis <alan.previn.teres.alexis@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0086/1124] drm/i915/pxp: access the component data under lock when sending stream messages
Date: Wed, 16 Dec 2026 15:37:07 +0100
Message-ID: <20261216145344.792102350@linuxfoundation.org>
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

From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

[ Upstream commit 4189cfe1f8295843b7eeae865acd4b516c539883 ]

When the mei_pxp component is removed, the pxp_component pointer is
cleared (under lock) and the pointed memory released by the
i915_pxp_tee_component_unbind function. The component is not normally
removed during active driver usage, but a privileged user can explicitly
remove it with rmmod, so we need to make sure we only access the pointer
under lock.

Discovered using AI-assisted static analysis confirmed by Intel Product
Security.

Reported-by: Martin Hodo <martin.hodo@intel.com>
Fixes: 9058f9d795ea ("drm/i915/pxp: implement function for sending tee stream command")
Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Alan Previn Teres Alexis <alan.previn.teres.alexis@intel.com>
Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Link: https://patch.msgid.link/20261202215920.420788-6-daniele.ceraolospurio@intel.com
(cherry picked from commit a08e6997fa58b24a535134679240c593e8a63a0b)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/pxp/intel_pxp_tee.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c b/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
index a42b786b56126..b5c5f8f731233 100644
--- a/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
+++ b/drivers/gpu/drm/i915/pxp/intel_pxp_tee.c
@@ -115,7 +115,7 @@ int intel_pxp_tee_stream_message(struct intel_pxp *pxp,
 	/* TODO: for bigger objects we need to use a sg of 4k pages */
 	const size_t max_msg_size = PAGE_SIZE;
 	struct drm_i915_private *i915 = pxp->ctrl_gt->i915;
-	struct i915_pxp_component *pxp_component = pxp->pxp_component;
+	struct i915_pxp_component *pxp_component;
 	unsigned int offset = 0;
 	struct scatterlist *sg;
 	int ret;
@@ -125,6 +125,7 @@ int intel_pxp_tee_stream_message(struct intel_pxp *pxp,
 
 	mutex_lock(&pxp->tee_mutex);
 
+	pxp_component = pxp->pxp_component;
 	if (unlikely(!pxp_component || !pxp_component->ops->gsc_command)) {
 		ret = -ENODEV;
 		goto unlock;
-- 
2.53.0



