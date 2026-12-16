Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442094;
	b=mPlpSM/DO6Fs6KsQ9zQ1Kkmk5fwIig22+C+avilN0QRSFb7ObkZNChZRBgglnA0kQCJq
	 tBkhCFuhMNdkbeZuppTylxwehCJbUJDci4GLcX3k/30lRAFGYklEe6LAT+DabHD2htc5X
	 mlvP9K5Z2Ey8Gv4jYojeDjB7AW3wT+lGGQEWBWeM0TxZrsBti8QGVzD6G5b9m/gjuw8Mt
	 M6LvEminsMLQSX+KuK5jFidT8p1Ad130l6Qb9ig+SCB6mU3aXK8zI9hTEg2SFsHBKP8Mn
	 xHAM/pRKsSi+kw+dxxMvej9W1VzUUkInkIh8vK0g5rMjCFlc3fiTx4/xTrVA0GhPhBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442094;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zpK35SvQ9lGKLjDpJ94GF0eyHYRWbI01Z3VD18UTY4o=;
	b=OE0QRy4xkUqq2Hbgipp212Qq0UuqRkH6PcadpA4ygbFA/gcSzLCLHdGtfoC+PXU0qUzO
	 121By0dGiB8qWAlHTFSYcmBqKkhBb2X3wus/woVMZsyDReus57sXgItC3kL0v9xMFJAgC
	 gXrJ/DFxtNgUg1K+PhctKoCxB/uUH7F/a52Bbl2XdtO+s3a8ncpqAAkbr/5rAwn8sOicm
	 XJLpXqHfshVVb7CeyJHRmymuZKagguHrM3PsnNqRH5svz4nJ1UE1YLIGiXTGsB3/9X1NJ
	 MMcC8pg0g1iP4WSkMCBBZqWXYCe7RmyD0gQNiED0jJT+xLxsjt2lVb3g/XXjkU6D6eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P0CR2ERk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1863F606A327;
	Wed, 16 Dec 2026 17:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P0CR2ERk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 650D01F01562;
	Wed, 16 Dec 2026 17:28:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442093;
	bh=zpK35SvQ9lGKLjDpJ94GF0eyHYRWbI01Z3VD18UTY4o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P0CR2ERkNERDen4BIjB+e7gM+IblflTxCJfpbvhWntf80R4QCcN9Mvj+S7jqglaK8
	 goaNmJ1SahIJIZwncYJu5oiOidyPSpdiwSJholFauYHrq+EsGMLou1N4pyK1J75Wd4
	 anfy1ouhaJVsCMK6Rp7G98TAo1nxeS4jjGoo8UbE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 631/747] dm-raid: only requeue bios when dm is suspending
Date: Wed, 16 Dec 2026 15:51:41 +0100
Message-ID: <20261216145322.533862664@linuxfoundation.org>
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

From: Benjamin Marzinski <bmarzins@redhat.com>

[ Upstream commit 97cb8be0fd4c50d310988e0822f7e91d1711e6f8 ]

returning DM_MAPIO_REQUEUE from the target map() function only requeues
the bio during noflush suspends. During regular operations or during
flushing suspends, it fails the bio. Failing the bio during flushing
suspends is the correct behavior here. We cannot handle the bio, and we
cannot suspends while it is outstanding. But during normal operations,
we should not push the bio back to dm. Instead, wait for the reshape
to be resumed.

Signed-off-by: Benjamin Marzinski <bmarzins@redhat.com>
Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/md/dm-raid.c | 6 ++++++
 drivers/md/md.h      | 2 ++
 drivers/md/raid5.c   | 7 +++++--
 3 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/md/dm-raid.c b/drivers/md/dm-raid.c
index 1197f51f8269a..f9552480a8c6d 100644
--- a/drivers/md/dm-raid.c
+++ b/drivers/md/dm-raid.c
@@ -3830,6 +3830,7 @@ static void raid_presuspend(struct dm_target *ti)
 	 * resume, raid_postsuspend() is too late.
 	 */
 	set_bit(RT_FLAG_RS_FROZEN, &rs->runtime_flags);
+	set_bit(MD_DM_SUSPENDING, &mddev->flags);
 
 	if (!reshape_interrupted(mddev))
 		return;
@@ -3846,13 +3847,16 @@ static void raid_presuspend(struct dm_target *ti)
 static void raid_presuspend_undo(struct dm_target *ti)
 {
 	struct raid_set *rs = ti->private;
+	struct mddev *mddev = &rs->md;
 
+	clear_bit(MD_DM_SUSPENDING, &mddev->flags);
 	clear_bit(RT_FLAG_RS_FROZEN, &rs->runtime_flags);
 }
 
 static void raid_postsuspend(struct dm_target *ti)
 {
 	struct raid_set *rs = ti->private;
+	struct mddev *mddev = &rs->md;
 
 	if (!test_and_set_bit(RT_FLAG_RS_SUSPENDED, &rs->runtime_flags)) {
 		/*
@@ -3862,6 +3866,8 @@ static void raid_postsuspend(struct dm_target *ti)
 		md_stop_writes(&rs->md);
 		mddev_suspend(&rs->md, false);
 	}
+	clear_bit(MD_DM_SUSPENDING, &mddev->flags);
+
 }
 
 static void attempt_restore_of_faulty_devices(struct raid_set *rs)
diff --git a/drivers/md/md.h b/drivers/md/md.h
index 539a847c5e040..57370cb52dd3d 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -315,6 +315,7 @@ struct md_cluster_info;
  * @MD_HAS_SUPERBLOCK: There is persistence sb in member disks.
  * @MD_FAILLAST_DEV: Allow last rdev to be removed.
  * @MD_SERIALIZE_POLICY: Enforce write IO is not reordered, just used by raid1.
+ * @MD_DM_SUSPENDING: This DM raid device is suspending.
  *
  * change UNSUPPORTED_MDDEV_FLAGS for each array type if new flag is added
  */
@@ -333,6 +334,7 @@ enum mddev_flags {
 	MD_HAS_SUPERBLOCK,
 	MD_FAILLAST_DEV,
 	MD_SERIALIZE_POLICY,
+	MD_DM_SUSPENDING,
 };
 
 enum mddev_sb_flags {
diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index 30f7fd3b6d08f..ab83281c90d0e 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -6101,8 +6101,11 @@ static enum stripe_result make_stripe_request(struct mddev *mddev,
 	raid5_release_stripe(sh);
 out:
 	if (ret == STRIPE_SCHEDULE_AND_RETRY && reshape_interrupted(mddev)) {
-		bi->bi_status = BLK_STS_RESOURCE;
-		ret = STRIPE_WAIT_RESHAPE;
+		if (!mddev_is_dm(mddev) ||
+		    test_bit(MD_DM_SUSPENDING, &mddev->flags)) {
+			bi->bi_status = BLK_STS_RESOURCE;
+			ret = STRIPE_WAIT_RESHAPE;
+		}
 		pr_err_ratelimited("dm-raid456: io across reshape position while reshape can't make progress");
 	}
 	return ret;
-- 
2.53.0



