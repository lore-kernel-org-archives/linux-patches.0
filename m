Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439702;
	b=wi5CdeIhlzuzAL9XB2+b1VgTM4OnlcTA6K/L7pa6IlDk0OcJL+bNQtYs8JBW5KcEm0v2
	 Q387rpqqvQJMlapXOX+zzhmkYR35WJgQilcDCf5jl2FxMmzo62qWUbZa/A590sBeCjSbE
	 nrdiapuYL+LQcl9Pt/QXlSoH7s9od4GYrTmaQQ07C7VX24diuYe4fn3uIg6sV6qbfddUl
	 zLchTrjnhIWZlvk9clx9JVVzSrng6c76StNqq8vK30cAB9RUdNUfQJWJmssteiKXOj+Ul
	 bZu56FIlycUYjck2AGqdYEZzR6T9ewGE70CANfA6yMvs1zu1ou4jQVsEwE0Hggs1FSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439702;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DST7f6pUu4CZlda+1dBlSSiDJjAOBKBOQTDee3GyzGc=;
	b=FPbSyO3tacqzJgfpXhUQaU0/Obx9DgSVAXeTz/sSRxre+Sl39woSDYtlBQd5pwf/bMAa
	 BJ8vBIgUhlME8/4WVihSDBEVczCH4KmOa8q1Ur3Orpu/wCe115aW2RmbESohMA9lfJKKO
	 QOMuMsE4Tqyzx7oB62o8S+vHZ85A2JbTRVPMGZbut2WkSv8KpRMcw6xGkQDYiGqQvjR9q
	 0FBYJH4YN1X5+XixZF8CuADyQAQiJ4G1lKDofV3jzkcP6nDLeMHXj0XgCwfILdJOhIXyh
	 lR0CotKwWO4YZWj1MObRMZZpAgSYwiPn2g6VP46N/RFl+6+Hzu3gNtMghsTV1RhVAZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KBUf+z+D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291B1606A31D;
	Wed, 16 Dec 2026 16:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KBUf+z+D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D23C1F0156B;
	Wed, 16 Dec 2026 16:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439702;
	bh=DST7f6pUu4CZlda+1dBlSSiDJjAOBKBOQTDee3GyzGc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KBUf+z+D60tBqzzUlVB6A8WU2UwSXGAn388tZ6F4g9JrL1CLx9a+mcHnEbUYkarCU
	 2/D60g+HdV+Km8htc75G7URbvZhVEBS5mWvj0XhaxYCZHRc93hMUYnAo1KFebRu9FH
	 8CxEYesBcrXm5vLVoV2pq4zJpeXcQX6HroBtt89E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Hannes Reinecke <hare@kernel.org>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.18 790/986] nvme-multipath: delete the ANATT timer after draining ana_work
Date: Wed, 16 Dec 2026 15:50:49 +0100
Message-ID: <20261216145347.856406307@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Guixin Liu <kanie@linux.alibaba.com>

commit 083775310ce4fa21fa80f82b852f85de05f30329 upstream.

nvme_mpath_stop() deletes the ANATT timer before cancelling ana_work.
An ana_work that is already past its controller state check can still
read the ANA log and arm the timer after the timer was deleted. The
controller is then freed with the timer armed, and nvme_anatt_timeout()
dereferences the freed controller when it fires.

Cancel ana_work before deleting the timer so it cannot be armed again.
Also delete the timer in nvme_mpath_uninit() after draining ana_work:
commit 9b657c565984 ("nvme: stop asynchronous event work before ANA
teardown") added the work drain there because ana_work has multiple
producers and nvme_mpath_stop() is skipped once ana_log_buf is NULL.
The timer needs the same treatment before the ANA resources are freed.

Fixes: 0d0b660f214d ("nvme: add ANA support")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/multipath.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -1024,8 +1024,8 @@ void nvme_mpath_stop(struct nvme_ctrl *c
 {
 	if (!nvme_ctrl_use_ana(ctrl))
 		return;
-	timer_delete_sync(&ctrl->anatt_timer);
 	cancel_work_sync(&ctrl->ana_work);
+	timer_delete_sync(&ctrl->anatt_timer);
 }
 
 #define SUBSYS_ATTR_RW(_name, _mode, _show, _store)  \
@@ -1429,6 +1429,7 @@ void nvme_mpath_uninit(struct nvme_ctrl
 	 * resources.
 	 */
 	cancel_work_sync(&ctrl->ana_work);
+	timer_delete_sync(&ctrl->anatt_timer);
 
 	kvfree(ctrl->ana_log_buf);
 	ctrl->ana_log_buf = NULL;


