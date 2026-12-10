Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917828;
	b=42SVgwVHjD0IQmoPtyDJhm6JSCT8dzRb+Nakglm/iTTig1rjWaE6qVuR6bOI5Z3dBb9F
	 JlFOMEZyJLgkrMBRBbPYm1ApIet1G1CbspsGLVY3ZPAWn18BCl8x2AC2ro9JYZf3ckDfk
	 bhUtOAH8/b9mltH0ScLfraCH+8V0vS3cejLqdeFboaodFH0Y2oL02HZLH0ul0cXMbaSTp
	 kayOG2sJA06U1+qKeHtcB97GRLgWc1D1knRk+s+AQ6QfseL0c+be+C8nor6EkXQ/FPlCb
	 w01vabFybr170eDbpCaBajbxcb8TgCnFcqe6MzSns3gtP0s6UxthkgTfyXSLAxDhJxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917828;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EVtnSJw6Va4c1NrrsCAwOv+4j5Z1O9pqVJv/Cr4fx/o=;
	b=mKBE82r1WZq0G7n0WADH1TpFdwI1fQI7gjS0DsdwKmDXRHupFO1++VAWpHfCqojajkta
	 +CaQ8b4HRX+hQZ3GW/XtIlGbYDz25Kkn+6KrunaDFDE1bQBOuz6azL9C7tgjdLBcBRqmy
	 KMpM9F8gwCQn08ujhqWm4mJJEyoiQNw6Z9NALEvpwwVcOW9Usfxe6xNE62Z6SugXaUmd3
	 GQYMy+pj6eDiRLq9TFoT6TjBT01KpZIZk8MpjTYiPM+LSA9QUoBFzpylNtSwURb7pTk5q
	 BqYW8LLHstAMg94VDfYuxG4u5ty/nVTfaL/mdg3gfGucecnvMtwYPlUEWn3kGsrPxmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KDXOVUCe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9699606A31A;
	Thu, 10 Dec 2026 15:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KDXOVUCe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48B911F0092B;
	Thu, 10 Dec 2026 15:50:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917827;
	bh=EVtnSJw6Va4c1NrrsCAwOv+4j5Z1O9pqVJv/Cr4fx/o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KDXOVUCe2HKwHhA+LQOnfdc8dpz0wfD34eZR5giFbqklVrGzIK539yYLwLOviF3jl
	 +SgjPBDZOtK1NrQ/KElqUXQvZHB/hbwlu1XHUHy9f7Cv8ACCzdkueaD41kHcs9gMVM
	 1NCms4qwOs7a8+4DY9oMpKwDyDmh4RSLsEyteIM4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stanley Jhu <stanleyjhu@google.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Peter Wang <peter.wang@mediatek.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 369/443] scsi: ufs: bsg: Abort ufs_bsg_request() when runtime resume fails
Date: Thu, 10 Dec 2026 14:39:32 +0100
Message-ID: <20261210134029.902369532@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Stanley Jhu <stanleyjhu@google.com>

[ Upstream commit 2b8541edf7c43f0294c45d2e687bbc1288292f4e ]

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
[ sashal: Changed the error jump target from out_complete to out. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ufs/core/ufs_bsg.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/core/ufs_bsg.c b/drivers/ufs/core/ufs_bsg.c
index f09ebdfe711e7..b76eb949b2771 100644
--- a/drivers/ufs/core/ufs_bsg.c
+++ b/drivers/ufs/core/ufs_bsg.c
@@ -103,7 +103,9 @@ static int ufs_bsg_request(struct bsg_job *job)
 
 	memset(job->reply, 0, job->reply_len);
 
-	ufshcd_rpm_get_sync(hba);
+	ret = ufshcd_rpm_resume_and_get(hba);
+	if (ret)
+		goto out;
 
 	msgcode = bsg_request->msgcode;
 	switch (msgcode) {
-- 
2.53.0



