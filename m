Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436817;
	b=5nnipw6uwu5Tkj7dEoXuyp5XKNjeU6FgJtDLYH/+X6xO/EN29XYJ9DwV1VbmvAOM36I5
	 kY0BA5KP6pRVWBbm62pc9E3M9iY9ga68Q0otBIdO9Uwv5huSP0IiP1EInBydP5HcEIJJe
	 cJGdlJzQlTUZSrz+/mNvEeHxlx2e1P8kO3mP2jdO2S8xsNJ73UKwAPR1HbyJXGZTqjv6u
	 Z5cfXZAuMbQ2jkmp6CaU4Ci7zze+DFwe0JDveAWlr8DkHFilYi+kKc/sq0oLHpzmmdlQe
	 KVZZ6CskrDYGReQ3hzW/vH+x8WucNxYKhnjXfHi4NDafGzdyIh1Jc/e1p9+46/jpvQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436817;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ioWIEo+3zWXy9pZP8D1Y2GJGcCkY0szMIOtdMImNajo=;
	b=cwUbvLcmohJ8rRavGl3phga5tcgsJQz4zzk0lMC55uFRquqR30Iw3g5TrQTqb2yl77Z+
	 HY5PhH0QP9DTInHWf5PgRFUhUwFzmP8koirXuUDlN04DdEaEoJXY4c8d2C7j/0vd4tTkL
	 jFDotxo9krbWSNUEW604ddvqgQLPiG2XfnqdM2JSxEn0ZM/Ejk+rmaahUkJpfewz/YQxO
	 BgIngpcvJLeGo7RIalbGDHXbg8p1P/emE6gRRDp8DJYS9+opetqd8WMgo1F8SZVZNMibP
	 YaKdq7L4oMlpTlbTia8Nzyc0kTgAs63ZkR1BTIoVw4z+n2bRUL2RqXU9dR0agzeCIyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LnwcqwqR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78352606A32F;
	Wed, 16 Dec 2026 16:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LnwcqwqR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89F321F00936;
	Wed, 16 Dec 2026 16:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436817;
	bh=ioWIEo+3zWXy9pZP8D1Y2GJGcCkY0szMIOtdMImNajo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LnwcqwqRnwr9fITF6XIWyCq2qmREIddDTJY1ZdYZUUNLTNkis+aYIcx3huL6Yii45
	 tiRcAg56ZH3ESqbAmqU8LDyIVbQnYdWlyyFGDENkPHzKxfH8JQWAUfIQ8jUVaXLu3y
	 y/lrj6u+uAkng4NV/ny5O85FfGk/o1S7fPHwoXeg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tao Zou <zoutao@linux.alibaba.com>,
	Bodo Stroesser <bostroesser@gmail.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 069/986] scsi: target: tcmu: Fix inode use-after-free in global data block pool
Date: Wed, 16 Dec 2026 15:38:48 +0100
Message-ID: <20261216145331.292182322@linuxfoundation.org>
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
index 72878700b1a6c..38e6b7d62b8a1 100644
--- a/drivers/target/target_core_user.c
+++ b/drivers/target/target_core_user.c
@@ -1950,7 +1950,9 @@ static int tcmu_open(struct uio_info *info, struct inode *inode)
 	if (test_and_set_bit(TCMU_DEV_BIT_OPEN, &udev->flags))
 		return -EBUSY;
 
+	mutex_lock(&udev->cmdr_lock);
 	udev->inode = inode;
+	mutex_unlock(&udev->cmdr_lock);
 
 	pr_debug("open\n");
 
@@ -1991,6 +1993,7 @@ static int tcmu_release(struct uio_info *info, struct inode *inode)
 	if (freed && list_empty(&udev->tmr_queue))
 		run_qfull_queue(udev, false);
 
+	udev->inode = NULL;
 	mutex_unlock(&udev->cmdr_lock);
 
 	clear_bit(TCMU_DEV_BIT_OPEN, &udev->flags);
@@ -3249,7 +3252,9 @@ static void find_free_blocks(void)
 
 		/* Here will truncate the data area from off */
 		off = udev->data_off + (loff_t)start * udev->data_blk_size;
-		unmap_mapping_range(udev->inode->i_mapping, off, 0, 1);
+		/* All VMAs are closed before the last fput calls tcmu_release(). */
+		if (udev->inode)
+			unmap_mapping_range(udev->inode->i_mapping, off, 0, 1);
 
 		mutex_unlock(&udev->cmdr_lock);
 
-- 
2.53.0



