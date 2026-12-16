Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436100;
	b=Kz2VPsSjP0/K1hWBEeSwCJGWK4LXr8ILmx9mroPyfYZNPnTIzUsDZ6UArnDFXeNIVf4d
	 2Z9AH5CDa5P9mo4PR02MfqqJu9W01dbA60ZUh8pap8IZVNwFkr8o6TV28UvkdL5uI9rZ4
	 2VlNznXAFcSEpufW2J8KDt0NiF/z4S2wZ3r5680tANKeHUnLDwWJ5t5v5nudN8QBAVbIM
	 DJkVHbDUmht7faSA+8wgpQKTTQjusRdaSBnVkRwpv/bfpbZK1T8T00RB0eduKNRdYaFrT
	 xY8PHm7/cu5X+nLENOZZyEkcoO3MSIwyvBb3CF+CAPg2DO5MaX5OG3+sRnZtAroHoCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436100;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q5SZMc5lId3oHX7DkZIa55MAEmouWb4E9yWIvjQb2lo=;
	b=VoqoIe0KFREEq5nCBWfSu2aBEz7zphhuOeXPj2CYd2hnWJYVLMPdAJOyUSLn9U7QGjfw
	 72tO6+N7yj//jfhUkUZKylsxVpifDT/nTeSI8ojefx666jvt/J4PWk5uGfuZRhElpGKY3
	 7Px17k4ghA4crgBTv4P0f7h22awc4V0FdDa1rWH3xUXjDYX7OkH18YwLswEd4dhPOpaDL
	 5Or5wGDISFlDxQ03eIeS3HYhmqg6S+ToshQE09BQCXXp08Lg6IQc3/MrYvUis6eQO5quq
	 G/6BmB3M43/CJRGuWzYlb4IN1gQTp0TRNNSZnh9HELrOsxA7GvbwAuor/G+EfgjsMiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q8wIIGHj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5AC606A31D;
	Wed, 16 Dec 2026 15:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q8wIIGHj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD4BF1F01568;
	Wed, 16 Dec 2026 15:48:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436100;
	bh=q5SZMc5lId3oHX7DkZIa55MAEmouWb4E9yWIvjQb2lo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q8wIIGHjgnefRtNur1R8c3SdIoud/86ONSyhoqmmB0Z1Gpud5yUHLgWU6J+dLTfmm
	 JK4HoG5JpiNd6xUC0lO79nQmbRFRVuIodqy2oCJnkjdFTQIZ5dL8ajZ8TJf3k8Hq09
	 CQEMNyh/90aG0OvRU2HdYqhMPUtgvYeJ5PoeMZUE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Hannes Reinecke <hare@kernel.org>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 7.3 0934/1124] nvme-multipath: delete the ANATT timer after draining ana_work
Date: Wed, 16 Dec 2026 15:51:15 +0100
Message-ID: <20261216145406.202820817@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -1031,8 +1031,8 @@ void nvme_mpath_stop(struct nvme_ctrl *c
 {
 	if (!nvme_ctrl_use_ana(ctrl))
 		return;
-	timer_delete_sync(&ctrl->anatt_timer);
 	cancel_work_sync(&ctrl->ana_work);
+	timer_delete_sync(&ctrl->anatt_timer);
 }
 
 #define SUBSYS_ATTR_RW(_name, _mode, _show, _store)  \
@@ -1514,6 +1514,7 @@ void nvme_mpath_uninit(struct nvme_ctrl
 	 * resources.
 	 */
 	cancel_work_sync(&ctrl->ana_work);
+	timer_delete_sync(&ctrl->anatt_timer);
 
 	kvfree(ctrl->ana_log_buf);
 	ctrl->ana_log_buf = NULL;


