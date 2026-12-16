Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435101;
	b=wxLGYg6h+bCNYBXnzFBXu3m3xUi5I/9vT9DiHuhYj0P1kt9AHYgUHvZFtJ0n74eIk/4e
	 77qrTTiyw9tcCyKZ0yF5NpIY5b2C8DtTJ73/HFN0aVUgf0F5dUB8cbCnNqaRHyg22Yruh
	 cG9s/OAKq564ft+08aeymPZb7f3fv7UwhHl/IO+bVNMisEqb91OruPvtNIuAzwQe9aS0i
	 VdZ/D+ymLOxY2NsQ7KXF+7s4hiyeJXkOcSSdbuNY0r5CIwrDrYQ8DzFET/h1ZGt6fc80x
	 1HRlEgRJg39mModCwz2rqYCKxXJrjsT/YmQf4RDfIZYIysxhdONDxLtY/PrWuhGZfvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435101;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pPzM7/bDlF4Exp+VOqDJGSunG2G/TEsfGVXRR6KOUz4=;
	b=sLjOGLRDUnlFriuFQA+ZsOfbY7Z8qg11St1hSwlIUxMmzOWdVqCpl0YIyShKy50CCk9o
	 A7myxWlchY65Nxu9DA9+A9DbNE/puPiRguNF0DmMPMiGpJil0lQjvEnkjtVyzQJq7101I
	 O/DCNA8vCOg3TWoqGE0dDK6o7/lEptnjPlaTrQDNrSo2w+EjmHjATw/js0VrlPbKzaOBJ
	 KMX6sD95LQ1lQTzdmr5+9OaOCX4y7ukVhxCBUVMWF3TYUKiB9vq9SSd/90HgfBvajs/gT
	 DRAktCSt+L6imSlo57QabZz17DgEnpAxqoAillZap9cjBv8inMzYr8/qfQINchJVDeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pwoxYY+s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F0E606A32E;
	Wed, 16 Dec 2026 15:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pwoxYY+s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C465A1F0156D;
	Wed, 16 Dec 2026 15:31:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435101;
	bh=pPzM7/bDlF4Exp+VOqDJGSunG2G/TEsfGVXRR6KOUz4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pwoxYY+sOx99pZLBw+C/BIIARnkqNAbpnMRi3WX3uDOiXiqfYaO2ZM8WtA2Ttlpdo
	 gbCN5zOPRvFDwFjN/VRtrwwtavEPGxr3NgyhSqBAKzbroThyow3S430i5DjAh6DTkT
	 ua+lB1enigGAhr1jxWbIbEezVY9DISwCaeXggQsc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hongyan Xu <getshell@seu.edu.cn>,
	Jens Wiklander <jens.wiklander@oss.qualcomm.com>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>
Subject: [PATCH 7.3 0573/1124] tee: avoid accessing dma-buf shared memory after put
Date: Wed, 16 Dec 2026 15:45:14 +0100
Message-ID: <20261216145356.902333444@linuxfoundation.org>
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

From: Hongyan Xu <getshell@seu.edu.cn>

commit 76313284b6a34ae7fde7ce18f815d25bdb1f5e62 upstream.

param_from_user_memref() obtains a temporary reference to the dma-buf
tee_shm wrapper by ID. If closing the shared-memory file descriptor races
with the ioctl, this temporary reference can be the wrapper's last one.
tee_shm_put() then frees the enclosing tee_shm_dmabuf_ref, but the function
still reads ref->parent_shm and ref->offset afterwards.

Save the parent pointer and offset before dropping the wrapper reference.
The additional parent reference keeps the parent shared memory alive for
the parameter list as before.

Fixes: 146bf4e75eca ("tee: new ioctl to a register tee_shm from a dmabuf file descriptor")
Cc: stable@vger.kernel.org
Signed-off-by: Hongyan Xu <getshell@seu.edu.cn>
Signed-off-by: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/tee/tee_core.c |    8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

--- a/drivers/tee/tee_core.c
+++ b/drivers/tee/tee_core.c
@@ -397,6 +397,7 @@ static int param_from_user_memref(struct
 		}
 
 		if (shm->flags & TEE_SHM_DMA_BUF) {
+			struct tee_shm *parent_shm;
 			struct tee_shm_dmabuf_ref *ref;
 
 			ref = container_of(shm, struct tee_shm_dmabuf_ref, shm);
@@ -409,10 +410,11 @@ static int param_from_user_memref(struct
 				 * list instead of the shm we got with
 				 * tee_shm_get_from_id() above.
 				 */
-				refcount_inc(&ref->parent_shm->refcount);
-				tee_shm_put(shm);
-				shm = ref->parent_shm;
+				parent_shm = ref->parent_shm;
 				offs = ref->offset;
+				refcount_inc(&parent_shm->refcount);
+				tee_shm_put(shm);
+				shm = parent_shm;
 			}
 		}
 	} else if (ctx->cap_memref_null) {


