Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437864;
	b=SbJJFWU7C9jvfu9Hjg7oqCqqY/iY6f+SU+rIHAnCddUZ2p3uh5qaNx+0FL4WIVr2JxIY
	 2xCMFRWPzQHZV2vYRwfGrQ4ryhqEFKZs8BoNqN5SQFN30uX5GKARTGeHiAUFn+RfwVDtf
	 WlvF63BPfwFzAAERESN4bhrMHeaCD4SNzNE6qGYXNLzelraRMxfpShU+b2suZpH3/uWJg
	 w1pN/2DG3n3jjUxI7hYk9BgdLfnrxHU3cVWUIvrqzDnhXPVkOeJ3u19ME6/4qRd7ijx/Q
	 acxtDW2wAlf/oH+MzPXRiEIQWUbnx2bzYmAX1aFg2yq+VvjP6k7O4TZyE/JolsOcpBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437864;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=De4ZuoN3FPKc9n+lzGtcCxQK8RrBm+GJiab9D8ufnZA=;
	b=vsvX4sXzd3kPa9IEs7bzx+a8B0czc8F17J/f7qnE31iUq9vdJPLJO7K8XxijS6YGmNiM
	 8YnU4MN/zEhyIWVzXoXz77wXR3gYPvPOmpmBBmGKIhssZcWuOWWw38heTReBcSijjfAhP
	 d6CSotx2beijDm+LV+Dcd+EdOovnAFFEWTB6iqQtS+wKMXGFdK+rwgOjzdTr53sCst4gY
	 bwa2mQiNmLZ/VxZJkn7oFUquCIT2fXmdB9NoxjNUwhebMaWV/NMCWm7mihAeuJUAFNYLm
	 TDJ0ZJvw0YmOhY6qF+3H0UhEO8toO4dBAY3HdN0/l+QDhUBbkAMXIBps9SAgx4tl3/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HR0vxixs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 894C3606A31D;
	Wed, 16 Dec 2026 16:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HR0vxixs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEB491F0156A;
	Wed, 16 Dec 2026 16:17:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437864;
	bh=De4ZuoN3FPKc9n+lzGtcCxQK8RrBm+GJiab9D8ufnZA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HR0vxixsranzRhs8N8jTkC82jtja/pQHbSPryKyQ2zwGpKbCeZIuWyvo9t9dMuFZi
	 NFCtW32A/ovSXskCpXWP1pLKaL93jMAhY7Jef4WKq564tNfGC3BGal/6Ib6A2B5IgW
	 R9RU4L8LzdajZGVwPx0h0KcmdYSbSw6iVL8FDgP8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Vinay Belgaumkar <vinay.belgaumkar@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 137/986] drm/i915/pmu: Use a delayed wakeref put in get_rc6()
Date: Wed, 16 Dec 2026 15:39:56 +0100
Message-ID: <20261216145332.870860036@linuxfoundation.org>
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
index 5bc696bfbb0fe..ddc14d9210957 100644
--- a/drivers/gpu/drm/i915/i915_pmu.c
+++ b/drivers/gpu/drm/i915/i915_pmu.c
@@ -227,7 +227,16 @@ static u64 get_rc6(struct intel_gt *gt)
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



