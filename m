Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389598;
	b=QrgNIDNesQYk3YF+YugEQrPvDzo531DKpdVdtu5Egxr/HDAs6/AWx1tEoHKgwbwk0XQV
	 yxjH9BvOgIuMaudKX/aCk6Ra7qftf0M7j8wIPAbfwpr+ABDWlK2YvaN24PQQofjlzhBwU
	 PgKQbNWVatyvYo783s6b5tIydF+jW6JZtH6ssNGZttkofdov6MJUA7i/BLn7O8+qrkznx
	 U8dr5fVr0A2oYfc6cf/WGHvXeb2xK/CZ4jWjFLhGQBWaFahlkWsxO7XLWL/H3XITuma7k
	 bq4X7kyKAw9dY0j4sSIT35JYBL/uiKWRFBwI7mBmOxMQ85Es3qgI1GFpaH0ilR5tqYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389598;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t6pO8Tb8kBapokUOTI2W62H3voITH2pE6SoYeptVdf4=;
	b=FBAhlJhJ71xoraEgRRm3v5VuFic9CEMZHLzWjceSYYy7S08/hcgyPhoUDClDQixth+pb
	 +2jP7WCTaPrPEf5AbYAWwMVUtRmxTK/9Qsh6Fp20ZYZVrJSJhCdFGuKXAX3zPASw+LaOy
	 UK6Sk6hXrmQXNXj0VvaCBXrTYcgGJhE8gTCW5M+Lesw3NHmwUmaNdXFBjrK1QoFe2qzKo
	 VXG+xhMMGhc5ZSNiOYibH5pQXRdSHnL4QTItPcDyr4nolpKIspdrljCCexdoJRAtBDVMU
	 6i000lt+eyZ5JuuI69xFZ7Hhohtus7HVONMfEGoHHOgNnmQRk9Je8z6LXoUqx6wMlAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lgVZyOT7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C3F606A322;
	Fri,  4 Dec 2026 13:06:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lgVZyOT7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21C3A1F000CE;
	Fri,  4 Dec 2026 13:06:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389598;
	bh=t6pO8Tb8kBapokUOTI2W62H3voITH2pE6SoYeptVdf4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lgVZyOT7tbDdrS+NqiVs/bhzkRAD/BoB7y5eOK47GQCpio8GHBGJwh9U3+rJ1ItRe
	 hetTxgjcnB7FuJGN+K8b3v+fcqY3Q14fjR05tnVBBJTGnPU4H52zPLS9MtNYRQC8Vh
	 G5ijxoUd8ZoLOE1+xTQw6ZHsFpgdrbICaaEDbtT8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yaohan Li <shunsheng1218@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 1054/1059] nvme: stop asynchronous event work before ANA teardown
Date: Fri,  4 Dec 2026 19:09:45 +0900
Message-ID: <20261204100711.260262060@linuxfoundation.org>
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
 is not present in 6.1.y; nvme_stop_keep_alive() still runs earlier in
 nvme_stop_ctrl().]
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/core.c      | 8 ++++++++
 drivers/nvme/host/multipath.c | 7 +++++++
 2 files changed, 15 insertions(+)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index d6f16d777858b..f35165aa0bb7b 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -5177,6 +5177,14 @@ EXPORT_SYMBOL_GPL(nvme_start_ctrl);
 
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
index 3ed604c8e9cab..98d2aa5fb3946 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -965,6 +965,13 @@ int nvme_mpath_init_identify(struct nvme_ctrl *ctrl, struct nvme_id_ctrl *id)
 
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



