Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440421;
	b=0vjzMeKrOUKl/P6JjTdwHtN+q5/k7XG0QL3lZRqzJqF7o6Wh9KJ8+oF23e75yVbVP8sD
	 j8MIfrB/S3mKooxiAP6wPDCkbK2nl3KlTr0IEaTqu4wQQ1NQi6TYBT4qViLgG/U6a4SSM
	 nY62Ep+ygtDym2JNx/keuGhNcdHYsgcBfzXgV3Pna1anXj6NpB+Nf1jTiPrJTudtopG5z
	 vv885nx622zfBMDmXcE9LZ00SlXR/imW/JzSY7N7cCFZ/cFlBXGKmgYNvwl9T4gSL0YLe
	 ygwpDUd2XGa7WF/mEr/6Kc8QyeTmxMgKnTXhuY5QZAowMExbOuwVosl1tW6wqSTIEDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440421;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X62RZcglhmniWVYlA4zapU1xX5NiSOe8gfaBGGirGKM=;
	b=rAo3NNDnnMPwC/gO9f12n6o/JjWjZkqlR7VG1UpnAdnFgNcUD7eGTbgGFdE+tiyJAVbR
	 nqGX3Ov9T24yCluDmovR8aqvCi8gM2HjzW8gmudG0iBzRQ/JWNXsW4QRoWnTLyhvnPOGv
	 mIy5Sj8ZKWxwJ2vFcIcm7DqNGeRm70kD0CRa0LhK4ErwXeRBQdPCgSdLNii39N9x+iM9L
	 ySFr05RzoHDSHVw6odjAkA3bH7DjNQaM/W5Vst05oEKpw736GYqJzvl8YMirxTwCQD4nB
	 H2CksHk9ds2dyb161sdIubdtDIEZT02iwMRk8Qw52det5LBSNxiPLn7XhqmmyGxBQ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bb0LHcIw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D2B606A32C;
	Wed, 16 Dec 2026 17:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bb0LHcIw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD83F1F01565;
	Wed, 16 Dec 2026 17:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440421;
	bh=X62RZcglhmniWVYlA4zapU1xX5NiSOe8gfaBGGirGKM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bb0LHcIwT82Hw65Y8mW4nBKpHvnRUC9kQY0w40D8c23e6E3X2CsMGhFlthdLAOpn6
	 4lOTRxBba0bV3rDZEMWaEKrklYA0K0zxd7Ex2D1YTsLPVD6P1pLpJxQfAE0oKFtvUY
	 4DkifyDFUJvnf7wW4GPEr1uqG9hp1A+v5C0HI6wI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nilay Shroff <nilay@linux.ibm.com>,
	Christoph Hellwig <hch@lst.de>,
	Hannes Reinecke <hare@suse.de>,
	Ming Lei <ming.lei@redhat.com>,
	Jens Axboe <axboe@kernel.dk>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 055/747] block: move blk_mq_add_queue_tag_set() after blk_mq_map_swqueue()
Date: Wed, 16 Dec 2026 15:42:05 +0100
Message-ID: <20261216145307.053377260@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Ming Lei <ming.lei@redhat.com>

commit f24d47edd1119b162a986bf1e88f30ec88c28029 upstream.

Move blk_mq_add_queue_tag_set() after blk_mq_map_swqueue(), and publish
this request queue to tagset after everything is setup.

This way is safe because BLK_MQ_F_TAG_QUEUE_SHARED isn't used by
blk_mq_map_swqueue(), and this flag is mainly checked in fast IO code
path.

Prepare for removing ->elevator_lock from blk_mq_map_swqueue() which
is supposed to be called when elevator switch can't be done.

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Hannes Reinecke <hare@suse.de>
Reported-by: Nilay Shroff <nilay@linux.ibm.com>
Closes: https://lore.kernel.org/linux-block/567cb7ab-23d6-4cee-a915-c8cdac903ddd@linux.ibm.com/
Signed-off-by: Ming Lei <ming.lei@redhat.com>
Link: https://lore.kernel.org/r/20250505141805.2751237-2-ming.lei@redhat.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 block/blk-mq.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/block/blk-mq.c b/block/blk-mq.c
index ff05eb1050992..e4c14b08ceb7e 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -4593,8 +4593,8 @@ int blk_mq_init_allocated_queue(struct blk_mq_tag_set *set,
 	q->nr_requests = set->queue_depth;
 
 	blk_mq_init_cpu_queues(q, set->nr_hw_queues);
-	blk_mq_add_queue_tag_set(set, q);
 	blk_mq_map_swqueue(q);
+	blk_mq_add_queue_tag_set(set, q);
 	return 0;
 
 err_hctxs:
-- 
2.53.0



