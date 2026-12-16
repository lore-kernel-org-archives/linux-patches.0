Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436106;
	b=dYiyaLc4Lj9fzkcq2/gRm+qSFc7PlJjLsdzYNcYsEA5VzOIQgqxoM78T6T247aTjTvJJ
	 MaL8ImGxwfwkQfX8TbBIsOJpN60DmwswVJBSGQoJu9tLEsHW7Ng26WT4Je4JM+Wr6byY6
	 lyAVeccUItQZSOCbJ4gDC2lOH0DLE1RzbrvBJiiz/okLnsfCjq/Po0leaWnIQaxo7NIeE
	 Lppe6pmueY/gsUZASsh6d6+Tt09NZhzoLHzyIGlGdnClnwad2I7cjDGy/pVzsCgnDyoO/
	 2wtcdBrfhcLfwXytT3/bkEiGwsyHBf/BeHNuthUgn0Z4OVSP0c5YHETkJQLp8nCZiEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436106;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=daUY4vRzMjf7MUILs2H+/EfJ7hBFMIYWqyuDbvVmTls=;
	b=t+kQ1XL0ZroGGSqeuMgX0a7PJhOfeg5AMFC9wWtBlNzLKFIu/Ns2ZVNDvr8i5Q0d4Y6O
	 nmG58qrrBES/JO8FGDRYbfh1rO3TnpEeKkemP/CWyFDyA9qnlRetvxIhic/Xs39C3Se5Y
	 twKQ3Y2Eb13ung7L8/tZLt7WMlWi7wkKEPP/snLV8OTfuG6bqPBFoHIJ8TBy9cVx22fGh
	 YEaqg6ubZBcExzblw6E7K13YOKRDZYwCajrcZHhYGgdthpn19yqiGDiZNmvwtT1+OoUXx
	 P8GZXcsNan5WyrW2yBnUTfnaGy0zSyCh9vS6w9DGBVGL6oXETXTS/civ005S6+KOb+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hZ6g8ZBX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A8D606A321;
	Wed, 16 Dec 2026 15:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hZ6g8ZBX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F5F21F00936;
	Wed, 16 Dec 2026 15:48:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436106;
	bh=daUY4vRzMjf7MUILs2H+/EfJ7hBFMIYWqyuDbvVmTls=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hZ6g8ZBXXvXTF+jENVK8/A8BvMffe/+dZOQbwLR29XvB0AShhshYFcmIoDKeTKTwF
	 13bpbSiZwQfmg0xjrhakngQge0N1+QC/97kkcK9/HG8KjDz1yZYK0QtHo7Zi04DjwX
	 CXkZNvLsu5s9HZsbKGuE9RZRRTZD5htz9RJeGybs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 7.3 0936/1124] nvme: bound the reservation report retry loop
Date: Wed, 16 Dec 2026 15:51:17 +0100
Message-ID: <20261216145406.249033273@linuxfoundation.org>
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
 


