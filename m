Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439116;
	b=G6n+2b8cFSbRYQkjwTCnJFV5NlQy8Drnd1wnbN7OPaDoHecP04oKx2uOSqeGeioZoUwV
	 EKn82ZKFYukzHmYE7rIGZ/0k6wGuBjJoxdoUelbmicMqD5ueA6oz8TcYbw/gjzznGbDHG
	 1MlvrtfY1VfvDUwpN8cvd4EpV//t/pgudU3rsuP2FHL7EzWsQY5ov+JQPMQcC9p/YKxMc
	 tD4VjnG6DVf7WwYYdJwkCnUBSRA3wfMpFvj/S0pKB6HZE8Um83Dq0otnweLScDAXX1IWm
	 Rmr7aIuFIQ5LZiUddEsWL9R4OC5VmC6sVpPbKPkz7gBdDIPThJQguDvI7XPmPksJi8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439116;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FgZaNDzLuyrKvBqlGT9peU0Wiy/Uq+v7t2AmYqQoPAA=;
	b=A85u1ZZ1HoZG3XtLe+FEaoEHFYBJO4kE+e6nl2DuM3OqJWcNLMdqbSQEBNQJCDzEcZ7h
	 Nv1Wd2YNN175TiwJBOI4wszkDYN+3QSHZSTiHlKyKMJU0F3/cHso5jOigLZlJdxhpu8SD
	 eIaY5NM+PjqoMtf1WjRrnS4JcxDqVhvcgPC+flCOx/n76YYoGV1i0t8hDyb9w6w0saVjH
	 filaSnZ/SYtBXacAM+vCZQdSxVyBkGEYJsmk8nN+tlNpftLuAHbomEGVMwFyHimiH1zQx
	 T68njq3k7e7yTa1s9IKJZ0HN56N3qMHHLpdArBcxyTlhLUJm3yz/t9KFMBIaKucsRFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pMLmTnOu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5877C606A331;
	Wed, 16 Dec 2026 16:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pMLmTnOu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AB7D1F00936;
	Wed, 16 Dec 2026 16:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439115;
	bh=FgZaNDzLuyrKvBqlGT9peU0Wiy/Uq+v7t2AmYqQoPAA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pMLmTnOuAtB5ggIQMF57dEMsczmdV+Ew/MdUYN7pCqjMgTfqR0ErOqCEjfCUvSHpB
	 1LQD5bgO8dHTSVnWqyb/62j1ohrhTLl3K80SoVyqakHAQBralYv0xxEjhWLq9JrvBo
	 SiTyXE4qlqhj/JjthhCTN/HXMPkxHHElq+7jdDlA=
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
Subject: [PATCH 6.18 582/986] drm/ttm: Destroy the ttm_tt in ttm_bo_move_null() when its no longer needed
Date: Wed, 16 Dec 2026 15:47:21 +0100
Message-ID: <20261216145342.848483157@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -202,6 +202,26 @@ out_src_iter:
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
@@ -341,19 +341,8 @@ static inline void ttm_bo_assign_mem(str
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


