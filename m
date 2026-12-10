Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916527;
	b=QYjLfUTa4BJeygEUOAlChsxOqaMt4znH5Ns03sINhMjr8ZaurTNX6tvjWzV0Nrwv90H3
	 +VwcseZQu/l6WX4NYZFZf3FwE/drqGC4Xf1fmWxckN/Ry4w2XazYBifTYSd3WxrSj5pcu
	 btivEPjyJR9Bb6j++8gTURwW/UK0Cd288aDhSGgXiS5H4i2a0RxmAt5o1y5Zc7h0iQU80
	 Ta3XDpEYHmliETzLKVK36IstzZ3d65Qb04O+lVVLT6T0X1XLVvMwyhBbs5JxQOHyLSU1p
	 gOfCy7VJ7nH+PWcQBvQFrzajfHgVSLLCPcfrZJalNvdohF/qdO7clQmMr0rlp28hw7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916527;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eIwfofcdi0DuXHHWjxZ+7oxuolTJjSy1Oxu2eZvTZXw=;
	b=A7oKtu6KLFWSvcsimC7BcEQX/IQHAxi0Wd6sWJRcHX/zL7gfiwZgpDXC17zQ+Wv8ZrdL
	 Z3kgUOnnu/fgZFH0WllFkhQZfRXDK/BwyW2bWfLGmoDJA3ZPOIzlrrCTr5Qax7Ve6wX7x
	 nkVR2pZcS60VoYV7tG45o8Wf3xy89vs9n9KTW18eKgp9AoWtPcaiWdLpfi/UWRxqfokGV
	 D52+lFYI8c+cbV/ihw+mR9/1JyxhzsQ0IbolUiv77xhLAbA3Mr67/pmCfrrUa8r5cIe0x
	 RvIU2kJHMkO0HWOrVnYRSbUu0owD+qkt+SoeW5nSajv1JdsAFZ71PeWMYmMKj7BaJbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yPBMZBz5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B78B606A31A;
	Thu, 10 Dec 2026 15:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yPBMZBz5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C1B61F00A04;
	Thu, 10 Dec 2026 15:28:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916527;
	bh=eIwfofcdi0DuXHHWjxZ+7oxuolTJjSy1Oxu2eZvTZXw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yPBMZBz50L2503wGSI8PHMHwjeP9DySz8/MApTRkcfO9CGzsbv4v081mAU6/nKW1T
	 jJYk1PadQjeS2hylxrJIZ64wngy17aVcFF5tJxQfHgYpmUZ2CqSZbZU22/FtZAAqr3
	 2KVCMvOqB80ScMbOb5Yp68x+nAXXMsZVARRHo1Ko=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stanley Jhu <stanleyjhu@google.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Peter Wang <peter.wang@mediatek.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 408/502] scsi: ufs: bsg: Abort ufs_bsg_request() when runtime resume fails
Date: Thu, 10 Dec 2026 14:39:16 +0100
Message-ID: <20261210134033.976842145@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ufs/core/ufs_bsg.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/core/ufs_bsg.c b/drivers/ufs/core/ufs_bsg.c
index a9e1d31725d91..c7df7d2b7c9a5 100644
--- a/drivers/ufs/core/ufs_bsg.c
+++ b/drivers/ufs/core/ufs_bsg.c
@@ -152,7 +152,9 @@ static int ufs_bsg_request(struct bsg_job *job)
 		goto out_complete;
 	}
 
-	ufshcd_rpm_get_sync(hba);
+	ret = ufshcd_rpm_resume_and_get(hba);
+	if (ret)
+		goto out_complete;
 
 	msgcode = bsg_request->msgcode;
 	switch (msgcode) {
-- 
2.53.0



