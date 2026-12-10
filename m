Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913741;
	b=ubvnx/UZlFk2sFrFoUr3tJQXXHBDgDvVYGfylJ3IrIm/hbuwsKDGD3BYz8w7UZvOYfHR
	 /RLCgCg10V0XpPEskX0WEWXVus8TYKyAwB17pErL8LXfyODM/n6aOLfdinuIx1E56AX3W
	 V8LJtqqRJWOvwp5vk+H/uUZxanpyMIP8J4vruZ6BlZEzp/QOwqpwxRHXe03QO1q13nZoo
	 GcbxUIEybiUW5zBK+9inKaYH052Kfy21dny203tLLgORPDStu/Z3Bo0BcAP1hksimN8Mq
	 hGesbocQ1JAwU7HAaa87TM4r0J6WM7E1ZUKGHSCkTMDMMdUkwIAVUA09juA3jvJ4+3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913741;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=D3jMofbbixGETjKOrXFQDN2GJWJKWtEsbWhlJ80b6sQ=;
	b=StpCtqD81uTIfoQWsgbl/Q3RL9vRZO32Ut9gqQfjn4hC/54Cx2SEif+F5vi5qO/pPnFj
	 0L6midQWp545vvYXqQmF6n5yPRITdpjJHPZSG4o9v5b8uGCcBjkuho6DMbwqCTUYS12+C
	 mmKUDAT27HlIhEGFIXHqX53PSVmF4qOJANU+WkoKDe2w8PCc5siO9Fm8TE7XVsDG/amoR
	 eiC+yfDo0zdV1SHwS1LY7LI4p0NrPVb0K11uzKqxub06fAuMT841r63wtPmQHzgu1to9Q
	 rVLXXyWuK9pSwAN9vuXT1MAWbzYIsLdr9jEONArZ4kZuIW3c8AxNkk4iqOS4qxLsJtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HwGFEFdY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FB4606A31D;
	Thu, 10 Dec 2026 14:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HwGFEFdY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40D691F0092B;
	Thu, 10 Dec 2026 14:42:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913740;
	bh=D3jMofbbixGETjKOrXFQDN2GJWJKWtEsbWhlJ80b6sQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HwGFEFdYVSDzbn5Oh4U95J198vIvTclF7UBPQrEgvSWGYwiXNbY7OkbpzVEhnKiTE
	 1XcH1IaNfud6bD3qM06LXAAbjmprSZL/ISgO2TOETHE79JxpBFMBVPMmbIkafEuXbU
	 NzDl7qYoc07anUrggN4EUxB4wOZixIYhTxImaTRo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Luben Tuikov <luben.tuikov@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Andrey Grodzovsky <andrey.grodzovsky@amd.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Philipp Stanner <phasta@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 012/592] drm/sched: Ensure stopped entity cannot be re-added to the run-queue
Date: Thu, 10 Dec 2026 14:31:23 +0100
Message-ID: <20261210134032.600299714@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

[ Upstream commit 7e2645d5c05ac03f240685fe76a2c04733d36a1a ]

When entities are torn down in drm_sched_entity_kill() a multi-step
process is undertaken to synchronize with a drm_sched_run_job_work()
consuming jobs from the same entity.

First the entity is marked as stopped and removed from the run-queue,
with both the entity and run-queue lock correctly taken. The process then
waits for the entity idle via the completion after which point it assumes
it is the only accessor to the entity in question.

What can happen however in drm_sched_run_job_work() if there are at least
two outstanding runnable jobs on an entity, is that
drm_sched_entity_pop_job() can re-add it to the run-queue due the
unconditial add to the rbtree via drm_sched_rq_update_fifo_locked().

What is required is that the teardown starts after the run job has
selected the entity and that it gets to it's completion waiting stage
before the run job goes to dequeue a job, and for the run job to be able
to de-queue a job before teardown has consumed too many.

Run job will then see there is another job pending (after the one about
to be de-queued) and it will re-add the entity to the run-queue. Run job
will then signal the completion and entity teardown will proceed
incorrectly thinking it's removal of the entity was final.

End result is a pointer to an entity about to be freed dangling forever in
the rbtree.

  drm_sched_run_job_work()	drm_sched_entity_kill()
    drm_sched_select_entity
				  stops and removes entity
				  wait_for_completion
    drm_sched_entity_pop_job
	-> re-adds to run-queue due more jobs
    complete_all
				  drm_sched_entity_queue_pop
				  ... fini entity ...
    drm_sched_run_job_queue
    drm_sched_select_entity - UAF

This race existed ever since the FIFO policy was first added.

Lets mirror the guard from drm_sched_rq_add_entity() in
drm_sched_rq_pop_entity() and close this gap.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
References: https://sashiko.dev/#/patchset/20261020154123.33631-1-tvrtko.ursulin@igalia.com?part=7
Fixes: 08fb97de03aa ("drm/sched: Add FIFO sched policy to run queue")
Cc: Luben Tuikov <luben.tuikov@amd.com>
Cc: Christian König <christian.koenig@amd.com>
Cc: Andrey Grodzovsky <andrey.grodzovsky@amd.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Danilo Krummrich <dakr@kernel.org>
Cc: Philipp Stanner <phasta@kernel.org>
Cc: David Airlie <airlied@gmail.com>
Cc: Simona Vetter <simona@ffwll.ch>
Cc: stable@vger.kernel.org # v6.2+
Signed-off-by: Philipp Stanner <phasta@kernel.org>
Link: https://patch.msgid.link/20261109160743.17020-1-tvrtko.ursulin@igalia.com
[ sashal: Moved the stopped-entity guard from drm_sched_rq_pop_entity() in sched_rq.c to the FIFO re-add in drm_sched_entity_pop_job() in sched_entity.c, because the former doesn't exist here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/scheduler/sched_entity.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
index 45f22452a295f..5830efcb4c732 100644
--- a/drivers/gpu/drm/scheduler/sched_entity.c
+++ b/drivers/gpu/drm/scheduler/sched_entity.c
@@ -512,8 +512,14 @@ struct drm_sched_job *drm_sched_entity_pop_job(struct drm_sched_entity *entity)
 		next = to_drm_sched_job(spsc_queue_peek(&entity->job_queue));
 		if (next) {
 			spin_lock(&entity->lock);
-			drm_sched_rq_update_fifo_locked(entity,
-							next->submit_ts);
+			/*
+			 * If entity is getting torn down via
+			 * drm_sched_entity_kill() we need to ensure it does
+			 * not get re-added to the tree behind it's back.
+			 */
+			if (!entity->stopped)
+				drm_sched_rq_update_fifo_locked(entity,
+								next->submit_ts);
 			spin_unlock(&entity->lock);
 		}
 	}
-- 
2.53.0



