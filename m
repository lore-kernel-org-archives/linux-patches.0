Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441696;
	b=ZR92HZavAjpvVhoLOJAI56Ozcgigam+1qLQ6VwAVYqVdduS9SVp6MW+DeqffCFD3GNp/
	 xkM7pSR/cuXnuAQNyMRClAF1o19P+F3+RZBmqXizvnzeXf62/m6Q5zR4EC28CbaSGMecN
	 7zz2w/OWmUmfQMoAE+lPrF8eV4E8IZ6zIUR1c1pQcHFEnB71/RCIaerXzOLfzArCVep6R
	 jQFy85/JbRNmwW0bp7i3TzLBedS9/zwU9SmLoFzfVz8uLINejqelv13/Zlmr18pFtr2jM
	 1p1RLpmsjKs+hdh4zWDdQtztk9OtpiPv8FxsmRAb0wsv+Nke1vsHrB6haNJZAz1a6hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441696;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Xmw0lWyPiLAKJyorO7VIwycc12dledIFYTyUFZ6lI00=;
	b=1Hsani/+AB8TViHHbkA23OJ6vW9Tv0psZlpFUBY2rVyHKdgE0ez+MYoA0WFK74Qehwmn
	 qgOvxODl1SZy6dFjcLpCI+2sZ8JyiOEKhyZjMEezqkC9ZFSSYncH+cuL3rymfVNR4wPa1
	 UXel4dJL2ucZXHy10gUvboOq3Y23bZe5htusVVPc1tmqkDvLmh9+GUbWQdbJOyEMMyiDc
	 ikVZZm+oq1QrTI18Y2oHt4YiaiKsMMNSDcmajsMTJw4PIRgFQD0a4mjCtbYtLyinISbJ6
	 yMYC+JBU4NeSAyCInGfBdpGedYikkAcUI3xdj8rWJHZpXeATlBFF+bcIwrposv2W4bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KNqqJ2rY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114BF606A321;
	Wed, 16 Dec 2026 17:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KNqqJ2rY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 707851F00936;
	Wed, 16 Dec 2026 17:21:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441695;
	bh=Xmw0lWyPiLAKJyorO7VIwycc12dledIFYTyUFZ6lI00=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KNqqJ2rYIZTgdwdafqvNYR3eqLguf+8Hv3UnaioPqqbC4Ui0bwg2ZJfuHC07oIUVu
	 OCdWvKhffjLY2CJtbPwVwePrOe5HeQ8RZ2yE6Lp3Lvq7PY1SmoTt77ObsucFUZ6fwk
	 lh/fX/tU06AhcIkqybaH/wxcjomo8viyXtxh3mz4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Natalie Vock <nat@pixelcluster.dev>,
	Arun Pravin <arunpravin.paneerselvam@amd.com>,
	Matthew Auld <matthew.auld@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	dri-devel@lists.freedesktop.org,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Subject: [PATCH 6.12 517/747] drm/ttm: Destroy the ttm_tt in ttm_bo_move_null() when its no longer needed
Date: Wed, 16 Dec 2026 15:49:47 +0100
Message-ID: <20261216145319.838003620@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Thomas Hellström <thomas.hellstrom@linux.intel.com>

commit e950f467b8adbfb2f460d9b9454280cdbf597885 upstream.

The xe kmd uses ttm_bo_move_null() when moving an unpopulated bo to
VRAM. In that case the bo may still carry a ttm_tt that was created
for its deferred placement, and it is left dangling on a bo whose new
resource doesn't use a ttm_tt.

Make ttm_bo_move_null() destroy the bo's ttm_tt when @new_mem is NULL
or its memory type manager doesn't use a ttm_tt.

ttm_bo_tt_destroy() is internal to TTM and not exported. Rather than
exporting it, move ttm_bo_move_null() out to ttm_bo_util.c and
export that instead.

Patch and commit message was drafted using an LLM.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Cc: Natalie Vock <nat@pixelcluster.dev>
Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: dri-devel@lists.freedesktop.org
Cc: <stable@vger.kernel.org> # v6.8+
Signed-off-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Matthew Auld <matthew.auld@intel.com>
Link: https://patch.msgid.link/20261124190954.47690-1-thomas.hellstrom@linux.intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/ttm/ttm_bo_util.c |   20 ++++++++++++++++++++
 include/drm/ttm/ttm_bo.h          |   15 ++-------------
 2 files changed, 22 insertions(+), 13 deletions(-)

--- a/drivers/gpu/drm/ttm/ttm_bo_util.c
+++ b/drivers/gpu/drm/ttm/ttm_bo_util.c
@@ -198,6 +198,26 @@ out_src_iter:
 }
 EXPORT_SYMBOL(ttm_bo_move_memcpy);
 
+/**
+ * ttm_bo_move_null() - assign memory for a buffer object.
+ * @bo: The bo to assign the memory to.
+ * @new_mem: The memory to be assigned, or NULL.
+ *
+ * Free the current resource of @bo and assign @new_mem to it. If @new_mem is
+ * NULL or its memory type manager doesn't use a &struct ttm_tt, the bo's
+ * &struct ttm_tt, if any, is unpopulated and destroyed.
+ */
+void ttm_bo_move_null(struct ttm_buffer_object *bo,
+		      struct ttm_resource *new_mem)
+{
+	if (!new_mem || !ttm_manager_type(bo->bdev, new_mem->mem_type)->use_tt)
+		ttm_bo_tt_destroy(bo);
+
+	ttm_resource_free(bo, &bo->resource);
+	ttm_bo_assign_mem(bo, new_mem);
+}
+EXPORT_SYMBOL(ttm_bo_move_null);
+
 static void ttm_transfered_destroy(struct ttm_buffer_object *bo)
 {
 	struct ttm_transfer_obj *fbo;
--- a/include/drm/ttm/ttm_bo.h
+++ b/include/drm/ttm/ttm_bo.h
@@ -342,19 +342,8 @@ static inline void ttm_bo_assign_mem(str
 	bo->resource = new_mem;
 }
 
-/**
- * ttm_bo_move_null - assign memory for a buffer object.
- * @bo: The bo to assign the memory to
- * @new_mem: The memory to be assigned.
- *
- * Assign the memory from new_mem to the memory of the buffer object bo.
- */
-static inline void ttm_bo_move_null(struct ttm_buffer_object *bo,
-				    struct ttm_resource *new_mem)
-{
-	ttm_resource_free(bo, &bo->resource);
-	ttm_bo_assign_mem(bo, new_mem);
-}
+void ttm_bo_move_null(struct ttm_buffer_object *bo,
+		      struct ttm_resource *new_mem);
 
 /**
  * ttm_bo_unreserve


