Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433754;
	b=EWSAfJgPB+nAVaAntWQq1pA+YvX8VYhecMXSQSp8mxiggwxZAJ0F/1rzNFx/FhuLLZY8
	 Tc9U2hnvAPBgzTzHksap9H59D9F8vsBVLc3Bq9XUyOfP6KYCjv4LddDCAvaGkyRlpx9Ys
	 eaSBvLAuJtX0+JjXTvsmuVs7MUWF5vkKFVVUaVWLeUaMCzbXd5yrqt8OzNNdhLz0uKq9g
	 NZ+42vry3xD3ra4wKKxpRyooTtx/QGTYVhKRqQ7T28qpJqvRW8z+h71o2dbhfihlSz4xD
	 J0d578R60AC0aJo538K/fmM+J9/I8uTgnUj4AjgJY2USJJLoDVgun6pM3jH79TqcweA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433754;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0t3dQz114vsSBvknC2Ltq187T9ItzsubYtUsPrf/TfE=;
	b=NAB5Hnq6YCPATQJc41eLBWY+m64iyKMng9Z7unUz1nBlqiqyWeifH4TMz4M1lAIm15sw
	 /jdRSopCNfiBhtIUNfUJsWc16ygRlYwuiTzcndlQmRwv315rK97Rwfm9/KSIbJSL+lHj4
	 uv9P5hJK/c02AKT9CClIxXDOjpR1dNlEppkl8qZLS5DlZTquH7ncreLXSg9Y86VGTKUGp
	 plsqBnLD8Z5OQUcFw5ctMli3YfrTtnVLTC5XgmmF299wetrJFX68liUYAsl9mgnGsUHoz
	 tqhM8GTmpt23Hlkh/OAH0gbhUJKZaDmGuLGr6oS2QB0zORruLdzhfVzgV/DwWVVukFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SGzBbRFs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA135606A31D;
	Wed, 16 Dec 2026 15:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SGzBbRFs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BC0C1F00936;
	Wed, 16 Dec 2026 15:09:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433754;
	bh=0t3dQz114vsSBvknC2Ltq187T9ItzsubYtUsPrf/TfE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SGzBbRFsdBagMUogKov3gPRRC54RvTCjRNG/j/WSQAmljPvaEFWeOq1bnN7LJ1ZfV
	 sBYxV1Lq4lSkSMjELEi7DtT8TnYrBawZx0EbdsfCh6ZfBwNNKUz7QSCu6PAK8og7uM
	 aZy1x7quNsdttkqjxv9oXjkS3rak7BoYmJjTGEWQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Igor Paunovic <royalnet026@gmail.com>,
	Triet Hoang <triet.hoang.dev@gmail.com>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0316/1124] accel/rocket: Keep scheduler allocation in rocket_file_priv
Date: Wed, 16 Dec 2026 15:40:57 +0100
Message-ID: <20261216145350.366639063@linuxfoundation.org>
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

From: Triet Hoang <triet.hoang.dev@gmail.com>

[ Upstream commit 9bca2b5f1a4fa93ed628d47e66d1d8df86937131 ]

Keep the scheduler allocation in rocket_file_priv
and free it unconditionally in rocket_job_close().

This is to prevent a memory leak.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Suggested-by: Igor Paunovic <royalnet026@gmail.com>
Link: https://lore.kernel.org/all/20260817093009.22359-1-royalnet026@gmail.com/
Signed-off-by: Triet Hoang <triet.hoang.dev@gmail.com>
Tested-by: Igor Paunovic <royalnet026@gmail.com> # RK3588, functional, incl. concurrent clients
Reviewed-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
[tomeu: Added Fixes, fixed prefix, rebased and extended commit message]
Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Link: https://patch.msgid.link/20260818041505.1579320-2-triet.hoang.dev@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/accel/rocket/rocket_drv.h | 1 +
 drivers/accel/rocket/rocket_job.c | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/rocket/rocket_drv.h b/drivers/accel/rocket/rocket_drv.h
index 2754f46f17498..7069ececffc43 100644
--- a/drivers/accel/rocket/rocket_drv.h
+++ b/drivers/accel/rocket/rocket_drv.h
@@ -24,6 +24,7 @@ struct rocket_file_priv {
 
 	struct rocket_vm *vm;
 
+	struct drm_gpu_scheduler **scheds;
 	struct drm_sched_entity sched_entity;
 };
 
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 796e988c5dbd3..ba07be2ac9cdb 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -550,6 +550,8 @@ int rocket_job_open(struct rocket_file_priv *rocket_priv)
 				    rdev->num_cores, NULL);
 	if (WARN_ON(ret))
 		kfree(scheds);
+	else
+		rocket_priv->scheds = scheds;
 
 	return ret;
 }
@@ -558,7 +560,7 @@ void rocket_job_close(struct rocket_file_priv *rocket_priv)
 {
 	struct drm_sched_entity *entity = &rocket_priv->sched_entity;
 
-	kfree(entity->sched_list);
+	kfree(rocket_priv->scheds);
 	drm_sched_entity_destroy(entity);
 }
 
-- 
2.53.0



