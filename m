Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432994;
	b=0+wKQa3pT8Gv/PO8MUMVLfFsvXCKQBcyOB/j8aPoIUbab/BuPq8bGutqBfVjCcqnPb0n
	 VNqeJkjDAnwKlouh1rpuWu3eH1DSY9kJIBmR8U6nsF3bvM1IRtcpc76wxMIvpiq14cY9C
	 Vdkq0v78Zf5ASEpa1cYbPEXkOYwTu3awyTLcCg7k3GclNrxeS8CoX64T9rsK53jvi3nLe
	 bFm7XkOmYxOSPFi2Uamb36znIDGIn918fBItaPyauuTfRXww93YoErDWiMbQ/lCa6E4gx
	 +vns8EIvqoRpCvf80lBZbFMjfs6AxWVbhqVZn2m8/l7rAM+wZZVenJjRWXMsQPEHiog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432994;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8LwiqRluWFnZchdqiqdZsve/oAXuhYrcCGJUdrp6uHk=;
	b=EztEVruOiO/qWD4uqAVphgMSclMXd7bAL9ORlNykpz7xQwGUO9t7I1PuLrmfLeH6dQAL
	 tavSKIqeXUA5KARb0Cv3my6HYZld7ScCNE7oJ20zZ3p8VuBuh80yYEso1TBttwmHDny9a
	 WfRzz7foAvTr5y+BDRuPqlf5gkT6ONU9RwuMCgjJtUZ5mvZNBdzU/PAj0H0Z0GmSm7dXm
	 ppYuIQAcIcepFUOwwasAQ8/3pcMQRAQU5buJmRMffjNU2vqeQ76B72C6ADUUYxJwIUyAX
	 zYtR0p4n7NIm+BdpWAUBXFeSUhgRsd5Yu/tyl4f7uW/yjVwipHJG+L/N0jOYJbMQ08Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bDQyzhRK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9CA606A31D;
	Wed, 16 Dec 2026 14:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bDQyzhRK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98C461F00936;
	Wed, 16 Dec 2026 14:56:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432994;
	bh=8LwiqRluWFnZchdqiqdZsve/oAXuhYrcCGJUdrp6uHk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bDQyzhRKyzUh5GrLS4ZvH71EzEkX15ELMKNwrl/dGuPpmgFFI2Jv/KxLn4Xe1sZp9
	 naWKwMnqCP3gfZ5fdXCj+NIdaZx5yuealFFCJPgQ28KQdUbIIX0P7LA3RkTbzX46oN
	 r7oyha0hMklKr0s4PF0RJuwSx4Oq9XiZmCwErX8s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tao Zou <zoutao@linux.alibaba.com>,
	Bodo Stroesser <bostroesser@gmail.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0048/1124] scsi: target: tcmu: Fix inode use-after-free in global data block pool
Date: Wed, 16 Dec 2026 15:36:29 +0100
Message-ID: <20261216145343.885802144@linuxfoundation.org>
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

From: Tao Zou <zoutao@linux.alibaba.com>

[ Upstream commit bcb67621a580ad3850ed47d953bdd93576e67c11 ]

tcmu_open() stores the character device inode in udev->inode, but
tcmu_release() does not clear it.  If tcmu-runner exits while the LIO
configuration remains, delayed global data-block reclaim can later
dereference the stale inode in unmap_mapping_range() after the VFS has
freed it.

The open file and its VMAs already keep the inode alive while mappings
exist, so no additional inode reference is needed.  Protect the pointer
with cmdr_lock, clear it in tcmu_release(), and skip only the mapping
invalidation after the final close.  Block reclamation still runs.

Fixes: b6df4b79a551 ("tcmu: Add global data block pool support")
Signed-off-by: Tao Zou <zoutao@linux.alibaba.com>
Reviewed-by: Bodo Stroesser <bostroesser@gmail.com>
Link: https://patch.msgid.link/20261128132934.11219-2-zoutao@linux.alibaba.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/target/target_core_user.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/target/target_core_user.c b/drivers/target/target_core_user.c
index 839d5b2e72506..4b7dd09054c27 100644
--- a/drivers/target/target_core_user.c
+++ b/drivers/target/target_core_user.c
@@ -1960,7 +1960,9 @@ static int tcmu_open(struct uio_info *info, struct inode *inode)
 	if (test_and_set_bit(TCMU_DEV_BIT_OPEN, &udev->flags))
 		return -EBUSY;
 
+	mutex_lock(&udev->cmdr_lock);
 	udev->inode = inode;
+	mutex_unlock(&udev->cmdr_lock);
 
 	pr_debug("open\n");
 
@@ -2001,6 +2003,7 @@ static int tcmu_release(struct uio_info *info, struct inode *inode)
 	if (freed && list_empty(&udev->tmr_queue))
 		run_qfull_queue(udev, false);
 
+	udev->inode = NULL;
 	mutex_unlock(&udev->cmdr_lock);
 
 	clear_bit(TCMU_DEV_BIT_OPEN, &udev->flags);
@@ -3259,7 +3262,9 @@ static void find_free_blocks(void)
 
 		/* Here will truncate the data area from off */
 		off = udev->data_off + (loff_t)start * udev->data_blk_size;
-		unmap_mapping_range(udev->inode->i_mapping, off, 0, 1);
+		/* All VMAs are closed before the last fput calls tcmu_release(). */
+		if (udev->inode)
+			unmap_mapping_range(udev->inode->i_mapping, off, 0, 1);
 
 		mutex_unlock(&udev->cmdr_lock);
 
-- 
2.53.0



