Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439707;
	b=5mU0xI04/J+eXOgY/P0gaeNYL8u6Yuk69+wCLymyMgSgFxqNULn6PpmaUoenirj1Lyt3
	 LuCBqHpd3yFCFylOS+C/m29SzB54MUQIWVKSS4rLirzVolkJMTrnEqabgLEzvPA8svwoW
	 4cmu5UvoHi5dIXfXu9mOJhSv6vG5ERT97CQJcRLCaJ6ajnjiOS00ijO6ILe/Fi+iBa57a
	 OMdC+n5XM/fjHHT4guHABaTaJpmlsPnvJlAEMnAT5dqb2EwSB+KSEpd4XocvHOSihEo6o
	 xHhrAtE2N2fVmIyw9DJ8rQvzvfoRpANEUtI28QQxWnrs4PQ61aHU5X5ZTXlnLVgQmPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439707;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gHoVKv+UEw7bcqw0ewSy5C5+TDaEA60xMVO72jKM4OM=;
	b=RLi33eWqKE4zQUaT3C4cFKL2UeKYtBI8p09fnjmVpVu57c4AVdeedTzmgdsoja754wz5
	 V3nQE0zU3i89WtCY+bDNl61XMU6AlRyrKM+XQ71mfwh/TEmf9xsoDbThTbGdXfRpFeo/7
	 TCURTEzjIZhLn7fINGH8t0rYf5l+UkiJaLvxn/GUuZSVpN1efI2gB+nxCM+TPBHpPuTog
	 MQLdnMEZmUS/ZMAh0x2ZoVpLnlUShMKvFEtrc/2v/S2WN5Bi7gGzIguJs0GZPBWtq6hv0
	 RhorcnZdCcOvS98mi8Npin0TtuxEYCLbolUztH9Iquxjpi7FlEl5m4hnEsOtDYJ60rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=scc5ho7r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED33606A31D;
	Wed, 16 Dec 2026 16:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=scc5ho7r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FA161F01566;
	Wed, 16 Dec 2026 16:48:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439707;
	bh=gHoVKv+UEw7bcqw0ewSy5C5+TDaEA60xMVO72jKM4OM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=scc5ho7rljIaAHib9tIQo/DzxBQVzz+C77f7JQkXbK8vk4VmcvTb+kZ8XV0Jr87wb
	 vNSyX5wa7BRJv97xGfdZtIcK3qwWcX62CioEMaxukGgCuuIyadU7jEyTf7RDd/hogl
	 uIUOkE+jo+KqR3axNal55UjIv49q1lYdyZIq9mGU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.18 792/986] nvme: bound the reservation report retry loop
Date: Wed, 16 Dec 2026 15:50:51 +0100
Message-ID: <20261216145347.904300072@linuxfoundation.org>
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
 


