Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384092;
	b=S6qdeVz7w+nqf/fYOwG6cHBNeddVadOu8QECyXRbHk8CpvImU2BsP/J8lPFbkYFCBWj3
	 PXjpqn/ZexXm9v8QjpHGemw4eNHwMzs/c1/stZ+MjcVT8VpJX3PKAvHEZe2OEhT4vzPi7
	 BNmzTJTjBh8wV/bipIZt7evF4Jg7n7sTt7KOphDJTkcPaKfmwet0/HBJUpFkSczpQMfej
	 x9C8WseZ4+BAQL43MzMow2JP1d67BJvXT0vR9+7kKSgEeH6N+4RV/EPkeU+XGe2Fvpz2p
	 YPqaEsnZK6EYgmSCJcbMpkmx3QNDzg3xeOYlfiXFQfPp9CbcQGajJwPIi9WZDWr4jYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384092;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FLmI84PWHVKJx6dS+Jg+FTSMt1HvZWRM00QHJS4dh0I=;
	b=h9HtLroeSUMdeg6rB9KTCmfHf2MAlUxKn1uZE92w8+TBZB5RWorTIA/9piUvwVXFEnT9
	 Qw9SgKqsCUZKlyfWCK13OxXdw8oGG1FPraZBklZaa5lbZb4ifXuurF7kqd34MSnfIO6UX
	 eMD/9PghrykQZab/pwfXqv5xNgPJLKQjTlpQP6ql6NFPef+hNCjc2hoyC480GDyT+hDsZ
	 6N1522xTvXOLz1Eu6VihRRYA0VzFc+qIzqZW2nGh6GRxjFDqdnlL6lbsHFJBQhEcnNH4P
	 keu/hDZgcufkOgjVosww3P2uplrSdLAhRaMsOWGffSPXvxkFjcaj2v7S3LwCzaUh4mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UZFLuQjv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE4C606A322;
	Fri,  4 Dec 2026 11:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UZFLuQjv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75B0C1F000C2;
	Fri,  4 Dec 2026 11:34:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384091;
	bh=FLmI84PWHVKJx6dS+Jg+FTSMt1HvZWRM00QHJS4dh0I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UZFLuQjvYI6U7PGMA4t43IrXazNStNpHHvggW2icZI4z9eqjTnbuFTqSRfQYkzpkN
	 F7JokuUxq3b0reYbvpJ2rUNyVIgQlka1NlpBApF1PYt+eudKiufm6AgxU1RiNnxi3P
	 bvk2Pp57bqlzRfJmKpklkSHL/zPDDNuoYLrygefk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stanley Jhu <stanleyjhu@google.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Peter Wang <peter.wang@mediatek.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.12 491/555] scsi: ufs: core: Introduce ufshcd_rpm_resume_and_get() helper
Date: Fri,  4 Dec 2026 19:08:54 +0900
Message-ID: <20261204100627.760660022@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Stanley Jhu <stanleyjhu@google.com>

commit cbab12e5b4a7f49d5add4301de275351269cd431 upstream.

ufshcd_clkscale_enable_store() and ufshcd_auto_hibern8_update() resume the
UFS device W-LUN with ufshcd_rpm_get_sync() and ignore its return value.

For clkscale_enable:

 1. The W-LUN is runtime suspended and clock scaling is disabled.
 2. User space writes 1 to clkscale_enable.
 3. ufshcd_clkscale_enable_store() calls ufshcd_rpm_get_sync().
 4. The W-LUN runtime resume fails and the W-LUN stays suspended.
 5. ufshcd_rpm_get_sync() returns a negative errno, which is ignored.
 6. ufshcd_clkscale_enable_store() enables clock scaling and resumes
    devfreq while the W-LUN is still suspended.

For auto_hibern8:

 1. The W-LUN starts a runtime suspend.
 2. User space writes a new value to auto_hibern8.
 3. ufshcd_auto_hibern8_update() sees that the W-LUN is not yet
    suspended and calls ufshcd_rpm_get_sync().
 4. ufshcd_rpm_get_sync() waits for the runtime suspend to finish and
    then runs the W-LUN runtime resume.
 5. The W-LUN runtime resume fails and the W-LUN stays suspended.
 6. ufshcd_rpm_get_sync() returns a negative errno, which is ignored.
 7. ufshcd_auto_hibern8_update() writes REG_AUTO_HIBERNATE_IDLE_TIMER
    while the W-LUN is still suspended.

Add ufshcd_rpm_resume_and_get() wrapping pm_runtime_resume_and_get() so
failed resumes drop the usage reference automatically, and return early in
ufshcd_clkscale_enable_store() and ufshcd_auto_hibern8_update() when it
fails.

Fixes: b294ff3e3449 ("scsi: ufs: core: Enable power management for wlun")
Cc: stable@vger.kernel.org
Signed-off-by: Stanley Jhu <stanleyjhu@google.com>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Reviewed-by: Peter Wang <peter.wang@mediatek.com>
Link: https://patch.msgid.link/20261029040003.2100003-3-stanleyjhu@google.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/ufs/core/ufshcd-priv.h |    5 +++++
 drivers/ufs/core/ufshcd.c      |    7 +++++--
 2 files changed, 10 insertions(+), 2 deletions(-)

--- a/drivers/ufs/core/ufshcd-priv.h
+++ b/drivers/ufs/core/ufshcd-priv.h
@@ -317,6 +317,11 @@ static inline int ufshcd_rpm_get_sync(st
 	return pm_runtime_get_sync(&hba->ufs_device_wlun->sdev_gendev);
 }
 
+static inline int ufshcd_rpm_resume_and_get(struct ufs_hba *hba)
+{
+	return pm_runtime_resume_and_get(&hba->ufs_device_wlun->sdev_gendev);
+}
+
 static inline int ufshcd_rpm_get_if_active(struct ufs_hba *hba)
 {
 	return pm_runtime_get_if_active(&hba->ufs_device_wlun->sdev_gendev);
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -1778,7 +1778,9 @@ static ssize_t ufshcd_clkscale_enable_st
 	if (value == hba->clk_scaling.is_enabled)
 		goto out;
 
-	ufshcd_rpm_get_sync(hba);
+	err = ufshcd_rpm_resume_and_get(hba);
+	if (err)
+		goto out;
 	ufshcd_hold(hba);
 
 	hba->clk_scaling.is_enabled = value;
@@ -4542,7 +4544,8 @@ void ufshcd_auto_hibern8_update(struct u
 
 	WRITE_ONCE(hba->ahit, ahit);
 	if (!pm_runtime_suspended(&hba->ufs_device_wlun->sdev_gendev)) {
-		ufshcd_rpm_get_sync(hba);
+		if (ufshcd_rpm_resume_and_get(hba))
+			return;
 		ufshcd_hold(hba);
 		ufshcd_configure_auto_hibern8(hba);
 		ufshcd_release(hba);


