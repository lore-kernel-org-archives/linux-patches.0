Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442160;
	b=YKGDg0rvLanc0Yr0QQy5ogW8q/oOH7J4HugryOplxRV4kwzi+Hrx7dnt5rW1srQ7pNn5
	 jyWlPHENn7+JZ75RSr3WMVI26jT4CEnAy3KrpU6tuSAcReenRvDNrhy15GBU2zC6Ph8T7
	 PUxTHQQNlyJ5kOzTmZDVAbRKhuW6VbsIaexmbv91bNIOEm0JUF0TWbSCFeBoSMh36WgEq
	 t8vQZdIea0JKBvBgUFWjTYM5ArvIiSZodo8E7zLj58bu6XXjTGFBZrr6w+KhvLHBVhtp5
	 clocw7dwJA09MHuzGcSQ+fVjmGyNZVw8PvVxhVnRNGQaUwPMZ2kQOAEMtkW7gf33byQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442160;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I4SOd99jzaxpxkYY5MqS9s0WBwoJLZWffoFr0A1fgFw=;
	b=RmMp0xS4vjwLfEvn3K61LeyJg64Bq0Mw01Q+Y6wjpFvujptDF0mWdt3mxRm7I09JRD0n
	 mB0BJXl07vXtE3P+uDt8cN9sZOojDjSfQRGq+Sjz7XlNmPG2HOT03sjRfYHYg7AXu8ee9
	 ei6bavXOXGBU/Dt6CW117AiVj5JQ6+TafEFXVt4bmAFNF715oRIK2mokCa/TWKglQDq3/
	 39LSeHQ9B2gMmr/ZR7TdPqI3IMg2tjHzBBlnw2iM1MIEDwEmqfAkOvU3Tn4Hc+BVedASW
	 H2homc5uL3LHXtyPj8CrY6iNK+0NbhhbGxN9aqAALEWO+38LI76ahXuWTFbfiuiJr9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dNe8qoJO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB35606A31D;
	Wed, 16 Dec 2026 17:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dNe8qoJO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACE281F00936;
	Wed, 16 Dec 2026 17:29:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442160;
	bh=I4SOd99jzaxpxkYY5MqS9s0WBwoJLZWffoFr0A1fgFw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dNe8qoJOB+AgZPngR+xQ/8BlHtVihMubL5MlZC216vNZ7KJHw/884NIJ+r6LBTfPX
	 K2BKljNcP5n8J7QVUFucvCU1H6FVU2UIEEvQDL4Br1u8EvyvoxeMkQNDLV7/DVinIi
	 CmdilKcp6L1z0tCOZcrcsEAybc7OColGq4FARa1U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.12 683/747] nvme: bound the reservation report retry loop
Date: Wed, 16 Dec 2026 15:52:33 +0100
Message-ID: <20261216145323.751205860@linuxfoundation.org>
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

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit e02b31c13e4e19e41daee4920f427b3800b7f28d upstream.

nvme_pr_read_reservation() first reads the reservation status header to
learn the number of registrants, allocates a buffer of that size, and
then reads the full status.  If the registrant count changed in between,
it frees the buffer and jumps back to get_num_regs.  There is no limit on
the number of retries:

	if (num_regs != get_unaligned_le16(&rse->regctl)) {
		kfree(rse);
		goto get_num_regs;
	}

The count comes from the controller and a target that keeps flipping it
(possible for a malicious NVMe-oF target) makes the ioctl loop forever.
Each iteration issues two Reservation Report commands and allocates up
to struct_size(..., 65535) bytes, and the calling process ends up in an
uninterruptible loop that cannot be killed.  Daemons that issue this
ioctl, such as cluster lock managers, get stuck with it.

Allow the retry only a few times and report -EAGAIN when the controller
still does not provide a consistent report.

Fixes: 28c97ba38ff9 ("nvme: Add pr_ops read_reservation support")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/pr.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/nvme/host/pr.c
+++ b/drivers/nvme/host/pr.c
@@ -279,7 +279,7 @@ static int nvme_pr_read_reservation(stru
 		struct pr_held_reservation *resv)
 {
 	struct nvme_reservation_status_ext tmp_rse, *rse;
-	int ret, i, num_regs;
+	int ret, i, num_regs, retries = 0;
 	u32 rse_len;
 	bool eds;
 
@@ -309,6 +309,8 @@ get_num_regs:
 
 	if (num_regs != get_unaligned_le16(&rse->regctl)) {
 		kfree(rse);
+		if (++retries >= 3)
+			return -EAGAIN;
 		goto get_num_regs;
 	}
 


