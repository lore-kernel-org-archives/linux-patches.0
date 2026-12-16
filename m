Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440091;
	b=j9LgkzPlDC/fmsV0iGW2a6UpLyAttzP/kHY26JSwTAppQXInkyOpxjHBNZs/BW/lkhyU
	 XSofWQq3CuyiM/qjtfZgTkhZGUcJQUoLEa825W3G3ywGYTp8Vzgpd2oa6CsSzO+DPrSyE
	 k4I3vgmwfvgsJFHSYR/DaLu4mMzABduqyrL+wWvM5uhCHmsBmvgQXDYzyZi/V0D1WWyRe
	 SqiJQYAlTkYTRIQSxjQ5w702cVjbe3wXEPGvu+LNiTxnkBKnhH1uKjV5ft28KtNVSnw0d
	 PIoVA/9fizrXC77UwyMSUEVqe63AqpOWCxERTGtbEwXcuA/r2cjLiVqbdJ2jKss7qQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440091;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=elgpddqpK5UvMO1zmX5O6FL+izw2h9Kw+NOPNWlqAKE=;
	b=pj9N+oTimbFqCtsasJUjpdURvcuDMNX24KSpEdIjlYEjsdTQo1oOd6o94uqDbpBl0IR7
	 FTRQN4wWCbFe+h183/GOLnOcc22arLeVtQyHMQVixuF879VCbeVYY+UG/ulN/e4vuykgD
	 S4ZnHV13+g69b7zovktkSeIUnFlirMhPS+0queAKYk1wt7U50qoYdiZhRsnrLc2GCX6qb
	 ut62JOcufQWA8I/CQA6PsEQZhw/bA8Ee7lSFDZ6S7+7Ys4rt8xVMFDSoqsMdDIeJU7GMq
	 NAFfxDwYewmZEY7AiWZ/GBxb9JqLqC2PgsorRb25Wuu63zHFq0IaieoVZVek6q3KFBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r86ffOQ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94254606A324;
	Wed, 16 Dec 2026 16:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r86ffOQ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E67C91F00936;
	Wed, 16 Dec 2026 16:54:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440091;
	bh=elgpddqpK5UvMO1zmX5O6FL+izw2h9Kw+NOPNWlqAKE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=r86ffOQ2adhonC6rHI7H6uKvTGRUmpv3Q+SEBXoxFVE0+mKKrApv3oZ//LBipsTH9
	 /g2qfwFRpPB9RJeTvWJ1b70aCopz8IZOgBBZmXYxZSwcnhFhDav/alVPrGWKK4FjXI
	 TWaL19Z08hhuIdnMPylw+LfhWVsORkO1UpkFwJMs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gustavo Sousa <gustavo.sousa@intel.com>,
	Matt Roper <matthew.d.roper@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 930/986] drm/xe/bo: Use scope-based runtime PM
Date: Wed, 16 Dec 2026 15:53:09 +0100
Message-ID: <20261216145351.272440814@linuxfoundation.org>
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

From: Matt Roper <matthew.d.roper@intel.com>

[ Upstream commit faa4b73bf75003ad89ed4d1afd3e9e59a48a63fd ]

Use scope-based runtime power management in the BO code for consistency
with other parts of the driver.

v2:
 - Drop unnecessary 'ret' variable.  (Gustavo)

Reviewed-by: Gustavo Sousa <gustavo.sousa@intel.com>
Link: https://patch.msgid.link/20251118164338.3572146-50-matthew.d.roper@intel.com
Signed-off-by: Matt Roper <matthew.d.roper@intel.com>
Stable-dep-of: 62279a76302a ("drm/xe: Reject vm_ops->access on BO mappings of an unplugged device")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/xe/xe_bo.c |    8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -2102,13 +2102,9 @@ static int xe_bo_vm_access(struct vm_are
 	struct ttm_buffer_object *ttm_bo = vma->vm_private_data;
 	struct xe_bo *bo = ttm_to_xe_bo(ttm_bo);
 	struct xe_device *xe = xe_bo_device(bo);
-	int ret;
 
-	xe_pm_runtime_get(xe);
-	ret = ttm_bo_vm_access(vma, addr, buf, len, write);
-	xe_pm_runtime_put(xe);
-
-	return ret;
+	guard(xe_pm_runtime)(xe);
+	return ttm_bo_vm_access(vma, addr, buf, len, write);
 }
 
 /**


