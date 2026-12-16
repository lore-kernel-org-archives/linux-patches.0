Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433811;
	b=DCoEaFHZgNhV4JYYyOJc+cfUp86dngWNMc3FUc8w8cs7eyQS1UyJLvmVyefLnAeI8BeK
	 UYmxzBqIc7f9JiVt04PBH77TBzq81DspLfqa6i/DTC+1IdT032/USGyPcBjQuHopDCgkp
	 m/ulGvpSBZ1ukkMOpoDXOnhtGSJimZSRJhdNXkrCNthTEIA7P5P32DHU+pm13wSyuxn4b
	 V7D+0gbehvtOJXIq9siP26mtxviJfb4+XUDMI3IBBAqRoQbzvj0EiGiZyVIMshFzNxRKl
	 jhOuRXf2Obto53xoySMhJbclb7z5PMhgkfHoF/XwUnDRSn/oP0iRJcuyLtjSDlHJHEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433811;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ng0hyFgF6x/JqI7K2CyqFX/Hz2aQcg9FqQbsWUo4u6s=;
	b=XaRbS1N7VacheqdTn3aU/7OGIEpnyMUyJ5aXj8jPnoAUzH4ApTQDiieE7vTiTBzhOphF
	 aJ+lRFE3THb0IKr9xf2boiM8irGaUplemiF5i/nmf9pBtb89cwbWLGiUgsObKpp8k6A+U
	 5bjH0wY1S4aDdws9bim5gbXyZ2z3+VPO3bXdIPAhMWudIytlTogoMi+g2DNPUteD8MZpF
	 pU56H1WktVGLEKXHWMyFoBHm5pJj7tqBgwLkQl7JUa+BZzqhOARv2TGjt5V2eP7b8MqcC
	 OG92w8ggKkDw8QJ+FqYrssBRg3VraMwQ2PkJvOUgpdHKlWCRc7tyCPl0pnSd9cFgSJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TCiYjooH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A2F606A31D;
	Wed, 16 Dec 2026 15:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TCiYjooH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56FC11F00936;
	Wed, 16 Dec 2026 15:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433810;
	bh=ng0hyFgF6x/JqI7K2CyqFX/Hz2aQcg9FqQbsWUo4u6s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TCiYjooHYKOzf4GRdKfPvmaJc2gKZ/QjtWTDDMiKwETY5/1BDvuTJqbseKYDzJnEm
	 GRJlVelSBdpmerCE7tl9I6LscevpZO9DTP+DHeriwYm89fukHtnfe73UcAjfHOkN44
	 9lis0HQt3QgL4XkOhTydqC9pKQrnwzLzqwtEEuNk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Heiko Stuebner <heiko@sntech.de>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0330/1124] accel/rocket: Fix up sched array handling on open and close
Date: Wed, 16 Dec 2026 15:41:11 +0100
Message-ID: <20261216145350.709390598@linuxfoundation.org>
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

From: Tomeu Vizoso <tomeu@tomeuvizoso.net>

[ Upstream commit a23e1f240f4309013e8e7d877944748f24a64a73 ]

Don't WARN when drm_sched_entity_init() fails in rocket_job_open().
It can return -ENOMEM, which is an allocation failure and not a
driver bug, so it doesn't deserve a stack trace.

Also free the scheduler array in rocket_job_close() only after the entity
has been destroyed, so that entity->sched_list never points to freed
memory.

Fixes: d341ef030f3c ("accel/rocket: Check allocations before use")
Fixes: 9bca2b5f1a4f ("accel/rocket: Keep scheduler allocation in rocket_file_priv")
Suggested-by: Sidong Yang <sidong.yang@furiosa.ai>
Link: https://lore.kernel.org/all/20260826113538.42111-1-sidong.yang@furiosa.ai/
Link: https://lore.kernel.org/all/20260826113538.42111-2-sidong.yang@furiosa.ai/
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Link: https://patch.msgid.link/20261118101901.253550-1-tomeu@tomeuvizoso.net
Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/accel/rocket/rocket_job.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index ba07be2ac9cdb..f9f0afe69a74b 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -548,7 +548,7 @@ int rocket_job_open(struct rocket_file_priv *rocket_priv)
 				    DRM_SCHED_PRIORITY_NORMAL,
 				    scheds,
 				    rdev->num_cores, NULL);
-	if (WARN_ON(ret))
+	if (ret)
 		kfree(scheds);
 	else
 		rocket_priv->scheds = scheds;
@@ -560,8 +560,8 @@ void rocket_job_close(struct rocket_file_priv *rocket_priv)
 {
 	struct drm_sched_entity *entity = &rocket_priv->sched_entity;
 
-	kfree(rocket_priv->scheds);
 	drm_sched_entity_destroy(entity);
+	kfree(rocket_priv->scheds);
 }
 
 int rocket_job_is_idle(struct rocket_core *core)
-- 
2.53.0



