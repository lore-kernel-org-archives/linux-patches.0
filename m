Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386826;
	b=QfxM0XxOMGZb8kblhMWPNnz7EuAYdwZXGhQUMHZEvOr9pw/niavv+qEnCm1J+QPJ4iSo
	 MnFCMSteHWLBsnP7thbSO0w9pX5hCF+kQVTUh+v8tVYCqsieDeB0nygr9t99b6E0vhIJs
	 Nq5ptwqrGBXP44Uh0I/lQ+4Ef0zb0y4MoS/2xKb41BlRpvrv7i/DyLSwyMSLkszPX45Ez
	 TYKEWv4dQP30z4ijHl9Oz4PbG7OUFeav86iU1O9EYZMp3BEqK0GXfQJ5aqmrW1Z4H62zc
	 8a6OfmAP4Z4Fil+b5eTmReh747CSOzPdrN0JwHfnFn9zdkP+owMjdwgf+JqcFvG25+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386826;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NNwMe5WFMbxbjoLZJFNyz2FFp1aQNg6FqVUzByv7h/E=;
	b=Roj1St6Yun3OL/1512LIA2OgY4vjodh7oBFmmTbSrNcnC7h1YMzvR1jIvPI3qkm4f7fx
	 96xEXHsg8rUWGdgfHycGhbDhEeYDcqHVEi4QMqO6NF2yWfHjJW3yNl/RqMQ/ONdv5yLjs
	 k++//tXKOlOwe+L6IMM6oVpVzHvvCc1rLykatd3mtfqU8RzWq9zc0JZr/WnkvaYpCdw8C
	 AAsMs1e/NeRswXSR1MlRNYye9MTh7kNAXuOq+yo4QUtdUJz+oHD/e5aDGmJybbtZosaMI
	 4HDHCwW7mjS5V7W46u9mNX5xNV2ds9+y8n2Zz2Aw/G/hkBQ/bhA8t7iXDkQSWCj617A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ujQ0HLHB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FAC9606A322;
	Fri,  4 Dec 2026 12:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ujQ0HLHB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6FC81F00897;
	Fri,  4 Dec 2026 12:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386826;
	bh=NNwMe5WFMbxbjoLZJFNyz2FFp1aQNg6FqVUzByv7h/E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ujQ0HLHB3jvZXhVjlJ/odOAu6Enc6GNOc8HpgtSpByyLAlI/4vAvZEFhisHju2cF6
	 8P6aX7s4fJZE2Ggp0ZSyrsm+4KzqZiIgc4XEJ1VNI5Un2MVKobU+76wbxmQZvUaZ1Z
	 HYn2GnsrE017/fdwQw0UvpoXIWwVXvAJM+U46b6g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christoph Hellwig <hch@lst.de>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.6 1113/1167] nvmet-fc: reject duplicate queue IDs on Create Connection
Date: Fri,  4 Dec 2026 19:09:00 +0900
Message-ID: <20261204100731.181991009@linuxfoundation.org>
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

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit 153eac284ebf68be74993643e9b2fe2f9b2b1d88 upstream.

nvmet_fc_alloc_target_queue() stores the new queue with

	WARN_ON(assoc->queues[qid]);
	assoc->queues[qid] = queue;

The queue ID comes straight from the Create Connection LS and is only
checked against NVMET_NR_QUEUES.  A remote initiator can send a second
Create Connection for a queue ID that already exists, or send queue ID 0
which was already created as the admin queue by Create Association.  The
WARN fires and the old pointer is overwritten: the old queue's base
reference is never put, so its workqueue, nvmet_sq and nvmet_cq are
never released.  For the admin queue this also leaves the controller
reference unreachable from nvmet_fc_delete_target_assoc(), so the
controller and its subsystem reference leak permanently.

Publish the queue with cmpxchg() and destroy the newly created queue if
the slot is already taken, returning the normal queue allocation error
to the initiator.  This keeps the existing error path and makes both
duplicate and admin queue IDs fail cleanly.

Fixes: c53432030d86 ("nvme-fabrics: Add target support for FC transport")
Cc: stable@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/target/fc.c |   13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

--- a/drivers/nvme/target/fc.c
+++ b/drivers/nvme/target/fc.c
@@ -822,8 +822,17 @@ nvmet_fc_alloc_target_queue(struct nvmet
 	if (ret)
 		goto out_fail_iodlist;
 
-	WARN_ON(assoc->queues[qid]);
-	assoc->queues[qid] = queue;
+	/*
+	 * Publish the queue only if the slot is still free.  A Create
+	 * Connection may arrive twice for the same queue ID, or with the
+	 * admin queue ID that was created by Create Association; replacing
+	 * the old pointer would leak that queue and its controller
+	 * reference forever.
+	 */
+	if (cmpxchg(&assoc->queues[qid], NULL, queue)) {
+		nvmet_sq_destroy(&queue->nvme_sq);
+		goto out_fail_iodlist;
+	}
 
 	return queue;
 


