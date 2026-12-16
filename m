Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444223;
	b=f5+o3Mbbq1F/4QM2fHfyuoQAAcqtnigc2n37R9zdZmbiXrTenuuSimXi7DWPgpQ5GDIg
	 pb1AM+qXlswYRhby6F65Xaw4zYLVObUevAbDzHezV55dUDXOEjGpCrF/azlT0hf/OtdJN
	 l1MPMjZQfa4p1HXQipU8q/4nIT2zbOzP4LtEi5rl9nApozyFRcczRVZ70hV2VejFg9saM
	 Dz9XUT8uMQH8ILXOf7M+HCDAk4lsi+9WdCEDL4k5pSYdnvTy1SEZCT2DGoSYSJRJ/3Wr4
	 ndRC5wOTyYC5KcTD/T5XptaMnJWiSevZebqja4iehCc3wT3zYLkx/3QoP76SJav+FEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444223;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O3YQcrcd6Ezx5S8lj5SuBFb47lXejphgvaQ3PDnqaYM=;
	b=cF3p0zM2PVYdcLTs1VrLT+rTGe7n8S5ZoVpiORIQ11jFgQEaf3PCUL/gFWYyskpg2CbT
	 3CU+ChNrRMzLGFDWDOw/pyGHyFe8VfvsvniCzyQhQL6EVmenPBoabCjzEd7PM9Q2nDW4S
	 TWnHgF3Kx2xSHkLg0V2l0lZbWETw5L1Alb40fgtKTJb7sR6/QbNMP3eVUssOUOrffgxKY
	 zAOKTbkILwOEFrqN4PYi2DdYf4PmsTC1ABoTt9XJqdOl4JJBzHyeejANtpaGaJizEeSDm
	 naWxIdLizxQ2Rq2jpbmjhpXOvRzAbnvk5pnoqMUNcg3Rr94jmrX44JU2DYrtCXhlfiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sMlxGugM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61635606A68F;
	Wed, 16 Dec 2026 18:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sMlxGugM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F2991F0156F;
	Wed, 16 Dec 2026 18:03:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444223;
	bh=O3YQcrcd6Ezx5S8lj5SuBFb47lXejphgvaQ3PDnqaYM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sMlxGugMJXY9+Yj73EnWdOby+gT0UZ+VyS1aRrmVU8mAr8muXVq0qdYjXUKxIHCK0
	 LEUbOLwm6Ej2Y5HUmq/rgp9C0PNVWQoehuMQFpI7rBg2qkYNuXSjYfbhFk0kF56hzp
	 G96llebNjxKvWk+6+nvWKcKNihNK4ODevF+4MhLk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	FAN YE <fy15309206903@gmail.com>,
	David Sterba <dsterba@suse.com>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 035/540] btrfs: zstd: fix lost wakeup when waiting for a workspace
Date: Wed, 16 Dec 2026 15:44:52 +0100
Message-ID: <20261216145247.179808131@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: FAN YE <fy15309206903@gmail.com>

commit 2acb9f3d1cc8f65dc81ed55e238cbf8e5b60bff7 upstream.

A writer can sleep forever in zstd_get_workspace() even though a workspace
is free.  When zstd_alloc_workspace() fails, the task is queued on
zwsm->wait and schedules unconditionally, never re-testing the pool.
zstd_put_workspace() publishes the workspace and then calls cond_wake_up(),
which only wakes when a sleeper is already visible, so a workspace returned
between the failed allocation and prepare_to_wait() wakes nobody.  The
window is wide: zstd_alloc_workspace() goes through kvmalloc() and may
enter reclaim.

Only a max level workspace triggers the wakeup and one is deliberately kept
allocated as the fallback every waiter waits for, so once its wakeup is
lost the writer stays in TASK_UNINTERRUPTIBLE until some other task happens
to return one.  Re-check the pool after prepare_to_wait() has published the
waiter, and use the workspace if one turned up.

Fixes: 3f93aef535c8 ("btrfs: add zstd compression level support")
Assisted-by: Claude:claude-opus-5
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: FAN YE <fy15309206903@gmail.com>
Signed-off-by: David Sterba <dsterba@suse.com>
[ adapted to 6.1.y: use the global zstd workspace manager API ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/zstd.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/zstd.c b/fs/btrfs/zstd.c
index e1926f91d0f97..3e8173bbb95bf 100644
--- a/fs/btrfs/zstd.c
+++ b/fs/btrfs/zstd.c
@@ -286,8 +286,17 @@ struct list_head *zstd_get_workspace(unsigned int level)
 		DEFINE_WAIT(wait);
 
 		prepare_to_wait(&wsm.wait, &wait, TASK_UNINTERRUPTIBLE);
-		schedule();
+		/*
+		 * Re-check after being queued: zstd_put_workspace() only wakes
+		 * a queue that already has a sleeper, so a workspace returned
+		 * since the failed allocation woke nobody.
+		 */
+		ws = zstd_find_workspace(level);
+		if (!ws)
+			schedule();
 		finish_wait(&wsm.wait, &wait);
+		if (ws)
+			return ws;
 
 		goto again;
 	}
-- 
2.53.0



