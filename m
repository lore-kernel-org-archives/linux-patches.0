Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435234;
	b=xkh7m4NjDJ5IRkLD0Zg6XjCKkUaDl0Ku6zd9SyH946uQn9WyE6s/boolKpKdWh1hlYHc
	 nzP3/eGa4FSR00XrOR8yegk8/O54Eo0Acl8AXoPv7fJm7236F0zCT7ukdmyshJo/yvHWn
	 XT+RQ805o9V5NqevyVFC+uLQ8/0llbICC2hkZ/MUhnuJQbqfiGfPaYPNDrjFbQ7N8fPC+
	 3Daw46QwAo63baQVAk1rCJkSVEjieNUX89/wRqDzS2s9YSjCQRMkAYIHG6ZuVPVllCTtB
	 5Hd48CIOQSDoySeeke/Ei2Oty5sEoL10/saFaF768hjTu1rY2C98XqvlWANjTL2I2HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435234;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UH0MWl9qbxrHvsZy6wEzW2M4aruQlFrZMLzSLUjut5s=;
	b=F1IdXcFmRlL5MTcfho90B6qwfSrfFwVKrgh8lB4gh11tzSttKdqKlvf/Xakfe6ok7/uS
	 OgDHpE31ojp3FYVKadA1upgN1wtmKdASQH5yYKP7BFtMUHlC0xQ4bWPfQvLBJKbYMa37n
	 0z9rhUQXgvbAK3F6Tq5OyHUz9YP10Pgiceu8eiv+44SDn47cSOKHA+Uc92uBC0TGeYvVv
	 yywMu9FAFo/VUmHPopsQpuc6QBfZVx54TDRJ17lHGRoko7Cuhe84ZdWD+/stH88D8Nwu2
	 6p6DBJLjfx2Mpm4rBjF99l/nVMJspcz2fZhkpaefcJfvrNzSMqNCMhEfWdZ7a+s7VCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S6hQ+tMa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D21606A31D;
	Wed, 16 Dec 2026 15:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S6hQ+tMa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2854A1F00936;
	Wed, 16 Dec 2026 15:33:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435234;
	bh=UH0MWl9qbxrHvsZy6wEzW2M4aruQlFrZMLzSLUjut5s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S6hQ+tMaWtSjy74KzBBbaWYxJREPvzo0Dw2NICq75Q+gI0zXJt1Ur77UBdldFOwYN
	 IG0R7NW5tXS1j7UGfALWBCkggGmVKwIlmQPPiPZOFHf7LErjHwNXXV0E4g2iso/Cy+
	 R9CxN/U47mIgQAmU3w7AB3afZZSeBYQiJzLGRBhA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Benjamin Cheng <benjamin.cheng@amd.com>,
	Ruijing Dong <ruijing.dong@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0628/1124] drm/amdgpu: keep the commit padding when re-emitting submissions
Date: Wed, 16 Dec 2026 15:46:09 +0100
Message-ID: <20261216145358.362441169@linuxfoundation.org>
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

From: Ruijing Dong <ruijing.dong@amd.com>

commit 4da6437456f0ccefba9a2dea98ec25a72372eaea upstream.

Re-emitted submissions are written back to back without the padding
amdgpu_ring_commit() added. Pad each one again, as commit did, since
some IPs like VCN require every submission to keep that alignment.

Fixes: a17ef941212b ("drm/amdgpu: rework ring reset backup and reemit v9")
Reviewed-by: Benjamin Cheng <benjamin.cheng@amd.com>
Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 4d5b42281bf89f334c640e0d7edbb3313d44bb8c)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c |    7 ++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c  |   25 +++++++++++++++++--------
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h  |    1 +
 3 files changed, 24 insertions(+), 9 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
@@ -745,7 +745,8 @@ void amdgpu_ring_set_fence_errors_and_re
 		return;
 	}
 	ring->reemit = true;
-	amdgpu_ring_alloc(ring, ring->ring_backup_entries_to_copy);
+	amdgpu_ring_alloc(ring, ring->ring_backup_entries_to_copy +
+			  (seq - last_seq) * ring->funcs->align_mask);
 	spin_lock_irqsave(&ring->fence_drv.lock, flags);
 	do {
 		last_seq++;
@@ -778,6 +779,10 @@ void amdgpu_ring_set_fence_errors_and_re
 					amdgpu_ring_write(ring,
 							  ring->ring_backup[fence->backup_idx + i]);
 			}
+
+			/* A job fence ends a submission, pad it like commit did */
+			if (fence->skip_ib_dw_end_offset)
+				amdgpu_ring_pad_to_align(ring);
 		}
 		rcu_read_unlock();
 	} while (last_seq != seq);
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
@@ -158,6 +158,22 @@ void amdgpu_ring_generic_pad_ib(struct a
 }
 
 /**
+ * amdgpu_ring_pad_to_align - pad the ring to the fetch alignment
+ * @ring: amdgpu_ring structure holding ring information
+ */
+void amdgpu_ring_pad_to_align(struct amdgpu_ring *ring)
+{
+	u32 count;
+
+	count = ring->funcs->align_mask + 1 -
+		(ring->wptr & ring->funcs->align_mask);
+	count &= ring->funcs->align_mask;
+
+	if (count != 0)
+		ring->funcs->insert_nop(ring, count);
+}
+
+/**
  * amdgpu_ring_commit - tell the GPU to execute the new
  * commands on the ring buffer
  *
@@ -168,18 +184,11 @@ void amdgpu_ring_generic_pad_ib(struct a
  */
 void amdgpu_ring_commit(struct amdgpu_ring *ring)
 {
-	uint32_t count;
-
 	if (ring->count_dw < 0)
 		drm_err(adev_to_drm(ring->adev), "writing more dwords to the ring than expected!\n");
 
 	/* We pad to match fetch size */
-	count = ring->funcs->align_mask + 1 -
-		(ring->wptr & ring->funcs->align_mask);
-	count &= ring->funcs->align_mask;
-
-	if (count != 0)
-		ring->funcs->insert_nop(ring, count);
+	amdgpu_ring_pad_to_align(ring);
 
 	mb();
 	amdgpu_ring_set_wptr(ring);
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
@@ -466,6 +466,7 @@ void amdgpu_ring_ib_on_emit_de(struct am
 
 void amdgpu_ring_insert_nop(struct amdgpu_ring *ring, uint32_t count);
 void amdgpu_ring_generic_pad_ib(struct amdgpu_ring *ring, struct amdgpu_ib *ib);
+void amdgpu_ring_pad_to_align(struct amdgpu_ring *ring);
 void amdgpu_ring_commit(struct amdgpu_ring *ring);
 void amdgpu_ring_undo(struct amdgpu_ring *ring);
 int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,


