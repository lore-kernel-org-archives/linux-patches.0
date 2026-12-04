Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380776;
	b=AtD3s8mCgjcgREQ3dNJvaM+8p2LLn2PB5nJjw9s8iwPwh2mwz4yXD5+EsZnZqNEeP9I1
	 MkfBZSwThvxpBBVzYgKppNd6B0JoQGk4JiC446BETHyDFPIVA1mv1NfZEk2xVZAZM0rEo
	 uC03vcF9N69aCjSSpUmfqEl8joQDtTz0QNFyb7VK1cvgPuLSqQt4jSfYD2OyuktAGtF8n
	 8rKX6RFWEwFX9v0N4EMawP3DCqkKFS21rWP3BiTZwPZPO25kAqb1zx574jDqYrKn+eYsR
	 AoMwloGNU97rBJIfWLpo9N6HgC4ecUJbcgGn73TdY49SoSClwU4sLWzVZr2FOKab+9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380776;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fD51LM+orGoO4sxr2ZakRfvBeMfsHlOKwylrLbQqw3Q=;
	b=xwzOhOpqgE2fUU2RkzcH+c8QgY+SjEmtz4S1Xvd8Wao8PCRzBmDzYCUInyeCzM30WD/v
	 9ATnfFcDEzhljAcuuZ6cX7XlawJI3cSZ2VXw9uDjg+UfKrdMUqmFJb51Hq9hLxuHDj0AF
	 j3vKD0p4xrCh760QcIEjtd1hDbrZMAUjb0M1Kky4RvD7gNx2Ovds8YSYjHtH720+AYY1X
	 kX0Ze6NOPst86/y94mYF8iM2i62CgPk+UNEl+Qqhw9NirKN24DA7G65UVHAAFFRm0fY3t
	 hR2HKX1qBGptLR77WBBaALrwjlDmmyQsrkYYg4Vmn0pBjfsArTWR2QBPk29zZBRrIyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="wS/dLzjd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCCD0606A322;
	Fri,  4 Dec 2026 10:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wS/dLzjd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52CCE1F00897;
	Fri,  4 Dec 2026 10:39:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380776;
	bh=fD51LM+orGoO4sxr2ZakRfvBeMfsHlOKwylrLbQqw3Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wS/dLzjdexFYrREdnhvEok9AEOhGog92hw+PNQPQU45qJd6G2pxREqr7z41jdIPFp
	 PbQw8GXz/SfYpR3kRKm0t9aB2ZAV5Lfhr7t+jR1Ap7cT4vx6huyVNB/H4b4GYGMxgy
	 K4wxgYAevY2L6ioJ5mc22sC6SKFpFteJBjiPH5YA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zack Rusin <zack.rusin@broadcom.com>,
	Ian Forbes <ian.forbes@broadcom.com>,
	Zero Day Initiative <zdi-disclosures@trendmicro.com>
Subject: [PATCH 7.3 420/742] drm/vmwgfx: validate backup buffer size in command buffer processing
Date: Fri,  4 Dec 2026 19:04:44 +0900
Message-ID: <20261204100646.262827336@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Zack Rusin <zack.rusin@broadcom.com>

commit c1e6267b9dd3e04f9dc29e500414cc4fc237dec1 upstream.

vmw_cmd_res_switch_backup lets userspace bind an arbitrary MOB to a
resource without checking that the MOB is large enough for the resource's
guest_memory_size. The dirty-tracking bitmap is allocated based on the
MOB size, but later accessed using the (larger) surface size, causing an
out-of-bounds write in the bitmap that corrupts adjacent slab memory.

Add a check that backup_offset + res->guest_memory_size does not exceed
the buffer size before allowing the backup switch.

DX shaders and stream outputs never set guest_memory_size, and both were
allocated with kmalloc(), so the check would read uninitialized memory for
SVGA_3D_CMD_DX_BIND_SHADER and SVGA_3D_CMD_DX_BIND_STREAMOUTPUT and could
reject valid binds. Allocate both with kzalloc() so their
guest_memory_size is 0 and the check only bounds the offset.

Fixes: a97e21923b42 ("drm/vmwgfx: Hook up guest-backed surfaces")
Cc: stable@vger.kernel.org
Reported-by: Zero Day Initiative <zdi-disclosures@trendmicro.com> # ZDI-CAN-34068
Closes: https://lore.kernel.org/all/BYAPR01MB38301CFC012E873340F77E3D80662@BYAPR01MB3830.prod.exchangelabs.com/
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
Reviewed-by: Ian Forbes <ian.forbes@broadcom.com>
Link: https://patch.msgid.link/20261027031533.2241918-1-zack.rusin@broadcom.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c      |    8 ++++++++
 drivers/gpu/drm/vmwgfx/vmwgfx_shader.c       |    2 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_streamoutput.c |    2 +-
 3 files changed, 10 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c
@@ -1718,6 +1718,7 @@ static int vmw_cmd_res_switch_backup(str
 {
 	struct vmw_bo *vbo;
 	void *info;
+	u64 end;
 	int ret;
 
 	info = vmw_execbuf_info_from_res(sw_context, res);
@@ -1728,6 +1729,13 @@ static int vmw_cmd_res_switch_backup(str
 	if (ret)
 		return ret;
 
+	if (check_add_overflow((u64)backup_offset,
+			       (u64)res->guest_memory_size, &end) ||
+	    end > vbo->tbo.base.size) {
+		VMW_DEBUG_USER("Backup buffer too small for resource.\n");
+		return -EINVAL;
+	}
+
 	vmw_validation_res_switch_backup(sw_context->ctx, info, vbo,
 					 backup_offset);
 	return 0;
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_shader.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_shader.c
@@ -597,7 +597,7 @@ int vmw_dx_shader_add(struct vmw_cmdbuf_
 	if (!vmw_shader_id_ok(user_key, shader_type))
 		return -EINVAL;
 
-	shader = kmalloc_obj(*shader);
+	shader = kzalloc_obj(*shader);
 	if (!shader) {
 		return -ENOMEM;
 	}
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_streamoutput.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_streamoutput.c
@@ -284,7 +284,7 @@ int vmw_dx_streamoutput_add(struct vmw_c
 	struct vmw_private *dev_priv = ctx->dev_priv;
 	int ret;
 
-	so = kmalloc_obj(*so);
+	so = kzalloc_obj(*so);
 	if (!so) {
 		return -ENOMEM;
 	}


