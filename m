Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438211;
	b=hfDGXOtYTIXGpX9frmoVT3ZQvA5f0aBq+yu6SutmjdVhXyoIKbUz+XVTVFsXasJVHCeZ
	 BKPBnemkI8gjPLUXow1bPDBLRrvP65FxUEpY0qlTihZyNzSqVfLD/lH3cr18isdRzOLcI
	 SpB7+CNT9yKr1qhtmanVtO+dQmwidOzvZjiyumN5Vy/rXILdE48iGu56HqEICv8dtnP3w
	 Ed65jcif8SVDcXDAowjouNF95rD7l4w7N11+5UP7Om1x1+Y5OxzGtSeLA88m5iZMYPiT9
	 bxL3GHpmmUZ3Sx53N4Yy0bPbSb8QEKnIhSsVjjiaGtzcz5jEwWnj+LAwqU64HdlNWqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438211;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ch9seQ6ahuLZrt2QhGkPpr3Bdg7ciJsqFHhnLpeaX4o=;
	b=MGAz+b13JiH9ns2j1/VNM+qE9WEQPWMzpdhOS5815DVLosNmeoMjzHBxIlyo1ui9+2Uv
	 XXo5knfJpbfIuQvxdf9FZfb+McfkL0MxpZPDTaGcxvelZQu8Nh51y58n3vpelUgeM30Lj
	 Jr7lSSSV1YZYipY7Z9wtpAqvGOKax5t6StiddJpZ3AOIiaGA81+i47T2ZOp/NlkgnNB2W
	 QOXSYtymSsdbbF1zxLyfZM71CTaKEjZ8Qih+mXgPOG8h9oIVSjexJu2Cc7dXeV7nCuQwd
	 8Y4VdHqVmCfEfQk0iy+nYTlLHfaQcpgrhdx6cy5+QRWkIVFIT2yFti3GmXGHXHKZ32A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ycLz5ky1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E84606A320;
	Wed, 16 Dec 2026 16:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ycLz5ky1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F3301F00936;
	Wed, 16 Dec 2026 16:23:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438211;
	bh=Ch9seQ6ahuLZrt2QhGkPpr3Bdg7ciJsqFHhnLpeaX4o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ycLz5ky1+2FKKMbNnUfjmE5KGx7JzEAwS8+AitHjqIig7lF5rbdNVCJQSHE7v5kuc
	 p1FgsqLgYa9OPYTLPWvWv9w2koJVt4FR+DiG/etdCTSPu/mr/KpyxKzVvzXJZzjmVi
	 jjS/Vu8clAih4qzYSoSLDok+xIsMGHaTlNL0gjXM=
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
Subject: [PATCH 6.18 261/986] accel/rocket: take the completion register writes under job_lock
Date: Wed, 16 Dec 2026 15:42:00 +0100
Message-ID: <20261216145335.640448936@linuxfoundation.org>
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
index 7932a24fb6b0f..249429f4d5e27 100644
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



