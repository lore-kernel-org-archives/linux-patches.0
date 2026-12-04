Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382999;
	b=u+USqTCO3tD+pnV+khf83AJ7AUZ6bH54iiYFHlhVFHdZFa1snjIgjNS9S2AZG/dAX71b
	 MHRGYCnm4Zkvlbu2tg37BG20OW60BTRY7WCdYXyOEOI4n6pkOgl4Fe8j35XGtkYgNHwPX
	 oQojDB2qa8197Wavoi0d9wvA5zHk0X3JhqPm9NPUoMYWFoD4e82n0HEcVal2DFPLAvqCn
	 1rIxNI+658HyEyctTCi+yiCnta0PtsgjNH0rlCQ2SB2T+TvChybR0MhfiGMnJvQ8kz5A3
	 3k1KRljF5se+gBBpVT9NMnpNSQaxvfErO1FXF1B7ooYZ/NJZ88tLmB1iteTtn3Kz6tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382999;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7HWDLVnMauCYjacceQ8R4uAZbETklsVVcUhc1Um0VdA=;
	b=Ml6TuiRx+Y1EDsgQ4S52kiX7xERCQdozDJPacIh08wq7tURh+e7ljdeh6rUnqU9z+z1A
	 YDPHcJgyZ2eJR13X6qw0dDb3ubGZAq42GBlxKtW4j16YyAcR61hhtSRvkWeSdMOm95Wwa
	 5QwcSQS6Z4HmliXeSNTNQ7KeyLJQPM5Wh+rTXNPHvbr2ZGVLx3qKKi+ahzol4U0io08aH
	 Wx67ABup5+PJc9EUghuOHA7TLS4HaoU8uA12KsHmSXeA/+r2ZHgk3SFCHK4RGKHzyMnnl
	 evR3fRiWAGg9gYaaFksdavbciAl18vzA0ZHkux6sK1MRABcOjzGbw12n692t1TSWKWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=smKmbtZg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88470606A322;
	Fri,  4 Dec 2026 11:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=smKmbtZg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B6471F000CE;
	Fri,  4 Dec 2026 11:16:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382999;
	bh=7HWDLVnMauCYjacceQ8R4uAZbETklsVVcUhc1Um0VdA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=smKmbtZgI76eBQ6JkM/U3z5Wf4kl6lWxxIMbfjphtRCrA8sfhgBdvV8GCOSOeqTjN
	 xns6J/BEFPrlV92hwb+9a8iiEdtkM31UhGcZxC33eODbAVk+Rk/8IxdD6lEnTv4bF5
	 q9vwZy2Y+XBlj+WGkQ2PphwOrQPxej7Ft+ksaOsc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	intel-xe@lists.freedesktop.org,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Dave Airlie <airlied@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 685/703] drm/xe: Dont abort the shrinker walk on -EBUSY
Date: Fri,  4 Dec 2026 19:09:44 +0900
Message-ID: <20261204100646.050831131@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Thomas Hellström <thomas.hellstrom@linux.intel.com>

[ Upstream commit 9de430b6fbbdfeee1a5eec33edf53f52c13c869b ]

xe_bo_shrink() returns -EBUSY for bos that can't currently be shrunk,
for example imported dma-bufs, bos whose vm is currently validating,
bos that are still busy after the wait timeout, or bos whose backup
fails. The shrinker LRU walk treats any negative return value as
fatal and aborts, which also skips the remaining shrinker passes.

As a result, a single such bo, like an imported dma-buf on the
XE_PL_TT LRU, prevents reclaim of all bos behind it on the LRU.

Skip bos for which xe_bo_shrink() returns -EBUSY and continue the
walk, like the TTM LRU walk does.

v4:
- Patch introduced.

Fixes: 00c8efc3180f ("drm/xe: Add a shrinker for xe bos")
Cc: Christian König <christian.koenig@amd.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: intel-xe@lists.freedesktop.org
Cc: <stable@vger.kernel.org> # v6.15+
Assisted-by: LLM
Signed-off-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Link: https://patch.msgid.link/20261019095655.3501-2-thomas.hellstrom@linux.intel.com
(cherry picked from commit 846f333b3e0b48065f96bee74ffa0b9d390ed05f)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Dave Airlie <airlied@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/xe/xe_shrinker.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/gpu/drm/xe/xe_shrinker.c
+++ b/drivers/gpu/drm/xe/xe_shrinker.c
@@ -113,6 +113,9 @@ static int __xe_shrinker_walk(struct xe_
 				continue;
 
 			lret = xe_bo_shrink(ctx, ttm_bo, flags, scanned);
+			/* Like the TTM LRU walk, skip bos we can't shrink now. */
+			if (lret == -EBUSY)
+				continue;
 			if (lret < 0) {
 				ret = lret;
 				goto out;


