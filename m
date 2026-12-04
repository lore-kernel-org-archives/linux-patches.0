Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387371;
	b=qZEB/D9ctISaZvE1TIyyKannt+XDSe7ZfqyWvLxminR4EXnkTvodyDxlxCKVzAEGb+Em
	 GsvyhrUxQG5nKTs/auQtkOviq13/7BnoBYN4GwxZjHPHNe6ahYwUBboJFwNpOtPuwC4qy
	 7uCVdF55ikFZCxrORFIeSGjh27RrUdty9zzuGavdcNQhhTb6iqxGfsRMOeAj8JtsH87Bp
	 sLhbJNu6bG9ofqFdwYSn5evEfg0bB2ud3SxwvBx9Mow0PRZFHO3VlDue2j4DY9VwfDIV9
	 FNQEj84BQBb5fDXot86niGbm9CoCkN9eFGBpUFL7gEeXzv8xGc62McdfACB57e8ZzpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387371;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6RgLvaQL+lh4klduuuJh9VgO590gFv8Yhmq3kIhfMAQ=;
	b=hu4TzMOQO0wliiHbSvTNiHjEhL+NoHJzW8wZ2wHIKjw3ZVixEQJjBkVn5TbHxRH/HdHN
	 nRAlTcYhheJq7jMpkTzFHGpTJqcwil6RIXiOuwLxSD8rv+XIBbPa7wgZdkUVKBdqxUVIr
	 EOQAUpw5Q1wEMm982GVV8pNUUYFc3UK11oeMd2+AdkQTqB3hvAcKHWAXjXv/JGkrDoivq
	 3yfyok49/YJI/EFpVUa49RPEXbIZ7uj1cHH/wTG6+6b4Jt/me/Ev8+IRoA5Xt4vurhCXx
	 L75Fn6LQDrDf93GNVnEpNQ+wdExVN5vvdK64lqVMHggGtrCyM5mp0DVj6D+VqEx8wnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F9K0YKy8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9F8606A332;
	Fri,  4 Dec 2026 12:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F9K0YKy8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAC7D1F000C2;
	Fri,  4 Dec 2026 12:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387371;
	bh=6RgLvaQL+lh4klduuuJh9VgO590gFv8Yhmq3kIhfMAQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F9K0YKy8gtab99Am7N8ZPyft3wDrd7ffhBS9Ob3ttE+jq2XHJ3VK1d1ekHW7cv20d
	 oZrMlF+a+zri/67kCMhfcGlr6fCynCDpuJWx1bLJDum1fDcWWeLqqfdM8I+D9J+uAD
	 XDg56TJWWN0m9FS8Y/n3VurBj8bei+nsCRZnv/X4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fan Wu <fanwu01@zju.edu.cn>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0216/1059] media: marvell: mcam: stop DMA and cancel s_bh_work before freeing DMA buffers
Date: Fri,  4 Dec 2026 18:55:47 +0900
Message-ID: <20261204100649.868277085@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Fan Wu <fanwu01@zju.edu.cn>

[ Upstream commit 0f29f84317c1e35f6a9265277be33e60d3fc8c1c ]

In vmalloc mode the frame-completion IRQ queues mcam_frame_work() on
cam->s_bh_work, which memcpy()s from the dma_bufs[] that
mcam_free_dma_bufs() frees with dma_free_coherent().  mccic_shutdown()
frees those buffers without stopping the controller, so while streaming
a late frame IRQ can re-arm the work after the buffers are gone, causing a
use-after-free.

Stop the controller in mccic_shutdown() when streaming is still active
(gated on an open fd, which holds a runtime-PM reference, so the device
is powered), cancel s_bh_work in mcam_free_dma_bufs(), and move
INIT_WORK() into mccic_register() before the device can be published.

Fixes: 67a8dbbc4e04 ("[media] marvell-cam: Basic working MMP camera driver")
Cc: stable@vger.kernel.org
Signed-off-by: Fan Wu <fanwu01@zju.edu.cn>
Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
[ sashal: Replaced the BH-workqueue cancel_work_sync(&cam->s_bh_work) and INIT_WORK with tasklet_kill(&cam->s_tasklet) and tasklet_setup(), since this tree still uses a tasklet. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/media/platform/marvell/mcam-core.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/marvell/mcam-core.c b/drivers/media/platform/marvell/mcam-core.c
index 22d1d11cd195a..00b2a164dc090 100644
--- a/drivers/media/platform/marvell/mcam-core.c
+++ b/drivers/media/platform/marvell/mcam-core.c
@@ -406,6 +406,8 @@ static void mcam_free_dma_bufs(struct mcam_camera *cam)
 {
 	int i;
 
+	tasklet_kill(&cam->s_tasklet);
+
 	for (i = 0; i < cam->nbufs; i++) {
 		dma_free_coherent(cam->dev, cam->dma_buf_size,
 				cam->dma_bufs[i], cam->dma_handles[i]);
@@ -1310,7 +1312,6 @@ static int mcam_setup_vb2(struct mcam_camera *cam)
 		break;
 	case B_vmalloc:
 #ifdef MCAM_MODE_VMALLOC
-		tasklet_setup(&cam->s_tasklet, mcam_frame_tasklet);
 		vq->ops = &mcam_vb2_ops;
 		vq->mem_ops = &vb2_vmalloc_memops;
 		cam->dma_setup = mcam_ctlr_dma_vmalloc;
@@ -1875,6 +1876,12 @@ int mccic_register(struct mcam_camera *cam)
 	if (ret)
 		goto out;
 
+#ifdef MCAM_MODE_VMALLOC
+	/* Init before sensor bind: armed by IRQ, cancelled on probe-error paths. */
+	if (cam->buffer_mode == B_vmalloc)
+		tasklet_setup(&cam->s_tasklet, mcam_frame_tasklet);
+#endif
+
 	mutex_init(&cam->s_mutex);
 	cam->state = S_NOTREADY;
 	mcam_set_config_needed(cam, 1);
@@ -1934,10 +1941,15 @@ void mccic_shutdown(struct mcam_camera *cam)
 	 * take it down again will wedge the machine, which is frowned
 	 * upon.
 	 */
+	mutex_lock(&cam->s_mutex);
 	if (!list_empty(&cam->vdev.fh_list)) {
 		cam_warn(cam, "Removing a device with users!\n");
+		/* Stop so the IRQ can't re-arm s_tasklet after the buffers are freed. */
+		if (cam->state == S_STREAMING)
+			mcam_ctlr_stop_dma(cam);
 		sensor_call(cam, core, s_power, 0);
 	}
+	mutex_unlock(&cam->s_mutex);
 	if (cam->buffer_mode == B_vmalloc)
 		mcam_free_dma_bufs(cam);
 	v4l2_ctrl_handler_free(&cam->ctrl_handler);
-- 
2.53.0



