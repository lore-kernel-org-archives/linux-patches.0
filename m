Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438450;
	b=f8wQqUhD0cFS5B7FrCK9/9GJ9GR8+IoFGD7/Hx96ktcGIESpEt0QH1eHTkhpeenMTKh8
	 3CMQUtrrdv9tLQ4/4eR+/xBDW8o8q3NycCKeyavzDfUwxE9mICV2+OBYwCZdrsW6BIFTr
	 NpRiC0zkkxC7qd26UWlp0mA58t3C8ou2QOpm6CU1mhQcoRgWZXHCi3GwKF8i9Eh39jHKh
	 kl0eMtNLtqzCFVAgkz0hNbkJCGrAkFXyAq9kq1OHTtDKGuRaOsKwG3/r2copz1ytQQbUf
	 rkfPPTnTQEZMw5gshYya7GB5psr7y4y/KrQXTQro9gHRJlS0zy+FLQh8Uii6UXHoYXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438450;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fG7SmpRCPZCtjmkolLTn1b/5gq7wWPr9Y3b8BBvwVZk=;
	b=01tqRIh/C5mUNvYw0la37jYyYyJwVWkK0oMd4ZF/fqiVWIrQixGaiApEFh8vZvQWEjZD
	 qiXyfWxly2E0Od3/JahIEBpgACBiPZu/bpoDMSUMnHIPYBsEG2hcisW1iVOW4Hlhf1zjX
	 Cehwlmf5yN77XtZ8JiIY8J3Qyr6J2HxftlAQFeFmKaNiimoHXUc8pZuyhcQXvv5Octo8p
	 7OU23litd/T08u/C12dArb6BQpQtQkhGn6e3fi02+LLa4dvlp0qi2pxhHI/i8faq2Uyb6
	 D4EcnV0MMai804PuO69C7o5vZpRGKyUjAjIKxRTpT24e4JlfC7DgN6cV/f9UYRUfm2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="gzGmiH/7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D8C606A320;
	Wed, 16 Dec 2026 16:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gzGmiH/7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 597581F01565;
	Wed, 16 Dec 2026 16:27:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438449;
	bh=fG7SmpRCPZCtjmkolLTn1b/5gq7wWPr9Y3b8BBvwVZk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gzGmiH/7qAGmC7Wfnhi7nkvhpJSZVIFEfQtgWsoHhOCVmvDgoo1WtAAK3Rj+U8BqE
	 wq20oH6qPyLJ+fF3bEhB88ycvnog7KYCNIYn7dLa55aFa6i0mQjU7fhDOpvZgtheWj
	 LdZKxD8iRTSEcR8Y6HOXGPVRTmnSCl8Zs6TveU5A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Heiko Stuebner <heiko@sntech.de>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 310/986] accel/rocket: Fix up sched array handling on open and close
Date: Wed, 16 Dec 2026 15:42:49 +0100
Message-ID: <20261216145336.778771133@linuxfoundation.org>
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
index 090700869aa2e..d0b3df0e82009 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -549,7 +549,7 @@ int rocket_job_open(struct rocket_file_priv *rocket_priv)
 				    DRM_SCHED_PRIORITY_NORMAL,
 				    scheds,
 				    rdev->num_cores, NULL);
-	if (WARN_ON(ret))
+	if (ret)
 		kfree(scheds);
 	else
 		rocket_priv->scheds = scheds;
@@ -561,8 +561,8 @@ void rocket_job_close(struct rocket_file_priv *rocket_priv)
 {
 	struct drm_sched_entity *entity = &rocket_priv->sched_entity;
 
-	kfree(rocket_priv->scheds);
 	drm_sched_entity_destroy(entity);
+	kfree(rocket_priv->scheds);
 }
 
 int rocket_job_is_idle(struct rocket_core *core)
-- 
2.53.0



