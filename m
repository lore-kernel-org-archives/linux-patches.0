Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435404;
	b=LGDSpLXpKmn1SekxtLaBHx3coSGRPvpPgjcr1iFsprR4oZYXOIymj7gxJ8T50NJj+hZS
	 WefaorM/ZaQA+486qAzAszStIqTda2mGkgRY7ZHiJ3wSJ8Xwb/M54yg/kcOGe4unPlLof
	 GSBvv9dyoWF5DCIEA6hNFGlyoFLoDNlwtcIebRRUpB8BErtXTO1Q5YUWgUWXwvZXqQc2k
	 uRbezlfsZzFsHhTIfU4eECb3eLfSMGqamUuac6733ORCSGo3/FEZQeTMgV+QLZYRo2rx3
	 F0Jd4cz0h/NEU5XxcowrqtkRNaZPUrSc1If8znDc611lO/JmMcXF0/9lCxBGSK5Ch2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435404;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=srm2zUsXPO6F+4UMKyAc4iULBQIr6vABxg1M4YyMGuM=;
	b=JVe5IheCaT2skaIwvhwtpSDxW4Oum+v9kEZYzMcaVTq8lwCOOCU9BA8FwCTxup61Efzt
	 KhyDtTjr/ZO0qLU/I/Y9nY0giN8ccYq4Lh2cDAhxG3mL3Cn1q1zKO9dIBJQMwazqGSf5K
	 CCdOhDrmVMwAi5xLkZQ4Sq4zt3cSe5kMsVdkWv7jk3w9xACBx3ZBxAX9HCqrv1A1VHB78
	 0pSGZz+DKwX0XT4/mkmecDffzhs/7fDnkk13O2u+rbHvdZWQ3wrOEPVc8virVyNEHcaD6
	 GTI5Q75nOJlPV3MLfeLleSuunuqjt85ptm9M1HtBxpf+cREU5BtUSTnRAQmRg5AkHFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VXwrKnUM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2394E606A31D;
	Wed, 16 Dec 2026 15:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VXwrKnUM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 778001F00936;
	Wed, 16 Dec 2026 15:36:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435404;
	bh=srm2zUsXPO6F+4UMKyAc4iULBQIr6vABxg1M4YyMGuM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VXwrKnUM35YjYqPN2Z+pjXpexWLzNcVCwqkCloe+UvIOqkiR1v4CDjhE/m3QDziU+
	 mkVAYqESV/VY9Am8eQglyEh4nlMsUGs4hpSbbXIPEqGS+HLRFWvR1ji4bM09Mae1Gu
	 o3D1QRhbF5fHcA8cs4VaTwfy97od7f8ZDIC/VeZw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>
Subject: [PATCH 7.3 0687/1124] drm/sched: Prevent overwrite of non-existing timestamp
Date: Wed, 16 Dec 2026 15:47:08 +0100
Message-ID: <20261216145359.946329234@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Philipp Stanner <phasta@kernel.org>

commit a18ae57cfd01f72fbab3182d7c034956694bcd55 upstream.

dma_fence timestamps could so far be written and read without any memory
ordering, a bug that presumably got overlooked because x86 is strongly
ordered. On more weakly ordered architectures, however, bugs could arise
at any moment since this is UB.

The current misordering allows for the bit DMA_FENCE_FLAG_TIMESTAMP_BIT
to be read as true before the union containing the timestamp actually
has the timestamp set.

drm_sched currently (sort of illegally) overwrites a fence's timestamp.
To do that somewhat safely, you have to wait for the timestamp to be
present, otherwise you overwrite another member of the union whose
memory the timestamp shares.

Ensure correct ordering in the scheduler's timestamp evaluation through
test_bit_acquire().

Cc: stable@vger.kernel.org
Fixes: f7fe64ad0f22 ("drm/sched: Split free_job into own work item")
Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Philipp Stanner <phasta@kernel.org>
Link: https://patch.msgid.link/20261201091712.716354-4-phasta@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/scheduler/sched_main.c |   15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/scheduler/sched_main.c
+++ b/drivers/gpu/drm/scheduler/sched_main.c
@@ -929,8 +929,19 @@ drm_sched_get_finished_job(struct drm_gp
 		next = list_first_entry_or_null(&sched->pending_list,
 						typeof(*next), list);
 		if (next) {
-			/* make the scheduled timestamp more accurate */
-			if (test_bit(DMA_FENCE_FLAG_TIMESTAMP_BIT,
+			/* Make the scheduled timestamp more accurate.
+			 *
+			 * TODO:
+			 * Stop overwriting a fence's timestamp.
+			 *
+			 * test_bit_acquire() ensures ordering so that only
+			 * timestamps that are actually present already get
+			 * overwritten (timestamp is a union).
+			 *
+			 * The counter-part of the barrier is located in
+			 * dma_fence_signal_timestamp_locked().
+			 */
+			if (test_bit_acquire(DMA_FENCE_FLAG_TIMESTAMP_BIT,
 				     &next->s_fence->scheduled.flags))
 				next->s_fence->scheduled.timestamp =
 					dma_fence_timestamp(&job->s_fence->finished);


