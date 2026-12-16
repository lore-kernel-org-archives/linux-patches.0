Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433632;
	b=OQzUX/qV9qukmRNu6tI7RTLJZDYqmxyNju7WIYgrxUZMzKzhCvd/NIzNqpE/HlnRYFCW
	 IqjESBgqM1MaN6p18rAti/2nDN975m6sR+UWKxw4JIAtLX4/ah1+Cc7mZbfIEe3gVqWgw
	 fk+ES/SUz6lPCgQ5asDZRI29VLEAVjj2TfEY95wP9iB3Kj7ztlt8onKaS5I6X1HtBhNxm
	 U6xAAdux6sSxgIe4jc6GSnm9DV0FKBwd7VkW5+M55K4alVQQ/pnsv5ge82tLsti7oY/a0
	 FaI6hozO7UmGRU7k8ZgYvelybtPqWmbzyfQ21gMcCaVfGbG+cHfTT2188GqzpvQkGbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433632;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9BwsJer4RPxFRtGpwXfgrEiIIUc0VoHxj1CH+ki4zvE=;
	b=gJ47UsP/V39XhJxnbr93Hn4puFsLySif64mixXXfIDu7Ov1+ZN7K0HACyxsJnclfPrzo
	 /+5efP9/+Ehi43D/CBRAAsREJ0Fo3PKWm2E58GjTYCDV28qOlNlzdT9/AZVY7iHLuVVjg
	 jmNXcqquYZzet1PjKvhPaoPxaBBAM1gGKSalUnK76xl6qA/fZKQ68kzDGDmEPaHipug63
	 Xr51JGhHGpkPM5yYkNWUQROHj9pzVaT/pFhXGcdJ68HFo9XOJJ9zYDVcCEWXR7/MGnLsS
	 HKlXsxh2ZEchGT1Tt79CQkWhn5UARGEs0YFuq7sXZ3QFj5wpAn2mBeIHcn/sg/sz5DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MvxYdS3z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3B7606A31D;
	Wed, 16 Dec 2026 15:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MvxYdS3z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5B631F00936;
	Wed, 16 Dec 2026 15:07:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433632;
	bh=9BwsJer4RPxFRtGpwXfgrEiIIUc0VoHxj1CH+ki4zvE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MvxYdS3z3b8MHdsBCuW2TWm7VQNHwpUuEymdYkULboWZeKxMB1fxKrD3tReqH8aOP
	 b+FkzcHu5v8JBpIW6Y+jH6AJwEohOmdHUnvipBN1cE5scky6klUtcaOxHlc9IeX8zw
	 C/lKOLTMIOkFUn+qJfkv6P5PbxL4Bvf55Qs/sm5I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Sasha Levin <sashal@kernel.org>,
	Igor Paunovic <royalnet026@gmail.com>,
	Sidong Yang <sidong.yang@furiosa.ai>
Subject: [PATCH 7.3 0273/1124] accel/rocket: take the completion register writes under job_lock
Date: Wed, 16 Dec 2026 15:40:14 +0100
Message-ID: <20261216145349.299271306@linuxfoundation.org>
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

From: Jiaxing Hu <gahing@gahingwoo.com>

[ Upstream commit 6995680ff5bb79c82edcdc46e9d762d7cb72ac64 ]

The IRQ handler writes OPERATION_ENABLE and INTERRUPT_CLEAR before it
takes job_lock, while rocket_job_hw_submit() sets OPERATION_ENABLE to 1
under that lock.

If the two run at the same time, the 0 written by the IRQ handler can
overwrite the 1 written for a new task and stop a task that has just
started.

Move both writes into the existing scoped_guard(), so they are under the
same lock as the submit.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Tested-by: Igor Paunovic <royalnet026@gmail.com> # RK3588, three cores, induced reset, JOB_TIMEOUT_MS=2
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+
Reviewed-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Link: https://patch.msgid.link/1adbff3238fd312e23daab83ed936ad13d7f223f.1794615323.git.gahing@gahingwoo.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/accel/rocket/rocket_job.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 1e89024993b7e..542cd080f91bb 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -349,10 +349,15 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 {
 	pm_runtime_mark_last_busy(core->dev);
 
-	rocket_pc_writel(core, OPERATION_ENABLE, 0x0);
-	rocket_pc_writel(core, INTERRUPT_CLEAR, 0x1ffff);
+	scoped_guard(mutex, &core->job_lock) {
+		/*
+		 * Stopping the block belongs under the lock. hw_submit() writes
+		 * OPERATION_ENABLE too, and outside the lock this zero can land
+		 * after that one and stop a task that has only just started.
+		 */
+		rocket_pc_writel(core, OPERATION_ENABLE, 0x0);
+		rocket_pc_writel(core, INTERRUPT_CLEAR, 0x1ffff);
 
-	scoped_guard(mutex, &core->job_lock)
 		if (core->in_flight_job) {
 			if (core->in_flight_job->next_task_idx < core->in_flight_job->task_count) {
 				rocket_job_hw_submit(core, core->in_flight_job);
@@ -364,6 +369,7 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 			pm_runtime_put_autosuspend(core->dev);
 			core->in_flight_job = NULL;
 		}
+	}
 }
 
 static void
-- 
2.53.0



