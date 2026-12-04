Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384089;
	b=JNYgK5nJHpc4yi0pNTULXa1U73U1nRwvyTmo7AfVhXEtULg1aKhwSq/bwUcYbPTC7W9n
	 FLyepH95566bkh1CEzUUHXlAgU/TI/1jlIOwz/QMrUUFHtiU0OcKY1VS5TxncEqrhVgeL
	 97+wbT5byQsslkfMlEWtApIrdRJyPk9mAu/XcUQcsw15HWUCc/G2OngfeFwwYmPgaiEQp
	 QeDZIMMkG359FY7e0Ktad+Whf+Fx7itr5XFXuxWDLuBjvujEVSK99P/wH4PU0Cd6UKf8B
	 +/8UYdoIjTLC6yJPFGEUH8KuAXxpqrP5WdVVkCTS6pXx/7ysLckBuBEWclMBOzSewyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384089;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GMNQTYs1WvjVKW6BUFPSE51YPexowvnbDEGaCq1q2gg=;
	b=VLEDZcF1nJjTjWnaZxN08m0kfT7zgoMQUh/9kSq5bDxixGeEgY6Sg9uGRVI9rYZR/UC6
	 PSu379KyAtIP5qThoD8TIA0nci0BPyAUypflRwpBdwZQJ9rjA6R1YEUNSLKSX+I9lP4eS
	 jfNR6ADtMxbCreaqwPGI9PjacUYbuqliL4JJsNzfAAFiwBEI5TXGJ6TgyWTPCtVTuvazk
	 aMs9eSFEb460RhBbe6zKfdHhBchGXczo141YOxoOojrmM+oRXtYslxLBYcxpTGWUdlWTx
	 KnTidaLwO/Gy48v/yN/DeFXiZkZhcO9w2IBwV6J61rzqBQGU8YCV7nnbZOoU8QPD9Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n7LumMob;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC3F606A322;
	Fri,  4 Dec 2026 11:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n7LumMob
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3504E1F000CE;
	Fri,  4 Dec 2026 11:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384089;
	bh=GMNQTYs1WvjVKW6BUFPSE51YPexowvnbDEGaCq1q2gg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n7LumMobmjMu5jtaIADsL3E8GUjxVaSTG24ysRmL3YMt+CXNTv2Dgv0g9FU7PUDTi
	 iGMnWsJHbQLEZLoBjQjnx/H5xy9ZaCdlMOeRV4oT3dn2rzb4UWZli08lyRj5n9sFFF
	 +urrAPnNm2MlPWDfSHwTqfWT3ddwCi+jKkWDPxUs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stanley Jhu <stanleyjhu@google.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Peter Wang <peter.wang@mediatek.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.12 490/555] scsi: ufs: bsg: Abort ufs_bsg_request() when runtime resume fails
Date: Fri,  4 Dec 2026 19:08:53 +0900
Message-ID: <20261204100627.732657610@linuxfoundation.org>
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

commit 2b8541edf7c43f0294c45d2e687bbc1288292f4e upstream.

ufs_bsg_request() resumes the UFS device W-LUN with ufshcd_rpm_get_sync()
and ignores its return value:

 1. The W-LUN is runtime suspended.
 2. User space submits a BSG request.
 3. ufs_bsg_request() calls ufshcd_rpm_get_sync().
 4. The W-LUN runtime resume fails and the W-LUN stays suspended.
 5. ufshcd_rpm_get_sync() returns a negative errno, which is ignored.
 6. ufs_bsg_request() dispatches the BSG command while the W-LUN is
    still suspended.

Use ufshcd_rpm_resume_and_get() and jump to out_complete on error so the
BSG job is completed via bsg_job_done() with the failure code without
dropping an unacquired runtime PM reference.

Fixes: b294ff3e3449 ("scsi: ufs: core: Enable power management for wlun")
Cc: stable@vger.kernel.org # needs "scsi: ufs: core: Introduce ufshcd_rpm_resume_and_get() helper"
Signed-off-by: Stanley Jhu <stanleyjhu@google.com>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Reviewed-by: Peter Wang <peter.wang@mediatek.com>
Link: https://patch.msgid.link/20261029040003.2100003-5-stanleyjhu@google.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/ufs/core/ufs_bsg.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/ufs/core/ufs_bsg.c
+++ b/drivers/ufs/core/ufs_bsg.c
@@ -152,7 +152,9 @@ static int ufs_bsg_request(struct bsg_jo
 		goto out_complete;
 	}
 
-	ufshcd_rpm_get_sync(hba);
+	ret = ufshcd_rpm_resume_and_get(hba);
+	if (ret)
+		goto out_complete;
 
 	msgcode = bsg_request->msgcode;
 	switch (msgcode) {


