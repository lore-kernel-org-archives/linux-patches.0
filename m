Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433226;
	b=Cy58e6M8Qge7P5WQhRqqcDbq9Q2bd+O0l0sGY+K9l95/eEQ+G9kX4muXu+fy+7dxwofm
	 V+sazQoWdE02tgA6o78fhda66zbC7TCVT50CHO/JO077L27biknHnSGep6cKcWhnv+r/O
	 ewRhLxrE4elmxCLXe4SAvuWdK7BasoEPdfKepxNOUmT+jCfzmYG3vJO59lHG5iDqFj4Ao
	 En1WGLOIg24Ph2r1ddgMAZivz4HrRZv59XKUFv08g7asjXEzehwGCZJnNf90tF2SNkHYc
	 w46cd5kifvjOLzKn8cwdL5N3UTkP6JUxnqobDjgH9c3J1qiPOmUcVc2HA/nAqDcrhYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433226;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b8l76QcpDPI1ejMW//rtO0hYZbbBNIeVD/gqP7q9ix8=;
	b=n2BJVlY8qFlxTKc1cNdd9NzqXP6ScG5qWV1CQxJkpBPzMKezCo8uvKeYhIRPh+ECH/ob
	 09qqAxbnUD75nJgEQXcznEoFJ0BQ+TOLU2/8A/VOOwWwLBGWrdsFgyzjkoq9s7++avlIo
	 25gH1WyoIyPoqqFoDJ4D9zZ83fDRr6FZX5Ghl21gaCQ7eTpuuHuLmUG3V2a6Bk4QxHZ7Y
	 2Ctqj0hODItJhrYdhAUiUq2ciNrf40C1vt4sWZUKX/SdgLdITI50GIyIzGPYDABNwi9Ho
	 6+Rn8IX7rvaXdKEb+7ODxPeUsgPIzGqGoaf/va0dIDIWb1uur8KcWinzzXu3YPZa04g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZS41oAOC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745C3606A31D;
	Wed, 16 Dec 2026 15:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZS41oAOC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE6941F00936;
	Wed, 16 Dec 2026 15:00:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433226;
	bh=b8l76QcpDPI1ejMW//rtO0hYZbbBNIeVD/gqP7q9ix8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZS41oAOCZXSnW3NlJqrcjr/BY6Ocw3RlYSM7mRj8u5mEQT0qSBmntwrYz+KH5GVh7
	 O6yKhIc/z2eAqMzmyK7C6yriRg4/jubs63FGLdGvnHYKzEpVummYTgV/AJsVYfGsSW
	 n+0DrMtxAUvWZKS1Xh6nu0uFx0vy7DkVEpfbEG8M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Vinay Belgaumkar <vinay.belgaumkar@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0130/1124] drm/i915/pmu: Use a delayed wakeref put in get_rc6()
Date: Wed, 16 Dec 2026 15:37:51 +0100
Message-ID: <20261216145345.857644365@linuxfoundation.org>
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

From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

[ Upstream commit 6a380c11887773d9d870afbe7e356927b16077d6 ]

get_rc6() has the same runqueue lock deadlock as guc_engine_busyness():
it is called from the PMU callbacks, which perf can invoke from the
scheduler with the runqueue lock held, and intel_gt_pm_put_async() there
can wake a workqueue worker via try_to_wake_up().

Use intel_gt_pm_put_delay() so the deferred put arms a timer instead.

The remaining async puts in atomic contexts (hrtimer, tasklet, irq_work,
G2H handlers) cannot run with the runqueue lock held and are left alone.

Fixes: 07779a76ee1f ("drm/i915: Mark up the calling context for intel_wakeref_put()")
Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Reviewed-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
Link: https://patch.msgid.link/20261203194610.2030696-6-umesh.nerlige.ramappa@intel.com
(cherry picked from commit a9526971515a68c56cdaa1076eb0d8ec4473def2)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/i915_pmu.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/i915_pmu.c b/drivers/gpu/drm/i915/i915_pmu.c
index 1c3bafda9c708..1cafe59168ae1 100644
--- a/drivers/gpu/drm/i915/i915_pmu.c
+++ b/drivers/gpu/drm/i915/i915_pmu.c
@@ -229,7 +229,16 @@ static u64 get_rc6(struct intel_gt *gt)
 	wakeref = intel_gt_pm_get_if_awake(gt);
 	if (wakeref) {
 		val = __get_rc6(gt);
-		intel_gt_pm_put_async(gt, wakeref);
+		/*
+		 * Perf framework may invoke this from the scheduler with the
+		 * runqueue lock held. If we are the last to drop the reference
+		 * here, then we cannot use intel_gt_pm_put_async since that can
+		 * result in waking up a task from this context which would try
+		 * to re-acquire the runqueue lock. To avoid such a deadlock,
+		 * defer the put on a timer so that waking the task can happen
+		 * from a timer context.
+		 */
+		intel_gt_pm_put_delay(gt, wakeref, 1);
 	}
 
 	spin_lock_irqsave(&pmu->lock, flags);
-- 
2.53.0



