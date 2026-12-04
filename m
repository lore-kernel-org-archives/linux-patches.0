Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386934;
	b=rpIH8CGchnAJzFTLG/CePBL/Kb6ldKt6hZZvMLRu9RbQAAZaW9yElt8qZhrqw0eDr1zE
	 p96ex3QmJTWmLhOLWssb3t8juvd0RI9h50a7nIwTaYnZlnrWsTQmcTzFrduWr2b3U/WMb
	 7hdn64WB6TH470GTQo99DC1j5Z9jwplLbg2S3VMCxxMj3ICoIfsfOpQ698geZ3pDlsj+S
	 64E3y6XYYRbpBphtkJBJesBSvtBEEDtDszS9VMXks4hgyESbGQFZLiovTQCpij5FOcWM6
	 YzF6a/oFxTY9nOQcDowWahZNngRwU+oM737Pr4fJYAJ8r6/ozAWthZOeWN35bYoomSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386934;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K1Lv8oYQp3DNJkOw67T/XqqsmJAj473fd9qgxMne+7k=;
	b=q3KfUIcjVYcIxBd8pz6jFQ2mW9L03lf8rupMPv9mtnUkbdqMWDLCEUwuQve1nJJUbEzG
	 hhV6Ia24WI1I49rTrBmgSyZAZ1iVsyKbJkGIG0pt+4DLrgp8QrhK2slDcGgTHICb9CHZ9
	 5HVVmjM59gABbhT4+51u0UO7WJLjYUiNA4tySGfFeaNxJTiSwTSZNk6kf4kcqWqJC97jN
	 /FG+Pk6/qGBKLrNN1BiCvkJRMlQbcITMwN21vVNAMQZuqzN5S8XolOj+aqkstyUUf5UY5
	 WvGxdL8Md6/frXWu++QWAuPxg7iW9I5enRb7zbBh4WEGjPOLTJEgL9lwxtB3s5lPisg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D+vd68h3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A79F606A32D;
	Fri,  4 Dec 2026 12:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D+vd68h3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBBC71F00933;
	Fri,  4 Dec 2026 12:22:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386934;
	bh=K1Lv8oYQp3DNJkOw67T/XqqsmJAj473fd9qgxMne+7k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D+vd68h3CNOfUfMuuB2UKCD2ekqJyERaHId70lApVBuVkDnv3Q14t7WqBi2bs8AXr
	 rkHcvvgcjOH4t5S6Z1HjqAf4mDy/9TBVK+TUh8QnxV0gtkrJEPsVR/qUi2o2+Dx1OK
	 Q23Ay04GQ+u4mT6NBUklYZqTUzLLNHqlbqEE0Qkk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yaohan Li <shunsheng1218@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 1163/1167] nvme: stop asynchronous event work before ANA teardown
Date: Fri,  4 Dec 2026 19:09:50 +0900
Message-ID: <20261204100732.483569821@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Yaohan Li <shunsheng1218@gmail.com>

commit 9b657c565984f28976b1e471e3ce2f81cc269238 upstream.

NVMe ANA work has several producers, including ANA AER completion,
namespace scanning and failover processing.

An AER completion can queue ana_work for an ANA notice and can
separately queue async_event_work, which sends the AEN uevent and
submits the next asynchronous event request.  These work items access
controller-owned state during asynchronous processing.

This issue was investigated and the fix was developed with AI
assistance (ZCode/GLM-4).

Fixes: 0d0b660f214dc ("nvme: add ANA support")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
[Yaohan: resolved context conflict in nvme_uninit_ctrl() because commit
 a54a93d0e359 ("nvme: move stopping keep-alive into nvme_uninit_ctrl()")
 is not present in 6.6.y; nvme_stop_keep_alive() still runs earlier in
 nvme_stop_ctrl().]
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/core.c      | 8 ++++++++
 drivers/nvme/host/multipath.c | 7 +++++++
 2 files changed, 15 insertions(+)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 25f9e1dfd26f6..1173f6460f057 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -4488,6 +4488,14 @@ EXPORT_SYMBOL_GPL(nvme_start_ctrl);
 
 void nvme_uninit_ctrl(struct nvme_ctrl *ctrl)
 {
+	/*
+	 * An AER completion can queue async_event_work; drain it before the
+	 * controller's final release.  Note that ana_work has additional
+	 * producers (namespace scanning via nvme_scan_work, and the failover
+	 * path in nvme_failover_req), which is why nvme_mpath_uninit()
+	 * separately cancels ana_work after this point.
+	 */
+	cancel_work_sync(&ctrl->async_event_work);
 	nvme_hwmon_exit(ctrl);
 	nvme_fault_inject_fini(&ctrl->fault_inject);
 	dev_pm_qos_hide_latency_tolerance(ctrl->device);
diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
index 923c00c04869a..26af8a75bc650 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -1107,6 +1107,13 @@ int nvme_mpath_init_identify(struct nvme_ctrl *ctrl, struct nvme_id_ctrl *id)
 
 void nvme_mpath_uninit(struct nvme_ctrl *ctrl)
 {
+	/*
+	 * ANA work can be queued by nvme_handle_aen_notice, nvme_scan_work,
+	 * and nvme_failover_req. Drain remaining work before releasing the ANA
+	 * resources.
+	 */
+	cancel_work_sync(&ctrl->ana_work);
+
 	kvfree(ctrl->ana_log_buf);
 	ctrl->ana_log_buf = NULL;
 	ctrl->ana_log_size = 0;
-- 
2.53.0



