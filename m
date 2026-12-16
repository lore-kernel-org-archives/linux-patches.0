Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439110;
	b=KaB+KhOq0AaBgKoSjjtqUQwyEEqg5wzNmRHV+KLWEsND22VjmSPkrBw+CSq/bO2uKeIJ
	 /PUwUzXfQcFXLEEP9KIwl0ypFtC9oeqOhmw8v+nZLdM+3RcXy7vlv91DKN0+OTfwtKV3p
	 iPyI+7QhvQl/fsdvUp5sxn+U+8/c4D92FGKXK48jeX/gANfPoIBxGoNeB6298qQzubtFe
	 U9TPi4JEUI5E5wLglFW+fGwtv/t8TUy6skx+A6VhzN1bow1jB78+SHWaLy5IsP0edvbRJ
	 ACAqG80p4LnNA1/G1EPm4lc2nRqnYTLLQDlu/2ROgNTScxjRYcNuG49yDeEmOXatbtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439110;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QbtTBOZXduTvUPgppzBNUbWRStTAJM3/P9ErHyDoaaI=;
	b=3e6PIzQo15dUubP9gZbxIRp4SksWakwrO0w3bV5KInPq1KNn3KAsucRj4PplTjraskKN
	 8iXaouBcqvNc0ZcgWNZgULOSSdyjz2FjoetGfDNCDisdAs7L1gB3nxshL+e+BlU8epLsr
	 hVgeCzup+MJF0H9Hfrcm3C0/dRiez1nmJ+/tjXkWsIJH56uJTWnkbVmC3XBu8S75/OWlS
	 BkBzMZg31C77asLb798L+ddcHDPLV7DwOnFS3CjQhrTz1BGG2X8OY14193pFSVtzFHR65
	 t4NItQ/4rTCmrlqrdaIwjGIMJ/JlpWiaa02RkX3GmIXMwjONLg9Xx7IioEqZ3RcewBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rDWR1qsB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2914606A320;
	Wed, 16 Dec 2026 16:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rDWR1qsB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A35181F01562;
	Wed, 16 Dec 2026 16:38:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439110;
	bh=QbtTBOZXduTvUPgppzBNUbWRStTAJM3/P9ErHyDoaaI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rDWR1qsBxSONsQ3jnyOVHs5mgNfGJ6MEU+FDrPHSN3tV3dA6rRd2LGoj/UtJsW9tY
	 Y+oDE8n1H1AIHPYN+FrCz+EvStqbWIyThqP9IfCnuB48bLYsScLjd4XXcWPIxtpfBo
	 XG5JOM4iV2pK/s1MZIS3jvnn0spycUxiVBXOGKRY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>
Subject: [PATCH 6.18 581/986] drm/sched: Prevent overwrite of non-existing timestamp
Date: Wed, 16 Dec 2026 15:47:20 +0100
Message-ID: <20261216145342.825913042@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1143,8 +1143,19 @@ drm_sched_get_finished_job(struct drm_gp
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


