Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386107;
	b=sJM2oEY9qlo/Ah5nSI8WweRN5AVp6/HExMdaz3/F2dQgfQlYOCHsbF/DrgpWgLV8zMUo
	 zMWtkwDqZ0f7jxWxPVMIEkg0KAbKdPwfQhBzrS1YDuKzGQi4P33Kvy14/fCGFDx4GXVRc
	 d26BqOPBFjlAYiLOuqwFa98jH+Lkl97pj8gBdfcW1h8cwU8Ri4mIzwKTSW5f2k1WOxi5N
	 Eo0hk8BXsD8g2UytvkOWcX+ijepoJJ7GntcNIFkfkf2rz4dxEXLKMaghYnExLZo5SOICh
	 MigPAynw8Btzzt4X0m859rxOt9AKIu2lPn+F0XUEnnv1V/uWQqdVIUlUUEmoTWBN6Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386107;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PCutKGfstF3d1kKK/dYw+PpGODnNmyJR4C8xPw3l3to=;
	b=2NdsGhWqqEHghOUJQiSmIMOh7ucp5OTRyGSrt2Nte+cyxjvwCPROcU9lO76EfK2RDbdU
	 3dHr2SL/CnxD+WViBcONzGIOYp2vjunaZ8jjxV3DbSj9GOS8B+AHWx0iC+sR+I2UAM372
	 MoxBkIHy+ncHb+54o3knAuoCtwKXUWNyBwE3fzmOuWG3c0b5tRWc5Tg5ubf6130IQR03J
	 cdibNcxRT8Jw7MkRjPIc38WbmL9FOidT/rPJEDZp+TZJV0KPUtAJwk8QE+gt6sdgqw4kD
	 3pryubI7FZOwbZMPCD+Cck3eJl5an7cmfUJEEI20hx3mZFis6rZzOgAcqdMEXmW67rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JiS8UlWy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F4D606A322;
	Fri,  4 Dec 2026 12:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JiS8UlWy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C3211F000CE;
	Fri,  4 Dec 2026 12:08:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386106;
	bh=PCutKGfstF3d1kKK/dYw+PpGODnNmyJR4C8xPw3l3to=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JiS8UlWy2NGm+Nh5JNrrjXLrXYH/n4uIIQrFRZm2Y54XFTAtq0ZxunDKKsY2HrRnv
	 DyHfMYxbOxGWIyuI7H3kWco33lVTzlxXag37D0t25V6+6h1FjcqVlHewlHLbt0PFaf
	 tiUWdvF638dicxMslzu0LUAVjK/3PD/yS5T6Xz94=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fan Wu <fanwu01@zju.edu.cn>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>,
	stable <stable@kernel.org>
Subject: [PATCH 6.6 0830/1167] usb: typec: qcom-pmic-typec: disable cc_debounce_dwork on stop
Date: Fri,  4 Dec 2026 19:04:17 +0900
Message-ID: <20261204100723.741082265@linuxfoundation.org>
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

From: Fan Wu <fanwu01@zju.edu.cn>

commit 263f7d61a4201cde16849b2d016251806e7418be upstream.

cc_debounce_dwork is queued from the set_cc() and start_toggling()
callbacks, which run from TCPM's kthread worker.  port_stop() returns
before tcpm_unregister_port() destroys that worker.  Flushing the worker
during unregister may therefore run a callback which queues the delayed
work after port_stop() has returned.

The delayed work can then run after devres has freed pmic_typec_port.

Use disable_delayed_work_sync() in port_stop() to cancel a pending
instance and prevent the TCPM callbacks from queueing another one.

This issue was found by an in-house static analysis tool.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Cc: stable <stable@kernel.org>  # v6.10+
Assisted-by: Codex:gpt-5.6
Signed-off-by: Fan Wu <fanwu01@zju.edu.cn>
Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Link: https://patch.msgid.link/20260820135307.153773-2-fanwu01@zju.edu.cn
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ adapted to 6.6.y: gate enqueues under the port lock before cancel ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../usb/typec/tcpm/qcom/qcom_pmic_typec_port.c  | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index d6607491fcef4..f0e5e8ab06c04 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -36,6 +36,7 @@ struct pmic_typec_port {
 
 	int				cc;
 	bool				debouncing_cc;
+	bool				cc_debounce_disabled;
 	struct delayed_work		cc_debounce_dwork;
 
 	spinlock_t			lock;	/* Register atomicity */
@@ -269,6 +270,9 @@ int qcom_pmic_typec_port_get_cc(struct pmic_typec_port *pmic_typec_port,
 
 static void qcom_pmic_set_cc_debounce(struct pmic_typec_port *pmic_typec_port)
 {
+	if (pmic_typec_port->cc_debounce_disabled)
+		return;
+
 	pmic_typec_port->debouncing_cc = true;
 	schedule_delayed_work(&pmic_typec_port->cc_debounce_dwork,
 			      msecs_to_jiffies(2));
@@ -440,6 +444,17 @@ int qcom_pmic_typec_port_start_toggling(struct pmic_typec_port *pmic_typec_port,
 	(TYPEC_STATE_MACHINE_CHANGE_INT_EN | TYPEC_VBUS_ERROR_INT_EN | \
 	 TYPEC_DEBOUNCE_DONE_INT_EN)
 
+static void qcom_pmic_typec_port_disable_debounce(struct pmic_typec_port *pmic_typec_port)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&pmic_typec_port->lock, flags);
+	pmic_typec_port->cc_debounce_disabled = true;
+	spin_unlock_irqrestore(&pmic_typec_port->lock, flags);
+
+	cancel_delayed_work_sync(&pmic_typec_port->cc_debounce_dwork);
+}
+
 int qcom_pmic_typec_port_start(struct pmic_typec_port *pmic_typec_port,
 			       struct tcpm_port *tcpm_port)
 {
@@ -496,6 +511,8 @@ void qcom_pmic_typec_port_stop(struct pmic_typec_port *pmic_typec_port)
 
 	for (i = 0; i < pmic_typec_port->nr_irqs; i++)
 		disable_irq(pmic_typec_port->irq_data[i].irq);
+
+	qcom_pmic_typec_port_disable_debounce(pmic_typec_port);
 }
 
 struct pmic_typec_port *qcom_pmic_typec_port_alloc(struct device *dev)
-- 
2.53.0



